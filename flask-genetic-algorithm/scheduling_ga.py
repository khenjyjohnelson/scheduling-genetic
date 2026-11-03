"""
Scheduling Genetic Algorithm Engine
====================================
Database-connected GA for course scheduling.

Supports two data sources:
  A) E12 offerings (original) — via load_scheduling_data()
  B) Form P3 raw table — via load_scheduling_data_from_p3()

Improvements:
  1. Locked entry handling (seeded collision maps)
  2. SKS-aware allocation bounds (no overflow past ALLOCS_PER_DAY)
  3. Room type filtering (lab vs classroom)
  4. Lecturer max_daily_allocs constraint
  5. Soft-delete awareness (WHERE deleted_at IS NULL)
  6. Per-generation history for visualization
  7. Student-group (section) conflict checking
  8. Placeholder lecturer exemption (Dosen UVERS)
  9. Greedy-random initialization for better starting solutions
  10. Conflict-directed repair operator for faster convergence
  11. Form P3 raw data support via P3OfferingAdapter
"""

import random
from datetime import datetime
from typing import List, Dict, Any, Optional, Tuple, Set
from sqlalchemy.orm import Session

from models import CourseOffering, ScheduledClass, Room, Lecturer, Course, Semester, FormP3Raw

# ============================================
# CONSTANTS
# ============================================
DAYS = 5            # Monday(1) through Friday(5)
ALLOCS_PER_DAY = 2   # 2 sessions: Sesi 1 (18.30–20.10), Sesi 2 (20.20–22.00)
DAY_NAMES = {1: "Senin", 2: "Selasa", 3: "Rabu", 4: "Kamis", 5: "Jumat"}

def _sks_to_sessions(sks: int) -> int:
    """Convert SKS credit hours to number of sessions.
    2 SKS = 1 session, 4 SKS = 2 sessions."""
    return max(1, (sks + 1) // 2)  # ceil(sks/2)

# Placeholder lecturer names that should be EXEMPT from lecturer-collision
# checking. These are not real individuals — they represent many different
# lecturers sharing one database record.
PLACEHOLDER_LECTURERS = {"dosen uvers", "mku", ""}


# ============================================
# HELPERS
# ============================================
def _is_placeholder_lecturer(lecturer_name: str) -> bool:
    """Check if a lecturer name matches a known placeholder."""
    return lecturer_name.strip().lower() in PLACEHOLDER_LECTURERS


def _extract_group(section_name: str) -> str:
    """Extract exact group from section."""
    if not section_name or section_name == "-":
        return "-"
    return section_name.strip()


def _get_conflict_sections(section: str, all_sections: set) -> list:
    """
    Return all sections that conflict with the given section.

    Rules (applies to both '.' and '-' separators):
      - Parent (e.g. '1SI') conflicts with itself + all children ('1SI.1', '1SI.2')
      - Parent (e.g. '3TIF') conflicts with itself + all children ('3TIF-IE', '3TIF-ME')
      - Child (e.g. '1SI.1') conflicts with itself + parent ('1SI')
      - Child (e.g. '3TIF-IE') conflicts with itself + parent ('3TIF')
      - Siblings ('1SI.1' vs '1SI.2') do NOT conflict (different student groups)
      - Siblings ('3TIF-IE' vs '3TIF-ME') do NOT conflict

    Examples:
      '1SI'     → ['1SI', '1SI.1', '1SI.2']
      '1SI.1'   → ['1SI.1', '1SI']
      '3TIF'    → ['3TIF', '3TIF-IE', '3TIF-ME']
      '3TIF-IE' → ['3TIF-IE', '3TIF']
      '3SI'     → ['3SI']  (no children exist)
    """
    if not section or section == "-":
        return []

    # Handle comma-separated multiple parent groups (e.g. '1SI, 1TIF, 1TPL')
    if ',' in section:
        parts = [p.strip() for p in section.split(',')]
        result = []
        for p in parts:
            result.extend(_get_conflict_sections(p, all_sections))
        return list(set(result))

    result = [section]

    # Check if this is a child (has '.' or '-' separator)
    is_child = False
    for sep in ['.', '-']:
        if sep in section:
            parent = section.rsplit(sep, 1)[0]
            # Verify parent is a real section (not just a prefix fragment)
            if parent in all_sections:
                result.append(parent)
                is_child = True
                break  # Only one parent relationship

    if not is_child:
        # This is potentially a parent — find children via both separators
        for s in all_sections:
            if s != section:
                for sep in ['.', '-']:
                    if s.startswith(section + sep):
                        result.append(s)
                        break  # Don't double-add if both separators match

    return result


def _auto_split_enrollment(offerings):
    """
    Auto-split enrolled_students for child sections.

    If 1SI has 40 students and is split into 1SI.1 + 1SI.2,
    each child offering gets _split_enrolled = 40 / 2 = 20.
    Parent offerings keep their original enrollment.

    Works for both '.' splits (1SI.1, 1SI.2) and '-' splits (3TIF-IE, 3TIF-ME).
    Sets a runtime attribute `_split_enrolled` on each offering.
    """
    from collections import defaultdict

    # Group offerings by their base section (parent)
    all_sections = set()
    for o in offerings:
        sec = _extract_group(o.section)
        if sec != "-":
            all_sections.add(sec)

    # For each offering, determine if it's a child section
    # and count how many siblings it has
    parent_children = defaultdict(set)  # parent_section -> set of child_sections

    for sec in all_sections:
        for sep in ['.', '-']:
            if sep in sec:
                parent = sec.rsplit(sep, 1)[0]
                if parent in all_sections:
                    parent_children[parent].add(sec)
                break

    # Find parent enrollment counts (take the max from parent offerings)
    parent_enrollment = {}
    for o in offerings:
        sec = _extract_group(o.section)
        if sec in parent_children:  # This is a parent with children
            current = parent_enrollment.get(sec, 0)
            enrolled = o.enrolled_students or 0
            if enrolled > current:
                parent_enrollment[sec] = enrolled

    # Apply splits
    for o in offerings:
        sec = _extract_group(o.section)
        o._split_enrolled = o.enrolled_students or 0  # default: keep original

        # Check if this is a child section
        for sep in ['.', '-']:
            if sep in sec:
                parent = sec.rsplit(sep, 1)[0]
                if parent in parent_children:
                    num_children = len(parent_children[parent])
                    parent_count = parent_enrollment.get(parent, o.enrolled_students or 0)
                    if num_children > 0:
                        o._split_enrolled = max(1, parent_count // num_children)
                break


def _compute_sks_fairness(offerings, all_sections):
    """
    Check SKS totals per actual student cohort (e.g. 1SI.1, 1SI.2, 3TIF-IE, etc.).
    Correctly accounts for:
      - Child sections inheriting parent section SKS (e.g. 1SI.1 gets 1SI courses)
      - Multi-group sections (e.g. "1SI, 1TIF, 1TPL") adding SKS to each referenced section
    Only reports warnings if a concrete student cohort's total SKS differs significantly from target (20 SKS).
    """
    # Extract all single section tokens from all_sections (splitting commas)
    individual_sections = set()
    for sec in all_sections:
        if not sec or sec == "-":
            continue
        for part in sec.split(','):
            p = part.strip()
            if p and p != "-":
                individual_sections.add(p)

    # Find leaf cohorts (sections that are NOT a parent to any other section in individual_sections)
    leaf_cohorts = set()
    for sec in individual_sections:
        has_children = False
        for s in individual_sections:
            if s != sec:
                for sep in ['.', '-']:
                    if s.startswith(sec + sep):
                        has_children = True
                        break
                if has_children:
                    break
        if not has_children:
            leaf_cohorts.add(sec)

    recommendations = []
    
    for cohort in sorted(leaf_cohorts):
        # Skip semester 7+ (flexible SKS)
        semester_num = ""
        for ch in cohort:
            if ch.isdigit():
                semester_num += ch
            else:
                break
        if semester_num and int(semester_num) >= 7:
            continue

        # Find matching ancestor section tokens for this cohort
        # E.g. for "1SI.1", ancestors = {"1SI.1", "1SI"}
        matching_tokens = {cohort}
        for sep in ['.', '-']:
            if sep in cohort:
                parent = cohort.rsplit(sep, 1)[0]
                matching_tokens.add(parent)

        # Sum SKS for all offerings that match any ancestor of this cohort
        total_sks = 0
        for o in offerings:
            sec_str = _extract_group(o.section)
            if sec_str == "-":
                continue
            
            offering_sections = [s.strip() for s in sec_str.split(',')]
            applies = False
            for os in offering_sections:
                if os in matching_tokens:
                    applies = True
                    break
                for sep in ['.', '-']:
                    if cohort.startswith(os + sep):
                        applies = True
                        break

            if applies:
                course_sks = o.course.sks if (hasattr(o, 'course') and o.course) else 2
                total_sks += course_sks

        # Compare total SKS to target 20 SKS (report only significant deviations >= 3 SKS)
        if total_sks > 0 and abs(total_sks - 20) >= 3:
            diff = total_sks - 20
            direction = "kelebihan" if diff > 0 else "kekurangan"
            recommendations.append(
                f"Kelas {cohort}: total {total_sks} SKS ({direction} {abs(diff)} SKS dari target 20 SKS)"
            )

    return recommendations


# ============================================
# FORM P3 ADAPTER
# ============================================
class _P3CourseProxy:
    """Mimics the Course ORM object for the GA engine."""
    def __init__(self, code, name, sks, requires_lab):
        self.code = code
        self.name = name
        self.sks = sks
        self.requires_lab = requires_lab


class P3OfferingAdapter:
    """
    Wraps a FormP3Raw row to present the same interface as CourseOffering.
    The GA engine accesses: off.id, off.id_lecturer, off.id_course,
    off.section, off.enrolled_students, off.course.sks, off.course.code,
    off.course.name, off.course.requires_lab
    """
    def __init__(self, p3_row: FormP3Raw, lecturer_id: int, course_id: int):
        self.id = p3_row.id  # String ID like '16001'
        self.id_lecturer = lecturer_id
        self.id_course = course_id
        self.section = p3_row.kelas_paralel or "-"
        self.enrolled_students = 30  # Default since P3 has no enrollment data

        # Parse SKS (handle float strings like '2.0')
        try:
            sks_val = int(float(p3_row.sks or 2))
        except (ValueError, TypeError):
            sks_val = 2

        # Determine if lab is needed
        mk_lower = (p3_row.mata_kuliah or "").lower()
        is_lab = any(kw in mk_lower for kw in [
            "praktikum", "pemrograman", "komputer", "laboratorium", "lab"
        ])
        # Exception for Pemrograman Python Lanjut
        if "pemrograman python lanjut" in mk_lower:
            is_lab = False

        self.course = _P3CourseProxy(
            code=p3_row.kode_mk or "?",
            name=p3_row.mata_kuliah or "?",
            sks=sks_val,
            requires_lab=is_lab,
        )

        # Store original P3 data for reference
        self._p3_row = p3_row


def _build_p3_offerings(p3_rows, lecturer_name_to_id, db, placeholder_lecturer_ids):
    """
    Convert FormP3Raw rows into P3OfferingAdapter objects.
    Assigns lecturer IDs by fuzzy-matching dosen_pengampu to e9_lecturers.
    Unmatched lecturers are given unique negative IDs based on their name to prevent
    treating all unknown lecturers as a single colliding person (ID 0).
    """
    offerings = []
    course_counter = {}  # kode_mk -> virtual course id
    next_course_id = 990001
    
    # Track fake lecturer IDs for unmatched names
    fake_lecturers = {}
    next_fake_lecturer_id = -1

    for row in p3_rows:
        # Map lecturer name -> ID
        dosen = (row.dosen_pengampu or "").strip()
        dosen_lower = dosen.lower()
        
        if dosen_lower in lecturer_name_to_id:
            lid = lecturer_name_to_id[dosen_lower]
        else:
            if dosen_lower not in fake_lecturers:
                fake_lecturers[dosen_lower] = next_fake_lecturer_id
                next_fake_lecturer_id -= 1
            lid = fake_lecturers[dosen_lower]
            
        if _is_placeholder_lecturer(dosen):
            placeholder_lecturer_ids.add(lid)

        # Map course code -> virtual ID
        kode = (row.kode_mk or "").strip()
        if kode not in course_counter:
            course_counter[kode] = next_course_id
            next_course_id += 1
        cid = course_counter[kode]

        adapter = P3OfferingAdapter(row, lecturer_id=lid, course_id=cid)
        offerings.append(adapter)

    return offerings


# ============================================
# DATA LOADING (Form P3 Raw)
# ============================================
def load_scheduling_data_from_p3(batch_id: str, db: Session) -> Dict[str, Any]:
    """
    Load scheduling data from e14_form_p3_raw instead of e12_course_offerings.
    Creates P3OfferingAdapter objects that mimic CourseOffering interface.
    """
    # Load raw P3 rows for this batch
    p3_rows = (
        db.query(FormP3Raw)
        .filter(FormP3Raw.batch_id == batch_id)
        .filter(FormP3Raw.deleted_at.is_(None))
        .all()
    )

    # All rooms (not soft-deleted)
    rooms = (
        db.query(Room)
        .filter(Room.deleted_at.is_(None))
        .all()
    )

    # All lecturers (not soft-deleted)
    lecturers = (
        db.query(Lecturer)
        .filter(Lecturer.deleted_at.is_(None))
        .all()
    )

    # Build lecturer name -> ID lookup (case-insensitive)
    lecturer_name_to_id = {}
    for l in lecturers:
        lecturer_name_to_id[l.name.strip().lower()] = l.id

    # Build set of placeholder lecturer IDs
    placeholder_lecturer_ids = set()
    for l in lecturers:
        if _is_placeholder_lecturer(l.name):
            placeholder_lecturer_ids.add(l.id)

    # Convert P3 rows to offering adapters
    offerings = _build_p3_offerings(p3_rows, lecturer_name_to_id, db, placeholder_lecturer_ids)

    # No locked entries when using P3 raw data
    locked_allocs = {"lecturer": {}, "room": {}, "section": {}}
    locked_offering_ids = set()

    # Pre-filter valid rooms per offering
    valid_rooms_map = {}
    for off in offerings:
        suitable = []
        for room in rooms:
            if room.capacity < (off.enrolled_students or 0):
                continue
            room_type = (room.type or "classroom").lower()
            if off.course.requires_lab:
                if room_type not in ("lab", "praktikum", "laboratorium"):
                    continue
            else:
                if room_type in ("lab", "praktikum", "laboratorium"):
                    continue
            suitable.append(room)
        valid_rooms_map[off.id] = suitable

    # Build set of all section names for parent-child conflict resolution
    all_sections = set(_extract_group(o.section) for o in offerings if _extract_group(o.section) != "-")

    return {
        "offerings": offerings,
        "all_offerings": offerings,
        "rooms": rooms,
        "lecturers": lecturers,
        "locked_rows": [],
        "locked_allocs": locked_allocs,
        "locked_offering_ids": locked_offering_ids,
        "valid_rooms_map": valid_rooms_map,
        "placeholder_lecturer_ids": placeholder_lecturer_ids,
        "all_sections": all_sections,
        "source": "form_p3",
        "batch_id": batch_id,
    }


# ============================================
# DATA LOADING (E12 — Original)
# ============================================
def load_scheduling_data(semester_id: int, db: Session) -> Dict[str, Any]:
    """
    Load all data needed for the GA from the database.
    Returns offerings, rooms, lecturers, and locked entries.
    """
    # Offerings for this semester (not soft-deleted)
    offerings = (
        db.query(CourseOffering)
        .filter(CourseOffering.id_semester == semester_id)
        .filter(CourseOffering.deleted_at.is_(None))
        .all()
    )

    # All rooms (not soft-deleted)
    rooms = (
        db.query(Room)
        .filter(Room.deleted_at.is_(None))
        .all()
    )

    # All lecturers (not soft-deleted)
    lecturers = (
        db.query(Lecturer)
        .filter(Lecturer.deleted_at.is_(None))
        .all()
    )

    # Build set of placeholder lecturer IDs
    placeholder_lecturer_ids = set()
    for l in lecturers:
        if _is_placeholder_lecturer(l.name):
            placeholder_lecturer_ids.add(l.id)

    # Locked scheduled classes for this semester
    locked_rows = (
        db.query(ScheduledClass)
        .filter(ScheduledClass.id_semester == semester_id)
        .filter(ScheduledClass.is_locked == True)
        .filter(ScheduledClass.deleted_at.is_(None))
        .all()
    )

    # Build locked allocation lookup tables
    locked_allocs = {"lecturer": {}, "room": {}, "section": {}}
    locked_offering_ids = set()

    for locked in locked_rows:
        locked_offering_ids.add(locked.id_course_offering)
        offering = next((o for o in offerings if o.id == locked.id_course_offering), None)
        duration = _sks_to_sessions(offering.course.sks) if offering else 1

        for s in range(duration):
            key = locked.day_of_week * 100 + (locked.start_slot + s)

            # Lecturer collision map (skip placeholders)
            if locked.id_lecturer not in placeholder_lecturer_ids:
                if locked.id_lecturer not in locked_allocs["lecturer"]:
                    locked_allocs["lecturer"][locked.id_lecturer] = {}
                locked_allocs["lecturer"][locked.id_lecturer][key] = True

            # Room collision map
            if locked.id_room not in locked_allocs["room"]:
                locked_allocs["room"][locked.id_room] = {}
            locked_allocs["room"][locked.id_room][key] = True

            # Section collision map
            if offering and offering.section:
                section = _extract_group(offering.section)
                if section not in locked_allocs["section"]:
                    locked_allocs["section"][section] = {}
                locked_allocs["section"][section][key] = True

    # Filter out offerings that are already fully locked
    unlocked_offerings = [o for o in offerings if o.id not in locked_offering_ids]

    # ── Auto-split enrolled students for child sections ──
    # If 1SI has 40 students and splits into 1SI.1 + 1SI.2,
    # each child should have 40/2 = 20 enrolled_students.
    _auto_split_enrollment(unlocked_offerings)

    # Pre-filter valid rooms per offering
    valid_rooms_map = {}
    for off in unlocked_offerings:
        suitable = []
        for room in rooms:
            if room.capacity < (off._split_enrolled or off.enrolled_students or 0):
                continue
            room_type = (room.type or "classroom").lower()
            if off.course.requires_lab:
                if room_type not in ("lab", "praktikum", "laboratorium"):
                    continue
            else:
                if room_type in ("lab", "praktikum", "laboratorium"):
                    continue
            suitable.append(room)
        valid_rooms_map[off.id] = suitable

    # Build set of all section names for parent-child conflict resolution
    all_sections = set(_extract_group(o.section) for o in offerings if _extract_group(o.section) != "-")

    return {
        "offerings": unlocked_offerings,
        "all_offerings": offerings,
        "rooms": rooms,
        "lecturers": lecturers,
        "locked_rows": locked_rows,
        "locked_allocs": locked_allocs,
        "locked_offering_ids": locked_offering_ids,
        "valid_rooms_map": valid_rooms_map,
        "placeholder_lecturer_ids": placeholder_lecturer_ids,
        "all_sections": all_sections,
    }


# ============================================
# CHROMOSOME — GREEDY-RANDOM INITIALIZATION
# ============================================
def generate_greedy_chromosome(
    offerings: List[CourseOffering],
    valid_rooms_map: Dict[int, List[Room]],
    all_rooms: List[Room],
    locked_allocs: Dict,
    placeholder_lecturer_ids: Set[int],
) -> List[Dict]:
    """
    Generate a chromosome using greedy-random placement.
    For each offering (in random order), try to find a (room, day, slot)
    combination that doesn't conflict with already-placed offerings.
    Falls back to random if no conflict-free spot is found.
    """
    n = len(offerings)
    genes = [None] * n

    # Track what's been placed
    room_usage = {}
    lecturer_usage = {}
    section_usage = {}
    all_secs = set(_extract_group(o.section) for o in offerings if _extract_group(o.section) != "-")

    # Seed with locked allocations
    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            lecturer_usage[f"{lid}_{key}"] = True
    for rid, slots in locked_allocs.get("room", {}).items():
        for key in slots:
            room_usage[f"{rid}_{key}"] = True
    for section, slots in locked_allocs.get("section", {}).items():
        for key in slots:
            for cs in _get_conflict_sections(section, all_secs):
                section_usage[f"{cs}_{key}"] = True

    # Prioritize parent classes and larger SKS for placement, but shuffle items with same score to preserve diversity
    order = list(range(n))
    random.shuffle(order)

    def get_difficulty(off_idx):
        off = offerings[off_idx]
        sks = off.course.sks
        sec = _extract_group(off.section)
        
        # Check if this is a parent class (has children in all_secs)
        is_parent = False
        super_parent_bonus = 0
        if ',' in sec:
            is_parent = True
            super_parent_bonus = 20  # Massive boost for comma-separated super parents
        else:
            for s in all_secs:
                if s != sec and (s.startswith(sec + '.') or s.startswith(sec + '-')):
                    is_parent = True
                    break
                
        # Give a priority boost to parent classes so they get placed first
        parent_bonus = 10 if is_parent else 0
        return sks + parent_bonus + super_parent_bonus

    order.sort(key=get_difficulty, reverse=True)

    for idx in order:
        off = offerings[idx]
        duration = _sks_to_sessions(off.course.sks)
        max_alloc = max(0, ALLOCS_PER_DAY - duration)
        suitable = valid_rooms_map.get(off.id, [])
        lid = off.id_lecturer
        section = _extract_group(off.section)
        is_placeholder = lid in placeholder_lecturer_ids

        if not suitable:
            suitable = all_rooms if all_rooms else []

        best_gene = None
        best_conflicts = float('inf')

        # Build all possible placements and shuffle to avoid bias
        all_placements = []
        if suitable:
            for r in suitable:
                for d in range(1, DAYS + 1):
                    for s in range(0, max_alloc + 1):
                        all_placements.append((r, d, s))
            random.shuffle(all_placements)

            # Smart Search: find first 0-conflict slot, else keep track of minimum conflicts
            for room, day, slot in all_placements[:200]: # Cap search to prevent slowness
                conflicts = 0
                conflict_secs = _get_conflict_sections(section, all_secs)
                for s in range(duration):
                    key = day * 100 + (slot + s)
                    if f"{room.id}_{key}" in room_usage:
                        conflicts += 1
                    if not is_placeholder and f"{lid}_{key}" in lecturer_usage:
                        conflicts += 1
                    for cs in conflict_secs:
                        if f"{cs}_{key}" in section_usage:
                            conflicts += 1

                if conflicts == 0:
                    best_gene = {"room_id": room.id, "day": day, "allocation": slot}
                    break
                elif conflicts < best_conflicts:
                    best_conflicts = conflicts
                    best_gene = {"room_id": room.id, "day": day, "allocation": slot}

        if best_gene is None:
            # Absolute fallback
            room = random.choice(suitable) if suitable else None
            best_gene = {
                "room_id": room.id if room else 0,
                "day": random.randint(1, DAYS),
                "allocation": random.randint(0, max_alloc),
            }

        genes[idx] = best_gene

        # Mark as placed
        rid = best_gene["room_id"]
        day = best_gene["day"]
        slot = best_gene["allocation"]
        for s in range(duration):
            key = day * 100 + (slot + s)
            room_usage[f"{rid}_{key}"] = True
            if not is_placeholder:
                lecturer_usage[f"{lid}_{key}"] = True
            if section and section != "-":
                conflict_secs = _get_conflict_sections(section, all_secs)
                for cs in conflict_secs:
                    section_usage[f"{cs}_{key}"] = True

    return genes


def generate_random_chromosome(
    offerings: List[CourseOffering],
    valid_rooms_map: Dict[int, List[Room]],
    all_rooms: List[Room],
) -> List[Dict]:
    """
    Generate one purely random chromosome (used for population diversity).
    gene[i] = {'room_id': int, 'day': 1-5, 'allocation': 0-7}
    """
    genes = []
    for off in offerings:
        duration = _sks_to_sessions(off.course.sks)
        max_alloc = max(0, ALLOCS_PER_DAY - duration)
        suitable = valid_rooms_map.get(off.id, [])

        if suitable:
            room = random.choice(suitable)
            genes.append({
                "room_id": room.id,
                "day": random.randint(1, DAYS),
                "allocation": random.randint(0, max_alloc),
            })
        else:
            if all_rooms:
                room = random.choice(all_rooms)
                genes.append({
                    "room_id": room.id,
                    "day": random.randint(1, DAYS),
                    "allocation": random.randint(0, max_alloc),
                })
            else:
                genes.append({
                    "room_id": 0,
                    "day": 1,
                    "allocation": 0,
                })
    return genes


# ============================================
# FITNESS FUNCTION
# ============================================
def calculate_fitness(
    chromosome: List[Dict],
    offerings: List[CourseOffering],
    lecturers: List[Lecturer],
    locked_allocs: Dict,
    placeholder_lecturer_ids: Set[int],
    all_sections: set = None,
) -> float:
    """
    Penalty-based fitness. Starts at 3000.
    Penalties (Hard Constraints):
      - Room collision: -5000 per allocation-unit
      - Lecturer collision: -5000 per allocation-unit (exempt: placeholder lecturers)
      - Student-group collision: -5000 per allocation-unit (with parent-child awareness)
      - Unplaceable offering: -10000
      - Lecturer exceeds max daily slots: -10 per excess
    """
    if all_sections is None:
        all_sections = set()

    score = 3000.0
    room_usage = {}
    lecturer_usage = {}
    section_usage = {}
    daily_allocs_lecturer = {}
    course_group_days = {}

    # Seed with locked allocations
    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            lecturer_usage[f"{lid}_{key}"] = True
    for rid, slots in locked_allocs.get("room", {}).items():
        for key in slots:
            room_usage[f"{rid}_{key}"] = True
    for section, slots in locked_allocs.get("section", {}).items():
        for key in slots:
            # Register for all conflict sections
            for cs in _get_conflict_sections(section, all_sections):
                section_usage[f"{cs}_{key}"] = True

    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            day = key // 100
            dk = f"{lid}_{day}"
            daily_allocs_lecturer[dk] = daily_allocs_lecturer.get(dk, 0) + 1

    for i, gene in enumerate(chromosome):
        off = offerings[i]
        rid = gene["room_id"]
        day = gene["day"]
        slot = gene["allocation"]
        duration = _sks_to_sessions(off.course.sks)
        lid = off.id_lecturer
        section = _extract_group(off.section)
        is_placeholder = lid in placeholder_lecturer_ids
        conflict_sections = _get_conflict_sections(section, all_sections)
        
        # Track days for parallel sections
        base_group = (off.section or "-").split('.')[0].strip()
        cg_key = f"{off.id_course}_{base_group}"
        if cg_key not in course_group_days:
            course_group_days[cg_key] = set()
        course_group_days[cg_key].add(day)

        if rid == 0:
            score -= 10000
            continue

        for s in range(duration):
            key = day * 100 + (slot + s)

            # Room collision
            r_key = f"{rid}_{key}"
            if r_key in room_usage:
                score -= 5000
            room_usage[r_key] = True

            # Lecturer collision (skip placeholder lecturers)
            if not is_placeholder:
                l_key = f"{lid}_{key}"
                if l_key in lecturer_usage:
                    score -= 5000
                lecturer_usage[l_key] = True

            # Student-group (section) collision with parent-child awareness
            for cs in conflict_sections:
                s_key = f"{cs}_{key}"
                if s_key in section_usage:
                    score -= 5000
            # Register this section's usage for all conflict sections
            for cs in conflict_sections:
                section_usage[f"{cs}_{key}"] = True

        if not is_placeholder:
            dk = f"{lid}_{day}"
            daily_allocs_lecturer[dk] = daily_allocs_lecturer.get(dk, 0) + duration

    # Penalty for exceeding max daily slots
    lecturer_map = {l.id: l for l in lecturers}
    for dk, used_slots in daily_allocs_lecturer.items():
        parts = dk.split("_")
        lid = int(parts[0])
        lec = lecturer_map.get(lid)
        if lec and used_slots > (lec.max_daily_slots or 8):
            score -= (used_slots - (lec.max_daily_slots or 8)) * 10
            
    # Penalize if parallel sections of the same course are on different days
    for cg_key, days_set in course_group_days.items():
        if len(days_set) > 1:
            score -= 15 * (len(days_set) - 1)

    return max(0.0, score)


# ============================================
# FIND CONFLICTING GENE INDICES
# ============================================
def _find_conflicting_indices(
    chromosome: List[Dict],
    offerings: List[CourseOffering],
    locked_allocs: Dict,
    placeholder_lecturer_ids: Set[int],
    all_sections: set = None,
) -> List[int]:
    """Return indices of genes that are involved in any conflict."""
    conflicting = set()
    if all_sections is None:
        all_sections = set()
    room_usage = {}     # r_key -> gene index
    lecturer_usage = {}  # l_key -> gene index
    section_usage = {}   # s_key -> gene index

    # Seed locked
    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            lecturer_usage[f"{lid}_{key}"] = -1  # locked
    for rid, slots in locked_allocs.get("room", {}).items():
        for key in slots:
            room_usage[f"{rid}_{key}"] = -1
    for section, slots in locked_allocs.get("section", {}).items():
        for key in slots:
            for cs in _get_conflict_sections(section, all_sections):
                section_usage[f"{cs}_{key}"] = -1

    for i, gene in enumerate(chromosome):
        off = offerings[i]
        rid = gene["room_id"]
        day = gene["day"]
        slot = gene["allocation"]
        duration = _sks_to_sessions(off.course.sks)
        lid = off.id_lecturer
        section = _extract_group(off.section)
        is_placeholder = lid in placeholder_lecturer_ids

        if rid == 0:
            conflicting.add(i)
            continue

        for s in range(duration):
            key = day * 100 + (slot + s)

            r_key = f"{rid}_{key}"
            if r_key in room_usage:
                conflicting.add(i)
                prev = room_usage[r_key]
                if prev >= 0:
                    conflicting.add(prev)
            room_usage[r_key] = i

            if not is_placeholder:
                l_key = f"{lid}_{key}"
                if l_key in lecturer_usage:
                    conflicting.add(i)
                    prev = lecturer_usage[l_key]
                    if prev >= 0:
                        conflicting.add(prev)
                lecturer_usage[l_key] = i

            conflict_sections = _get_conflict_sections(section, all_sections)
            for cs in conflict_sections:
                s_key = f"{cs}_{key}"
                if s_key in section_usage:
                    conflicting.add(i)
                    prev = section_usage[s_key]
                    if prev >= 0:
                        conflicting.add(prev)
            for cs in conflict_sections:
                section_usage[f"{cs}_{key}"] = i

    return list(conflicting)


# ============================================
# CONFLICT-DIRECTED REPAIR
# ============================================
def repair_conflicts(
    chromosome: List[Dict],
    offerings: List[CourseOffering],
    valid_rooms_map: Dict[int, List[Room]],
    all_rooms: List[Room],
    locked_allocs: Dict,
    placeholder_lecturer_ids: Set[int],
    max_repair_attempts: int = 2,
    all_sections: set = None,
):
    """
    Identify conflicting genes and attempt to move them to non-conflicting
    positions. Optimized: builds usage maps once, then incrementally
    removes/replaces conflicting genes. Mutates in-place.
    """
    if all_sections is None:
        all_sections = set()
    for _ in range(max_repair_attempts):
        conflicting = _find_conflicting_indices(
            chromosome, offerings, locked_allocs, placeholder_lecturer_ids, all_sections
        )
        if not conflicting:
            break

        # Build full usage maps once
        room_usage = {}
        lecturer_usage = {}
        section_usage = {}

        for lid, slots in locked_allocs.get("lecturer", {}).items():
            for key in slots:
                lecturer_usage[f"{lid}_{key}"] = True
        for rid, slots in locked_allocs.get("room", {}).items():
            for key in slots:
                room_usage[f"{rid}_{key}"] = True
        for sec, slots in locked_allocs.get("section", {}).items():
            for key in slots:
                for cs in _get_conflict_sections(sec, all_sections):
                    section_usage[f"{cs}_{key}"] = True

        for j, gene in enumerate(chromosome):
            off = offerings[j]
            dur = _sks_to_sessions(off.course.sks)
            lid = off.id_lecturer
            sec = _extract_group(off.section)
            is_ph = lid in placeholder_lecturer_ids
            for s in range(dur):
                key = gene["day"] * 100 + (gene["allocation"] + s)
                room_usage[f"{gene['room_id']}_{key}"] = True
                if not is_ph:
                    lecturer_usage[f"{lid}_{key}"] = True
                if sec and sec != "-":
                    for cs in _get_conflict_sections(sec, all_sections):
                        section_usage[f"{cs}_{key}"] = True

        # Repair a limited random subset of conflicting genes
        random.shuffle(conflicting)
        to_repair = conflicting[:min(8, len(conflicting))]

        for c_idx in to_repair:
            off = offerings[c_idx]
            old_gene = chromosome[c_idx]
            duration = _sks_to_sessions(off.course.sks)
            max_alloc = max(0, ALLOCS_PER_DAY - duration)
            lid = off.id_lecturer
            section = _extract_group(off.section)
            is_placeholder = lid in placeholder_lecturer_ids
            suitable = valid_rooms_map.get(off.id, [])
            if not suitable:
                suitable = all_rooms if all_rooms else []
            if not suitable:
                continue

            # Remove old gene's footprint from usage maps
            conflict_secs = _get_conflict_sections(section, all_sections)
            for s in range(duration):
                key = old_gene["day"] * 100 + (old_gene["allocation"] + s)
                room_usage.pop(f"{old_gene['room_id']}_{key}", None)
                if not is_placeholder:
                    lecturer_usage.pop(f"{lid}_{key}", None)
                for cs in conflict_secs:
                    section_usage.pop(f"{cs}_{key}", None)

            # Try to find a conflict-free placement
            best_gene = None
            best_conflicts = float('inf')

            # Build all possible placements and shuffle to avoid bias
            all_placements = []
            if suitable:
                for r in suitable:
                    for d in range(1, DAYS + 1):
                        for s in range(0, max_alloc + 1):
                            all_placements.append((r, d, s))
                random.shuffle(all_placements)

                for room, day, slot in all_placements[:200]:
                    conflicts = 0
                    for s in range(duration):
                        key = day * 100 + (slot + s)
                        if f"{room.id}_{key}" in room_usage:
                            conflicts += 1
                        if not is_placeholder and f"{lid}_{key}" in lecturer_usage:
                            conflicts += 1
                        for cs in conflict_secs:
                            if f"{cs}_{key}" in section_usage:
                                conflicts += 1

                    if conflicts == 0:
                        best_gene = {"room_id": room.id, "day": day, "allocation": slot}
                        break
                    elif conflicts < best_conflicts:
                        best_conflicts = conflicts
                        best_gene = {"room_id": room.id, "day": day, "allocation": slot}

            if best_gene:
                chromosome[c_idx] = best_gene

            # Re-insert new gene's footprint into usage maps
            new_gene = chromosome[c_idx]
            for s in range(duration):
                key = new_gene["day"] * 100 + (new_gene["allocation"] + s)
                room_usage[f"{new_gene['room_id']}_{key}"] = True
                if not is_placeholder:
                    lecturer_usage[f"{lid}_{key}"] = True
                for cs in conflict_secs:
                    section_usage[f"{cs}_{key}"] = True


# ============================================
# SELECTION
# ============================================
def tournament_selection(
    population: List[List[Dict]],
    fitnesses: List[float],
    tournament_size: int = 5,
) -> int:
    """Tournament selection. Returns index of winner."""
    pop_size = len(population)
    best_idx = random.randint(0, pop_size - 1)
    for _ in range(tournament_size - 1):
        rival = random.randint(0, pop_size - 1)
        if fitnesses[rival] > fitnesses[best_idx]:
            best_idx = rival
    return best_idx


# ============================================
# CROSSOVER
# ============================================
def uniform_crossover(parent1: List[Dict], parent2: List[Dict]) -> List[Dict]:
    """Uniform crossover — each gene randomly from either parent."""
    child = []
    for g1, g2 in zip(parent1, parent2):
        child.append(g1.copy() if random.random() > 0.5 else g2.copy())
    return child


# ============================================
# MUTATION
# ============================================
def adaptive_mutate(
    chromosome: List[Dict],
    offerings: List[CourseOffering],
    valid_rooms_map: Dict[int, List[Room]],
    all_rooms: List[Room],
    base_mutation_rate: float = 0.15,
    parent_fitness: float = 0,
):
    """
    Adaptive mutation — lower rate for high-fitness chromosomes.
    Mutates in-place.
    """
    rate = base_mutation_rate
    if parent_fitness > 950:
        rate *= 0.05
    elif parent_fitness > 800:
        rate *= 0.3
    elif parent_fitness > 600:
        rate *= 0.6

    for i, gene in enumerate(chromosome):
        if random.random() < rate:
            off = offerings[i]
            duration = _sks_to_sessions(off.course.sks)
            max_alloc = max(0, ALLOCS_PER_DAY - duration)
            suitable = valid_rooms_map.get(off.id, [])

            if suitable:
                room = random.choice(suitable)
                chromosome[i] = {
                    "room_id": room.id,
                    "day": random.randint(1, DAYS),
                    "allocation": random.randint(0, max_alloc),
                }
            elif all_rooms:
                room = random.choice(all_rooms)
                chromosome[i] = {
                    "room_id": room.id,
                    "day": random.randint(1, DAYS),
                    "allocation": random.randint(0, max_alloc),
                }


# ============================================
# MAIN GA
# ============================================
def _analyze_conflicts(
    chromosome: List[Dict],
    offerings: List[CourseOffering],
    lecturers: List[Lecturer],
    locked_allocs: Dict,
    placeholder_lecturer_ids: Set[int],
    room_map: Dict[int, Room],
    all_sections: set = None,
) -> Tuple[Dict[int, List[str]], List[str]]:
    if all_sections is None:
        all_sections = set()
    conflicts_by_off = {}
    global_recs = set()
    
    room_usage = {}
    lecturer_usage = {}
    section_usage = {}
    daily_allocs = {}
    
    course_group_days = {}
    course_group_offerings = {}
    
    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            lecturer_usage[f"{lid}_{key}"] = -1
    for rid, slots in locked_allocs.get("room", {}).items():
        for key in slots:
            room_usage[f"{rid}_{key}"] = -1
    for section, slots in locked_allocs.get("section", {}).items():
        for key in slots:
            section_usage[f"{section}_{key}"] = -1
            
    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            day = key // 100
            dk = f"{lid}_{day}"
            daily_allocs[dk] = daily_allocs.get(dk, 0) + 1

    lecturer_map = {l.id: l for l in lecturers}

    for i, gene in enumerate(chromosome):
        off = offerings[i]
        rid = gene["room_id"]
        day = gene["day"]
        slot = gene["allocation"]
        duration = _sks_to_sessions(off.course.sks) if off.course else 1
        lid = off.id_lecturer
        section = _extract_group(off.section)
        is_placeholder = lid in placeholder_lecturer_ids
        
        # Track days for parallel sections
        base_group = (off.section or "-").split('.')[0].strip()
        cg_key = f"{off.id_course}_{base_group}"
        course_group_days.setdefault(cg_key, set()).add(day)
        course_group_offerings.setdefault(cg_key, []).append(off.id)
        
        if rid == 0:
            conflicts_by_off.setdefault(off.id, []).append("Ruangan Kapasitas/Lab Tidak Tersedia")
            global_recs.add("Tambahkan ruangan dengan kapasitas lebih besar atau ruangan Lab yang sesuai.")
            continue
            
        room = room_map.get(rid)
        effective_enrolled = getattr(off, '_split_enrolled', off.enrolled_students or 0)
        if room and effective_enrolled and effective_enrolled > room.capacity:
            conflicts_by_off.setdefault(off.id, []).append(f"Kapasitas ruangan ({room.capacity}) kurang untuk {effective_enrolled} mahasiswa.")
            global_recs.add(f"Kapasitas ruangan terlalu kecil untuk kelas dengan {effective_enrolled} mahasiswa.")
            
        for s in range(duration):
            key = day * 100 + (slot + s)
            
            r_key = f"{rid}_{key}"
            if r_key in room_usage:
                conflicts_by_off.setdefault(off.id, []).append(f"Ruangan bentrok di {DAY_NAMES.get(day)}.")
                if room_usage[r_key] != -1:
                    conflicts_by_off.setdefault(room_usage[r_key], []).append(f"Ruangan bentrok di {DAY_NAMES.get(day)}.")
            else:
                room_usage[r_key] = off.id
                
            if not is_placeholder:
                l_key = f"{lid}_{key}"
                if l_key in lecturer_usage:
                    lec = lecturer_map.get(lid)
                    conflicts_by_off.setdefault(off.id, []).append(f"Dosen mengajar dobel di {DAY_NAMES.get(day)}.")
                    if lecturer_usage[l_key] != -1:
                        conflicts_by_off.setdefault(lecturer_usage[l_key], []).append(f"Dosen mengajar dobel di {DAY_NAMES.get(day)}.")
                    global_recs.add("Kurangi kelas untuk dosen yang jadwal mengajarnya tumpang tindih.")
                else:
                    lecturer_usage[l_key] = off.id
                    
            if section and section != "-":
                conflict_sections = _get_conflict_sections(section, all_sections)
                for cs in conflict_sections:
                    s_key = f"{cs}_{key}"
                    if s_key in section_usage:
                        conflicts_by_off.setdefault(off.id, []).append(f"Kelas Semester bentrok di {DAY_NAMES.get(day)}.")
                        if section_usage[s_key] != -1:
                            conflicts_by_off.setdefault(section_usage[s_key], []).append(f"Kelas Semester bentrok di {DAY_NAMES.get(day)}.")
                        global_recs.add("Ada kelas dari Kelas Semester yang sama bertabrakan di hari yang sama.")
                for cs in conflict_sections:
                    section_usage[f"{cs}_{key}"] = off.id
                    
        if not is_placeholder:
            dk = f"{lid}_{day}"
            daily_allocs[dk] = daily_allocs.get(dk, 0) + duration

    for dk, used_slots in daily_allocs.items():
        parts = dk.split("_")
        lid = int(parts[0])
        day = int(parts[1])
        lec = lecturer_map.get(lid)
        if not lec:
            continue
        max_daily = lec.max_daily_slots or 8
        if used_slots > max_daily:
            global_recs.add(f"Kurangi kelas dosen {lec.name} di hari {DAY_NAMES.get(day)} (saat ini {used_slots} SKS, batas {max_daily}).")
            for i, gene in enumerate(chromosome):
                off = offerings[i]
                if off.id_lecturer == lid and gene["day"] == day:
                    conflicts_by_off.setdefault(off.id, []).append(f"Beban mengajar harian melebihi batas ({used_slots}/{max_daily}).")
                    
    for off_id in conflicts_by_off:
        conflicts_by_off[off_id] = list(set(conflicts_by_off[off_id]))
        
    return conflicts_by_off, list(global_recs)
def run_scheduling_ga(
    semester_id: int,
    db: Session,
    population_size: int = 200,
    generations: int = 500,
    elitism_count: int = 20,
    mutation_rate: float = 0.2,
    tournament_size: int = 5,
    batch_id: str = None,
) -> Dict[str, Any]:
    """
    Run the scheduling GA and return detailed results with generation history.
    Does NOT write to the database (use save_schedule_to_db for that).
    
    If batch_id is provided, loads data from e14_form_p3_raw (Form P3).
    Otherwise, loads from e12_course_offerings (original flow).
    """
    # Load data — choose source based on batch_id
    if batch_id:
        data = load_scheduling_data_from_p3(batch_id, db)
    else:
        data = load_scheduling_data(semester_id, db)
    offerings = data["offerings"]
    rooms = data["rooms"]
    lecturers = data["lecturers"]
    locked_allocs = data["locked_allocs"]
    valid_rooms_map = data["valid_rooms_map"]
    locked_rows = data["locked_rows"]
    placeholder_lecturer_ids = data["placeholder_lecturer_ids"]
    all_sections = data.get("all_sections", set())

    if not offerings:
        return {
            "status": "error",
            "message": "No unlocked offerings to schedule for this semester.",
            "offerings_count": 0,
        }

    if not rooms:
        return {
            "status": "error",
            "message": "No rooms available in the database.",
            "offerings_count": len(offerings),
        }

    # Build name lookups for the response
    room_map = {r.id: r for r in rooms}
    lecturer_map = {l.id: l for l in lecturers}

    # Initialize population — mix of greedy and random for diversity
    population = []
    fitnesses = []

    # 30% greedy initialization, 70% random for diversity & speed
    greedy_count = int(population_size * 0.3)
    for _ in range(greedy_count):
        chromo = generate_greedy_chromosome(
            offerings, valid_rooms_map, rooms, locked_allocs, placeholder_lecturer_ids
        )
        fitness = calculate_fitness(chromo, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections)
        population.append(chromo)
        fitnesses.append(fitness)

    for _ in range(population_size - greedy_count):
        chromo = generate_random_chromosome(offerings, valid_rooms_map, rooms)
        fitness = calculate_fitness(chromo, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections)
        population.append(chromo)
        fitnesses.append(fitness)

    best_chromosome = population[0]
    best_fitness = fitnesses[0]
    history = []

    # Evolve
    stall_counter = 0
    prev_best = best_fitness

    for gen in range(generations):
        # Track best
        for p in range(len(population)):
            if fitnesses[p] > best_fitness:
                best_fitness = fitnesses[p]
                best_chromosome = [g.copy() for g in population[p]]

        # Stats for this generation
        avg_fitness = sum(fitnesses) / len(fitnesses)
        worst_fitness = min(fitnesses)

        history.append({
            "generation": gen + 1,
            "best_fitness": round(best_fitness, 1),
            "avg_fitness": round(avg_fitness, 1),
            "worst_fitness": round(worst_fitness, 1),
        })

        # Early stopping
        if best_fitness >= 3000.0:
            break

        # Stagnation detection — if no improvement for 30 generations,
        # inject fresh greedy chromosomes to escape local optima
        if best_fitness <= prev_best:
            stall_counter += 1
        else:
            stall_counter = 0
            prev_best = best_fitness

        # Sort by fitness descending for elitism
        paired = list(zip(fitnesses, population))
        paired.sort(key=lambda x: x[0], reverse=True)
        fitnesses = [p[0] for p in paired]
        population = [p[1] for p in paired]

        # Build next generation
        next_pop = []
        next_fit = []

        # Elitism
        for e in range(min(elitism_count, len(population))):
            next_pop.append([g.copy() for g in population[e]])
            next_fit.append(fitnesses[e])

        # If stalled, inject fresh greedy chromosomes
        if stall_counter >= 30:
            inject_count = max(5, population_size // 10)
            for _ in range(inject_count):
                if len(next_pop) >= population_size:
                    break
                chromo = generate_greedy_chromosome(
                    offerings, valid_rooms_map, rooms, locked_allocs, placeholder_lecturer_ids
                )
                fit = calculate_fitness(chromo, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections)
                next_pop.append(chromo)
                next_fit.append(fit)
            stall_counter = 0

        # Fill with offspring
        while len(next_pop) < population_size:
            idx1 = tournament_selection(population, fitnesses, tournament_size)
            idx2 = tournament_selection(population, fitnesses, tournament_size)

            child = uniform_crossover(population[idx1], population[idx2])
            parent_max_fit = max(fitnesses[idx1], fitnesses[idx2])
            adaptive_mutate(child, offerings, valid_rooms_map, rooms, mutation_rate, parent_max_fit)

            child_fit = calculate_fitness(child, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections)
            next_pop.append(child)
            next_fit.append(child_fit)

        # Apply repair to the best chromosome of this generation only
        best_gen_idx = max(range(len(next_fit)), key=lambda i: next_fit[i])
        repair_conflicts(
            next_pop[best_gen_idx], offerings, valid_rooms_map, rooms,
            locked_allocs, placeholder_lecturer_ids,
            max_repair_attempts=2, all_sections=all_sections,
        )
        next_fit[best_gen_idx] = calculate_fitness(
            next_pop[best_gen_idx], offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections
        )

        population = next_pop
        fitnesses = next_fit

    # Final best check
    for p in range(len(population)):
        if fitnesses[p] > best_fitness:
            best_fitness = fitnesses[p]
            best_chromosome = [g.copy() for g in population[p]]

    # Final repair pass to clear remaining conflicts if any
    repair_conflicts(
        best_chromosome, offerings, valid_rooms_map, rooms,
        locked_allocs, placeholder_lecturer_ids,
        max_repair_attempts=10, all_sections=all_sections,
    )
    best_fitness = calculate_fitness(
        best_chromosome, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections
    )

    # Count conflicts in best chromosome (all 3 types)
    conflicts = _count_conflicts(best_chromosome, offerings, locked_allocs, placeholder_lecturer_ids, all_sections)
    
    # Detailed Conflict Analysis
    conflicts_by_off, global_recs = _analyze_conflicts(
        best_chromosome, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, room_map, all_sections=all_sections
    )

    # Add SKS fairness recommendations
    sks_recs = _compute_sks_fairness(offerings, all_sections)
    global_recs.extend(sks_recs)

    # Build the schedule result
    schedule_result = []
    for i, gene in enumerate(best_chromosome):
        off = offerings[i]
        room = room_map.get(gene["room_id"])
        lecturer = lecturer_map.get(off.id_lecturer)
        # For P3 adapter, fall back to raw dosen_pengampu if lecturer not in DB
        if lecturer:
            lecturer_display = lecturer.name
        elif hasattr(off, '_p3_row') and off._p3_row:
            lecturer_display = off._p3_row.dosen_pengampu or "?"
        else:
            lecturer_display = "?"

        off_conflicts = conflicts_by_off.get(off.id, [])

        schedule_result.append({
            "offering_id": off.id,
            "course_code": off.course.code if off.course else "?",
            "course_name": off.course.name if off.course else "?",
            "sks": off.course.sks if off.course else 0,
            "section": off.section or "-",
            "lecturer_name": lecturer_display,
            "lecturer_id": off.id_lecturer,
            "room_id": gene["room_id"],
            "room_code": room.code if room else "?",
            "room_name": room.name if room else "?",
            "day": gene["day"],
            "day_name": DAY_NAMES.get(gene["day"], "?"),
            "start_allocation": gene["allocation"],
            "end_allocation": gene["allocation"] + _sks_to_sessions(off.course.sks if off.course else 1) - 1,
            "enrolled_students": getattr(off, '_split_enrolled', off.enrolled_students or 0),
            "is_conflicting": bool(off_conflicts),
            "conflict_reasons": off_conflicts
        })

    return {
        "status": "success",
        "message": f"Optimization completed for {len(offerings)} offerings.",
        "fitness_score": round(best_fitness, 1),
        "max_fitness": 3000,
        "offerings_count": len(offerings),
        "locked_count": len(locked_rows) if 'locked_rows' in locals() else 0,
        "conflicts": conflicts,
        "converged_at": next(
            (h["generation"] for h in history if h["best_fitness"] >= 1000), None
        ),
        "total_generations": len(history),
        "history": history,
        "schedule": schedule_result,
        "global_recommendations": global_recs,
        "best_chromosome": best_chromosome,
        "semester_id": semester_id,
    }


def _count_conflicts(
    chromosome: List[Dict],
    offerings: List[CourseOffering],
    locked_allocs: Dict,
    placeholder_lecturer_ids: Set[int],
    all_sections: set = None,
) -> int:
    """Count the number of conflicts in a chromosome (room + lecturer + section)."""
    if all_sections is None:
        all_sections = set()
    count = 0
    room_usage = {}
    lecturer_usage = {}
    section_usage = {}

    for lid, slots in locked_allocs.get("lecturer", {}).items():
        for key in slots:
            lecturer_usage[f"{lid}_{key}"] = True
    for rid, slots in locked_allocs.get("room", {}).items():
        for key in slots:
            room_usage[f"{rid}_{key}"] = True
    for section, slots in locked_allocs.get("section", {}).items():
        for key in slots:
            for cs in _get_conflict_sections(section, all_sections):
                section_usage[f"{cs}_{key}"] = True

    for i, gene in enumerate(chromosome):
        off = offerings[i]
        rid = gene["room_id"]
        day = gene["day"]
        slot = gene["allocation"]
        duration = _sks_to_sessions(off.course.sks)
        lid = off.id_lecturer
        section = _extract_group(off.section)
        is_placeholder = lid in placeholder_lecturer_ids
        conflict_sections = _get_conflict_sections(section, all_sections)

        if rid == 0:
            count += 1
            continue

        for s in range(duration):
            key = day * 100 + (slot + s)

            r_key = f"{rid}_{key}"
            if r_key in room_usage:
                count += 1
            room_usage[r_key] = True

            if not is_placeholder:
                l_key = f"{lid}_{key}"
                if l_key in lecturer_usage:
                    count += 1
                lecturer_usage[l_key] = True

            for cs in conflict_sections:
                s_key = f"{cs}_{key}"
                if s_key in section_usage:
                    count += 1
            for cs in conflict_sections:
                section_usage[f"{cs}_{key}"] = True

    return count


# ============================================
# VALIDATE SCHEDULE
# ============================================
def validate_schedule(
    semester_id: int,
    db: Session,
    user_schedule: List[Dict[str, Any]]
) -> Dict[str, Any]:
    """
    Validate a user-modified schedule by reconstructing the chromosome
    and calculating the new fitness, conflicts, and recommendations.
    """
    data = load_scheduling_data(semester_id, db)
    offerings = data["offerings"]
    rooms = data["rooms"]
    lecturers = data["lecturers"]
    locked_allocs = data["locked_allocs"]
    placeholder_lecturer_ids = data["placeholder_lecturer_ids"]
    all_sections = data.get("all_sections", set())

    # Reconstruct chromosome matching offerings order
    sched_map = {item["offering_id"]: item for item in user_schedule}
    
    chromosome = []
    for off in offerings:
        match = sched_map.get(off.id)
        if match:
            chromosome.append({
                "room_id": int(match.get("room_id") or 0),
                "day": int(match.get("day") or 0),
                "allocation": int(match.get("start_allocation") or 0),
            })
        else:
            chromosome.append({
                "room_id": 0,
                "day": 0,
                "allocation": 0,
            })

    room_map = {r.id: r for r in rooms}
    lecturer_map = {l.id: l for l in lecturers}

    fitness = calculate_fitness(chromosome, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, all_sections=all_sections)
    conflicts = _count_conflicts(chromosome, offerings, locked_allocs, placeholder_lecturer_ids, all_sections=all_sections)
    
    conflicts_by_off, global_recs = _analyze_conflicts(
        chromosome, offerings, lecturers, locked_allocs, placeholder_lecturer_ids, room_map, all_sections=all_sections
    )

    # Add SKS fairness recommendations
    sks_recs = _compute_sks_fairness(offerings, all_sections)
    global_recs.extend(sks_recs)

    schedule_result = []
    for i, gene in enumerate(chromosome):
        off = offerings[i]
        room = room_map.get(gene["room_id"])
        lecturer = lecturer_map.get(off.id_lecturer)

        off_conflicts = conflicts_by_off.get(off.id, [])

        schedule_result.append({
            "offering_id": off.id,
            "course_code": off.course.code if off.course else "?",
            "course_name": off.course.name if off.course else "?",
            "sks": off.course.sks if off.course else 0,
            "section": off.section or "-",
            "lecturer_name": lecturer.name if lecturer else "?",
            "lecturer_id": off.id_lecturer,
            "room_id": gene["room_id"],
            "room_code": room.code if room else "?",
            "room_name": room.name if room else "?",
            "day": gene["day"],
            "day_name": DAY_NAMES.get(gene["day"], "?"),
            "start_allocation": gene["allocation"],
            "end_allocation": gene["allocation"] + _sks_to_sessions(off.course.sks if off.course else 1) - 1,
            "enrolled_students": getattr(off, '_split_enrolled', off.enrolled_students or 0),
            "is_conflicting": bool(off_conflicts),
            "conflict_reasons": off_conflicts
        })

    return {
        "status": "success",
        "message": f"Validation completed for {len(offerings)} offerings.",
        "fitness_score": round(fitness, 1),
        "max_fitness": 3000,
        "offerings_count": len(offerings),
        "locked_count": len(locked_allocs.get("room", {})),
        "conflicts": conflicts,
        "schedule": schedule_result,
        "global_recommendations": global_recs,
        "best_chromosome": chromosome,
        "semester_id": semester_id,
    }


# ============================================
# SAVE TO DATABASE
# ============================================
def save_schedule_to_db(
    ga_result: Dict[str, Any],
    db: Session,
) -> Dict[str, Any]:
    """
    Write the best chromosome from the GA result into e13_scheduled_classes.
    Deletes all non-locked rows for the semester first.
    Does a final hard-conflict check before each insert.
    """
    semester_id = ga_result["semester_id"]
    chromosome = ga_result["best_chromosome"]

    data = load_scheduling_data(semester_id, db)
    offerings = data["offerings"]
    locked_allocs = data["locked_allocs"]
    placeholder_lecturer_ids = data["placeholder_lecturer_ids"]

    db.query(ScheduledClass).filter(
        ScheduledClass.id_semester == semester_id,
        ScheduledClass.is_locked == False,
        ScheduledClass.deleted_at.is_(None),
    ).delete(synchronize_session="fetch")

    final_lecturer = {}
    final_room = {}
    final_section = {}

    for lid, slots in locked_allocs.get("lecturer", {}).items():
        final_lecturer[lid] = dict(slots)
    for rid, slots in locked_allocs.get("room", {}).items():
        final_room[rid] = dict(slots)
    for section, slots in locked_allocs.get("section", {}).items():
        final_section[section] = dict(slots)

    assigned = 0
    failed = 0

    for i, gene in enumerate(chromosome):
        if i >= len(offerings):
            break

        off = offerings[i]
        rid = gene["room_id"]
        day = gene["day"]
        slot = gene["allocation"]
        duration = _sks_to_sessions(off.course.sks)
        lid = off.id_lecturer
        section = _extract_group(off.section)
        is_placeholder = lid in placeholder_lecturer_ids

        if rid == 0:
            failed += 1
            continue

        # Hard conflict check (room + lecturer + section)
        conflict = False
        for s in range(duration):
            key = day * 100 + (slot + s)

            if rid in final_room and key in final_room[rid]:
                conflict = True
                break
            if not is_placeholder:
                if lid in final_lecturer and key in final_lecturer[lid]:
                    conflict = True
                    break
            if section and section != "-":
                if section in final_section and key in final_section[section]:
                    conflict = True
                    break

        if conflict:
            failed += 1
            continue

        new_class = ScheduledClass(
            id_semester=semester_id,
            id_course_offering=off.id,
            id_room=rid,
            id_lecturer=lid,
            day_of_week=day,
            start_slot=slot,
            is_locked=False,
            created_at=datetime.now(),
            updated_at=datetime.now(),
        )
        db.add(new_class)

        for s in range(duration):
            key = day * 100 + (slot + s)

            if rid not in final_room:
                final_room[rid] = {}
            final_room[rid][key] = True

            if not is_placeholder:
                if lid not in final_lecturer:
                    final_lecturer[lid] = {}
                final_lecturer[lid][key] = True

            if section and section != "-":
                if section not in final_section:
                    final_section[section] = {}
                final_section[section][key] = True

        assigned += 1

    db.commit()

    return {
        "status": "success",
        "assigned": assigned,
        "failed": failed,
        "message": f"Schedule saved: {assigned} assigned, {failed} failed/conflicted.",
    }
