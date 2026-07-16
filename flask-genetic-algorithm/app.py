"""
Flask Genetic Algorithm App
============================
A standalone Flask application with:
  1. Basic GA demo (maximizing f(x) = -x² + 14x - 13)
  2. Scheduling GA (connected to me_college_8_scheduling database)
"""

import io
from datetime import datetime
from flask import Flask, jsonify, request, render_template, send_file, make_response
from flask_cors import CORS
from ga_engine import run_genetic_algorithm
from database import get_db, engine
from models import Semester, CourseOffering, ScheduledClass, Room, Lecturer, Course, FormP3Raw
from sqlalchemy import text
from scheduling_ga import (
    run_scheduling_ga,
    save_schedule_to_db,
    load_scheduling_data,
    validate_schedule,
    DAY_NAMES,
    _sks_to_sessions,
)

app = Flask(__name__)
CORS(app)

# Add headers to allow iframe embedding in CodeIgniter
@app.after_request
def add_security_headers(response):
    response.headers['X-Frame-Options'] = 'ALLOWALL'
    response.headers['Content-Security-Policy'] = "frame-ancestors *"
    response.headers['Access-Control-Allow-Origin'] = '*'
    response.headers['Access-Control-Allow-Headers'] = 'Content-Type,Authorization'
    response.headers['Access-Control-Allow-Methods'] = 'GET,PUT,POST,DELETE,OPTIONS'
    return response

# Auto-create e14 table if it doesn't exist
from models import Base as ModelBase
ModelBase.metadata.create_all(bind=engine, tables=[FormP3Raw.__table__], checkfirst=True)

# Allocation-to-time mapping (matches the university evening schedule)
ALLOCATION_TIMES = {
    0: "18.30-20.10",
    1: "20.20-22.00",
}

def get_time_range(start_alloc, sks):
    """
    Get time string based on allocation start and SKS duration.
    University evening schedule (2 sessions):
      Session 0: 18.30-20.10
      Session 1: 20.20-22.00

    2 SKS = 1 session (e.g., session 0 = 18.30-20.10)
    4 SKS = 2 sessions (session 0-1 = 18.30-22.00)
    """
    # Pre-defined start/end times for each session
    session_starts = {0: "18.30", 1: "20.20"}
    session_ends = {0: "20.10", 1: "22.00"}

    duration = _sks_to_sessions(sks)
    end_session = min(start_alloc + duration - 1, 1)
    start_str = session_starts.get(start_alloc, f"{start_alloc}")
    end_str = session_ends.get(end_session, f"{end_session}")

    return f"{start_str}-{end_str}"


# ── Basic GA Routes ──────────────────────────────────────────────────────

@app.route("/")
def index():
    """Serve the basic GA visualization page."""
    return render_template("index.html")


@app.route("/api/run-ga", methods=["POST"])
def api_run_ga():
    """Run the basic mathematical GA with configurable parameters."""
    data = request.get_json(silent=True) or {}

    population_size = max(4, min(100, int(data.get("population_size", 6))))
    chromosome_length = max(2, min(8, int(data.get("chromosome_length", 4))))
    generations = max(1, min(200, int(data.get("generations", 20))))
    crossover_rate = max(0.0, min(1.0, float(data.get("crossover_rate", 0.7))))
    mutation_rate = max(0.0, min(1.0, float(data.get("mutation_rate", 0.1))))
    selection_method = data.get("selection_method", "tournament")
    elitism_count = max(0, min(population_size // 2, int(data.get("elitism_count", 2))))

    if selection_method not in ("tournament", "roulette"):
        selection_method = "tournament"

    result = run_genetic_algorithm(
        population_size=population_size,
        chromosome_length=chromosome_length,
        generations=generations,
        crossover_rate=crossover_rate,
        mutation_rate=mutation_rate,
        selection_method=selection_method,
        elitism_count=elitism_count,
    )
    return jsonify(result)


# ── Scheduling Routes ────────────────────────────────────────────────────
@app.route("/tutorial")
def tutorial():
    """Render the GA educational tutorial page."""
    return render_template("tutorial.html")


@app.route("/scheduling")
def scheduling_page():
    """Serve the scheduling dashboard."""
    return render_template("scheduling.html")


@app.route("/api/semesters", methods=["GET"])
def api_semesters():
    """List all active semesters."""
    db = next(get_db())
    try:
        semesters = (
            db.query(Semester)
            .filter(Semester.deleted_at.is_(None))
            .order_by(Semester.year.desc(), Semester.id.desc())
            .all()
        )
        return jsonify([
            {
                "id": s.id,
                "name": s.name,
                "year": s.year,
                "term": s.term,
                "is_active": bool(s.is_active),
            }
            for s in semesters
        ])
    finally:
        db.close()


@app.route("/api/offerings/<int:semester_id>", methods=["GET"])
def api_offerings(semester_id):
    """List all course offerings for a semester with course and lecturer details.
    If ?batch_id=xxx is provided, reads from e14_form_p3_raw instead.
    """
    batch_id = request.args.get("batch_id")
    db = next(get_db())
    try:
        if batch_id:
            # Load from Form P3 raw table
            from scheduling_ga import load_scheduling_data_from_p3
            p3_data = load_scheduling_data_from_p3(batch_id, db)
            p3_offerings = p3_data["offerings"]
            lecturer_map = {l.id: l for l in p3_data["lecturers"]}

            return jsonify([
                {
                    "id": o.id,
                    "course_code": o.course.code,
                    "course_name": o.course.name,
                    "sks": o.course.sks,
                    "requires_lab": bool(o.course.requires_lab),
                    "lecturer_name": lecturer_map[o.id_lecturer].name if o.id_lecturer in lecturer_map else o._p3_row.dosen_pengampu or "?",
                    "section": o.section or "-",
                    "enrolled_students": o.enrolled_students or 0,
                    "source": "form_p3",
                    "batch_id": batch_id,
                    "semester_raw": o._p3_row.semester or "-",
                }
                for o in p3_offerings
            ])
        else:
            # Original: load from e12_course_offerings
            offerings = (
                db.query(CourseOffering)
                .filter(CourseOffering.id_semester == semester_id)
                .filter(CourseOffering.deleted_at.is_(None))
                .all()
            )
            return jsonify([
                {
                    "id": o.id,
                    "course_code": o.course.code if o.course else "?",
                    "course_name": o.course.name if o.course else "?",
                    "sks": o.course.sks if o.course else 0,
                    "requires_lab": bool(o.course.requires_lab) if o.course else False,
                    "lecturer_name": o.lecturer.name if o.lecturer else "?",
                    "section": o.section or "-",
                    "enrolled_students": o.enrolled_students or 0,
                }
                for o in offerings
            ])
    finally:
        db.close()


@app.route("/api/scheduled/<int:semester_id>", methods=["GET"])
def api_scheduled(semester_id):
    """List current scheduled classes (E13) for a semester."""
    db = next(get_db())
    try:
        scheduled = (
            db.query(ScheduledClass)
            .filter(ScheduledClass.id_semester == semester_id)
            .filter(ScheduledClass.deleted_at.is_(None))
            .all()
        )
        return jsonify([
            {
                "id": sc.id,
                "offering_id": sc.id_course_offering,
                "course_code": sc.offering.course.code if sc.offering and sc.offering.course else "?",
                "course_name": sc.offering.course.name if sc.offering and sc.offering.course else "?",
                "sks": sc.offering.course.sks if sc.offering and sc.offering.course else 0,
                "section": sc.offering.section if sc.offering else "-",
                "lecturer_name": sc.lecturer.name if sc.lecturer else "?",
                "room_code": sc.room.code if sc.room else "?",
                "room_name": sc.room.name if sc.room else "?",
                "day": sc.day_of_week,
                "day_name": DAY_NAMES.get(sc.day_of_week, "?"),
                "start_allocation": sc.start_slot,
                "end_allocation": sc.start_slot + _sks_to_sessions(sc.offering.course.sks if sc.offering and sc.offering.course else 2) - 1,
                "is_locked": bool(sc.is_locked),
            }
            for sc in scheduled
        ])
    finally:
        db.close()


@app.route("/api/rooms", methods=["GET"])
def api_rooms():
    """List all rooms."""
    db = next(get_db())
    try:
        rooms = db.query(Room).filter(Room.deleted_at.is_(None)).all()
        return jsonify([
            {
                "id": r.id,
                "code": r.code,
                "name": r.name,
                "building": r.building or "-",
                "capacity": r.capacity or 0,
                "type": r.type or "classroom",
            }
            for r in rooms
        ])
    finally:
        db.close()


@app.route("/api/schedule/preview/<int:semester_id>", methods=["POST"])
def api_schedule_preview(semester_id):
    """Run the GA and return results WITHOUT writing to the database."""
    db = next(get_db())
    try:
        data = request.get_json(silent=True) or {}
        result = run_scheduling_ga(
            semester_id=semester_id,
            db=db,
            population_size=int(data.get("population_size", 100)),
            generations=int(data.get("generations", 150)),
            elitism_count=int(data.get("elitism_count", 10)),
            mutation_rate=float(data.get("mutation_rate", 0.2)),
            tournament_size=int(data.get("tournament_size", 5)),
            batch_id=data.get("batch_id"),
        )
        # Remove raw chromosome from response (large)
        result.pop("best_chromosome", None)
        return jsonify(result)
    finally:
        db.close()


@app.route("/api/schedule/validate/<int:semester_id>", methods=["POST"])
def api_schedule_validate(semester_id):
    """Validate a user-modified schedule returning updated conflicts and recommendations."""
    db = next(get_db())
    try:
        data = request.get_json(silent=True) or {}
        user_schedule = data.get("schedule", [])
        result = validate_schedule(
            semester_id=semester_id,
            db=db,
            user_schedule=user_schedule
        )
        return jsonify(result)
    finally:
        db.close()


@app.route("/api/schedule/optimize/<int:semester_id>", methods=["POST"])
def api_schedule_optimize(semester_id):
    """Run the GA and SAVE results to the database (E13)."""
    db = next(get_db())
    try:
        data = request.get_json(silent=True) or {}
        ga_result = run_scheduling_ga(
            semester_id=semester_id,
            db=db,
            population_size=int(data.get("population_size", 100)),
            generations=int(data.get("generations", 150)),
            elitism_count=int(data.get("elitism_count", 10)),
            mutation_rate=float(data.get("mutation_rate", 0.2)),
            tournament_size=int(data.get("tournament_size", 5)),
            batch_id=data.get("batch_id"),
        )

        if ga_result.get("status") == "error":
            return jsonify(ga_result), 400

        # Save to DB
        save_result = save_schedule_to_db(ga_result, db)

        # Merge results
        response = {
            "status": "success",
            "fitness_score": ga_result["fitness_score"],
            "max_fitness": ga_result["max_fitness"],
            "offerings_count": ga_result["offerings_count"],
            "locked_count": ga_result["locked_count"],
            "conflicts": ga_result["conflicts"],
            "converged_at": ga_result["converged_at"],
            "total_generations": ga_result["total_generations"],
            "assigned": save_result["assigned"],
            "failed": save_result["failed"],
            "message": save_result["message"],
            "schedule": ga_result["schedule"],
            "history": ga_result["history"],
        }
        return jsonify(response)
    finally:
        db.close()


# ── Move Single Schedule Entry Route ─────────────────────────────────────

@app.route("/api/schedule/move/<int:semester_id>", methods=["POST"])
def api_schedule_move(semester_id):
    """Update a single scheduled class entry in the database (drag & drop)."""
    db = next(get_db())
    try:
        data = request.get_json(silent=True) or {}
        offering_id = data.get("offering_id")
        new_day = data.get("day")
        new_room_id = data.get("room_id")
        new_slot = data.get("slot")

        if not all([offering_id, new_day is not None, new_room_id is not None, new_slot is not None]):
            return jsonify({"status": "error", "message": "Missing required fields."}), 400

        # Find the existing scheduled class
        scheduled = (
            db.query(ScheduledClass)
            .filter(
                ScheduledClass.id_semester == semester_id,
                ScheduledClass.id_course_offering == offering_id,
                ScheduledClass.deleted_at.is_(None),
            )
            .first()
        )

        if not scheduled:
            return jsonify({"status": "error", "message": f"Scheduled class not found for offering {offering_id}."}), 404

        # Handle archive (day=0 means unschedule)
        if new_day == 0:
            scheduled.deleted_at = datetime.now()
            db.commit()
            return jsonify({"status": "success", "message": "Jadwal dihapus dari database."})

        # Update the entry
        scheduled.day_of_week = new_day
        scheduled.id_room = new_room_id
        scheduled.start_slot = new_slot
        scheduled.updated_at = datetime.now()
        db.commit()

        return jsonify({
            "status": "success",
            "message": f"Jadwal dipindahkan ke Hari {DAY_NAMES.get(new_day, new_day)}, Sesi {new_slot + 1}."
        })
    except Exception as e:
        db.rollback()
        return jsonify({"status": "error", "message": str(e)}), 500
    finally:
        db.close()


# ── Export Route ─────────────────────────────────────────────────────────

@app.route("/api/schedule/export/<int:semester_id>", methods=["POST"])
def api_schedule_export(semester_id):
    """
    Export schedule to Excel matching the university format:
    - One 'all' sheet with all classes
    - One sheet per prodi
    Columns: HARI | PUKUL | SEM | KMK | MATA KULIAH | sks | DOSEN PENGAMPU | PRODI/KELAS | RUANG | JML MHS
    """
    from openpyxl import Workbook
    from openpyxl.styles import Font, Alignment, Border, Side, PatternFill
    from openpyxl.utils import get_column_letter

    data = request.get_json(silent=True) or {}
    schedule = data.get("schedule", [])

    if not schedule:
        return jsonify({"status": "error", "message": "No schedule data provided."}), 400

    # Get semester name
    db = next(get_db())
    try:
        semester = db.query(Semester).filter(Semester.id == semester_id).first()
        sem_name = semester.name if semester else f"Semester {semester_id}"
        sem_term = semester.term if semester else ""
        sem_year = f"{semester.year}/{semester.year + 1}" if semester else ""
    finally:
        db.close()

    wb = Workbook()

    # ── Styles ────────────────────────────────────────────────────────
    header_font = Font(name="Calibri", bold=True, size=11)
    title_font = Font(name="Calibri", bold=True, size=14)
    subtitle_font = Font(name="Calibri", bold=True, size=12)
    data_font = Font(name="Calibri", size=11)
    header_fill = PatternFill(start_color="4472C4", end_color="4472C4", fill_type="solid")
    header_font_white = Font(name="Calibri", bold=True, size=11, color="FFFFFF")
    thin_border = Border(
        left=Side(style="thin"),
        right=Side(style="thin"),
        top=Side(style="thin"),
        bottom=Side(style="thin"),
    )
    center_align = Alignment(horizontal="center", vertical="center", wrap_text=True)
    left_align = Alignment(horizontal="left", vertical="center", wrap_text=True)

    # Column widths
    col_widths = {
        "A": 10,   # HARI
        "B": 16,   # PUKUL
        "C": 6,    # SEM
        "D": 12,   # KMK
        "E": 40,   # MATA KULIAH
        "F": 6,    # sks
        "G": 38,   # DOSEN PENGAMPU
        "H": 20,   # PRODI/KELAS
        "I": 10,   # RUANG
        "J": 10,   # JML MHS
    }

    # Sort schedule by day then allocation
    sorted_schedule = sorted(schedule, key=lambda x: (x.get("day", 0), x.get("start_allocation", 0)))

    # Group by prodi (from section field)
    prodi_map = {}
    for entry in sorted_schedule:
        section = entry.get("section", "-")
        # Extract prodi from section (e.g. "3SI" -> "SI", "1TIF" -> "TIF")
        prodi = ""
        for c in section:
            if c.isalpha():
                prodi += c
        prodi = prodi.upper() if prodi else "OTHER"
        if prodi not in prodi_map:
            prodi_map[prodi] = []
        prodi_map[prodi].append(entry)

    # ── Helper: write a sheet ─────────────────────────────────────────
    def write_sheet(ws, title_text, entries):
        # Title row
        ws.merge_cells("A1:J1")
        ws["A1"] = f"Jadwal Kuliah Semester {sem_term} T.A. {sem_year}"
        ws["A1"].font = title_font
        ws["A1"].alignment = center_align

        # Subtitle row
        ws.merge_cells("A2:J2")
        ws["A2"] = title_text
        ws["A2"].font = subtitle_font
        ws["A2"].alignment = center_align

        # Row 3 is blank

        # Header row (row 4)
        headers = ["HARI", "PUKUL", "SEM", "KMK", "MATA KULIAH", "sks", "DOSEN PENGAMPU", "PRODI/KELAS", "RUANG", "JML MHS"]
        for col_idx, header in enumerate(headers, 1):
            cell = ws.cell(row=4, column=col_idx, value=header)
            cell.font = header_font_white
            cell.fill = header_fill
            cell.alignment = center_align
            cell.border = thin_border

        # Column widths
        for col_letter, width in col_widths.items():
            ws.column_dimensions[col_letter].width = width

        # Data rows (starting row 5)
        for row_idx, entry in enumerate(entries, 5):
            try:
                sks = int(entry.get("sks", 0) or 0)
            except ValueError:
                sks = 0
            try:
                start_alloc = int(entry.get("start_allocation", 0) or 0)
            except ValueError:
                start_alloc = 0
            time_str = get_time_range(start_alloc, sks)

            row_data = [
                entry.get("day_name", ""),
                time_str,
                entry.get("section", "-"),
                entry.get("course_code", ""),
                entry.get("course_name", ""),
                sks,
                entry.get("lecturer_name", ""),
                entry.get("section", "-"),
                entry.get("room_code", ""),
                entry.get("enrolled_students", 0),
            ]

            for col_idx, value in enumerate(row_data, 1):
                cell = ws.cell(row=row_idx, column=col_idx, value=value)
                cell.font = data_font
                cell.border = thin_border
                if col_idx in (1, 2, 3, 6, 9, 10):
                    cell.alignment = center_align
                else:
                    cell.alignment = left_align

        # Freeze panes (header row)
        ws.freeze_panes = "A5"

    # ── Create sheets ─────────────────────────────────────────────────

    # "all" sheet (default first sheet)
    ws_all = wb.active
    ws_all.title = "all"
    write_sheet(ws_all, "Semua Program Studi", sorted_schedule)

    # Per-prodi sheets
    for prodi_name in sorted(prodi_map.keys()):
        ws = wb.create_sheet(title=prodi_name[:31])  # Sheet name max 31 chars
        write_sheet(ws, f"Program Studi {prodi_name}", prodi_map[prodi_name])

    # ── Save to buffer and return ─────────────────────────────────────
    buffer = io.BytesIO()
    wb.save(buffer)
    buffer.seek(0)

    filename = f"Jadwal Kuliah {sem_name.replace('/', '-')}.xlsx"

    return send_file(
        buffer,
        mimetype="application/vnd.openxmlformats-officedocument.spreadsheetml.document",
        as_attachment=True,
        download_name=filename,
    )


@app.route("/api/excel/generic/export", methods=["POST"])
def generic_export():
    from openpyxl import Workbook
    from openpyxl.styles import Font, Border, Side, PatternFill
    
    data = request.get_json(silent=True) or []
    
    wb = Workbook()
    ws = wb.active
    ws.title = "Export"
    
    if data:
        header_font = Font(bold=True, color="FFFFFF")
        header_fill = PatternFill(start_color="4472C4", end_color="4472C4", fill_type="solid")
        thin_border = Border(left=Side(style="thin"), right=Side(style="thin"), top=Side(style="thin"), bottom=Side(style="thin"))
        
        # Write header
        ws.append(data[0])
        for col_idx in range(1, len(data[0]) + 1):
            cell = ws.cell(row=1, column=col_idx)
            cell.font = header_font
            cell.fill = header_fill
            cell.border = thin_border
            
        # Write rows
        for row_data in data[1:]:
            ws.append(row_data)
            
    buffer = io.BytesIO()
    wb.save(buffer)
    buffer.seek(0)
    
    return send_file(
        buffer,
        mimetype="application/vnd.openxmlformats-officedocument.spreadsheetml.document",
        as_attachment=True,
        download_name="Export.xlsx"
    )

@app.route("/api/excel/generic/import", methods=["POST"])
def generic_import():
    from openpyxl import load_workbook
    from openpyxl.utils import get_column_letter
    
    if "file" not in request.files:
        return jsonify({"error": "No file uploaded"}), 400
        
    file = request.files["file"]
    
    try:
        wb = load_workbook(file, data_only=True)
        ws = wb.active
        
        result = {}
        for row_idx, row in enumerate(ws.iter_rows(values_only=True), start=1):
            row_dict = {}
            if not any(row):
                continue
            for col_idx, value in enumerate(row, start=1):
                col_letter = get_column_letter(col_idx)
                row_dict[col_letter] = value if value is not None else ""
            result[str(row_idx)] = row_dict
            
        return jsonify(result)
    except Exception as e:
        return jsonify({"error": str(e)}), 500


# ── Form P3 Import Routes ───────────────────────────────────────────────

# Column header aliases — maps normalized keywords to model field names
_P3_COLUMN_MAP = {
    "semester": "semester",
    "kode mk": "kode_mk",
    "kode_mk": "kode_mk",
    "kmk": "kode_mk",
    "mata kuliah": "mata_kuliah",
    "mata_kuliah": "mata_kuliah",
    "sks": "sks",
    "kelas paralel": "kelas_paralel",
    "kelas_paralel": "kelas_paralel",
    "kelas": "kelas_paralel",
    "dosen pengampu": "dosen_pengampu",
    "dosen_pengampu": "dosen_pengampu",
    "dosen": "dosen_pengampu",
    "rps": "rps",
    "bahan ajar": "bahan_ajar",
    "bahan_ajar": "bahan_ajar",
    "buku referensi": "buku_referensi",
    "buku_referensi": "buku_referensi",
    "sarana prasarana": "sarana_prasarana",
    "sarana_prasarana": "sarana_prasarana",
    "keterangan tambahan": "keterangan_tambahan",
    "keterangan_tambahan": "keterangan_tambahan",
    "keterangan": "keterangan_tambahan",
}

def _normalize_header(header_text):
    """Normalize a header string for fuzzy matching."""
    import re
    if not header_text:
        return ""
    text = str(header_text).strip().lower()
    # Remove parenthesized content like "(ada/tidak ada/revisi)"
    text = re.sub(r'\(.*?\)', '', text).strip()
    # Remove extra whitespace
    text = re.sub(r'\s+', ' ', text)
    return text


@app.route("/api/form-p3/import", methods=["POST"])
def api_form_p3_import():
    """
    Import a Form P3 Excel file into e14_form_p3_raw.
    Auto-detects header row by matching column names.
    Returns the batch_id and count of imported rows.
    """
    import uuid
    from openpyxl import load_workbook

    if "file" not in request.files:
        return jsonify({"status": "error", "message": "No file uploaded."}), 400

    file = request.files["file"]
    if not file.filename:
        return jsonify({"status": "error", "message": "Empty filename."}), 400

    try:
        wb = load_workbook(file, data_only=True)
        ws = wb.active

        # Find the header row by scanning the first 10 rows
        header_row_idx = None
        col_mapping = {}  # col_index -> field_name

        for row_idx in range(1, min(11, ws.max_row + 1)):
            row_values = []
            for col_idx in range(1, ws.max_column + 1):
                cell_val = ws.cell(row=row_idx, column=col_idx).value
                row_values.append(cell_val)

            # Try to match columns
            matched = {}
            for col_idx, val in enumerate(row_values):
                normalized = _normalize_header(val)
                if normalized in _P3_COLUMN_MAP:
                    matched[col_idx] = _P3_COLUMN_MAP[normalized]
                else:
                    # Try substring matching for longer headers
                    if normalized:
                        for key, field in _P3_COLUMN_MAP.items():
                            if key in normalized or normalized in key:
                                matched[col_idx] = field
                                break

            # Accept if we matched at least 3 known columns
            if len(set(matched.values())) >= 3:
                header_row_idx = row_idx
                col_mapping = matched
                break

        if header_row_idx is None:
            return jsonify({
                "status": "error",
                "message": "Tidak dapat menemukan header Form P3 di Excel. Pastikan kolom seperti 'Semester', 'Kode MK', 'Mata Kuliah', 'sks', 'Dosen Pengampu' ada.",
            }), 400

        # Generate batch id
        batch_id = f"p3_{datetime.now().strftime('%Y%m%d_%H%M%S')}_{uuid.uuid4().hex[:6]}"
        now = datetime.now()

        db = next(get_db())
        imported = 0
        skipped = 0

        try:
            # Get the current max ID to continue the sequence (CI3-compatible IDs like 16001, 16002)
            max_id_result = db.execute(text("SELECT MAX(id) FROM e14_form_p3_raw WHERE id LIKE '16%'")).fetchone()
            if max_id_result and max_id_result[0]:
                next_num = int(max_id_result[0]) + 1
            else:
                next_num = 16001

            def _is_placeholder(name):
                if not name: return False
                lower_name = str(name).lower()
                return any(kw in lower_name for kw in ["dosen", "honorer", "baru", "tba", "uvers"])

            last_semester = None
            dosen_counters = {}
            for row_idx in range(header_row_idx + 1, ws.max_row + 1):
                row_data = {}
                has_data = False

                for col_idx, field_name in col_mapping.items():
                    cell_val = ws.cell(row=row_idx, column=col_idx + 1).value  # col_idx is 0-based
                    if cell_val is not None:
                        row_data[field_name] = str(cell_val).strip()
                        if str(cell_val).strip():
                            has_data = True
                    else:
                        row_data[field_name] = None

                # Skip completely empty rows
                if not has_data:
                    skipped += 1
                    continue
                
                # Forward-fill Semester (to handle Excel Merge & Center)
                current_sem = row_data.get("semester")
                if current_sem:
                    last_semester = current_sem
                else:
                    row_data["semester"] = last_semester

                # Prefix kelas_paralel with semester if it doesn't start with a number
                kp = row_data.get("kelas_paralel")
                if kp and row_data.get("semester"):
                    kp_str = str(kp).strip()
                    sem_str = str(row_data.get("semester")).strip()
                    
                    if kp_str.upper() == "AK":
                        kp_str = "AKA, AKB, AKC"
                        
                    parts = [p.strip() for p in kp_str.split(",") if p.strip()]
                    new_parts = []
                    for p in parts:
                        if p and not p[0].isdigit():
                            new_parts.append(f"{sem_str}{p}")
                        else:
                            new_parts.append(p)
                    row_data["kelas_paralel"] = ", ".join(new_parts)

                # Number placeholder lecturers
                dosen = row_data.get("dosen_pengampu")
                if _is_placeholder(dosen):
                    dosen_str = str(dosen).strip()
                    if dosen_str not in dosen_counters:
                        dosen_counters[dosen_str] = 1
                    else:
                        dosen_counters[dosen_str] += 1
                    row_data["dosen_pengampu"] = f"{dosen_str} {dosen_counters[dosen_str]:02d}"

                record = FormP3Raw(
                    id=str(next_num),
                    batch_id=batch_id,
                    semester=row_data.get("semester"),
                    kode_mk=row_data.get("kode_mk"),
                    mata_kuliah=row_data.get("mata_kuliah"),
                    sks=row_data.get("sks"),
                    kelas_paralel=row_data.get("kelas_paralel"),
                    dosen_pengampu=row_data.get("dosen_pengampu"),
                    rps=row_data.get("rps"),
                    bahan_ajar=row_data.get("bahan_ajar"),
                    buku_referensi=row_data.get("buku_referensi"),
                    sarana_prasarana=row_data.get("sarana_prasarana"),
                    keterangan_tambahan=row_data.get("keterangan_tambahan"),
                    created_at=now,
                    updated_at=now,
                )
                db.add(record)
                next_num += 1
                imported += 1

            db.commit()

            return jsonify({
                "status": "success",
                "message": f"Berhasil mengimpor {imported} baris dari Form P3.",
                "batch_id": batch_id,
                "imported": imported,
                "skipped": skipped,
                "columns_detected": list(set(col_mapping.values())),
            })
        finally:
            db.close()

    except Exception as e:
        return jsonify({"status": "error", "message": f"Gagal membaca file Excel: {str(e)}"}), 500


@app.route("/api/form-p3/batches", methods=["GET"])
def api_form_p3_batches():
    """List all import batches."""
    db = next(get_db())
    try:
        from sqlalchemy import func
        results = (
            db.query(
                FormP3Raw.batch_id,
                func.count(FormP3Raw.id).label("row_count"),
                func.min(FormP3Raw.created_at).label("imported_at"),
            )
            .filter(FormP3Raw.deleted_at.is_(None))
            .group_by(FormP3Raw.batch_id)
            .order_by(func.min(FormP3Raw.created_at).desc())
            .all()
        )
        return jsonify([
            {
                "batch_id": r.batch_id,
                "row_count": r.row_count,
                "imported_at": r.imported_at.isoformat() if r.imported_at else None,
            }
            for r in results
        ])
    finally:
        db.close()


@app.route("/api/form-p3/batch/<batch_id>", methods=["GET"])
def api_form_p3_batch_rows(batch_id):
    """Get all rows for a specific batch."""
    db = next(get_db())
    try:
        rows = (
            db.query(FormP3Raw)
            .filter(FormP3Raw.batch_id == batch_id)
            .filter(FormP3Raw.deleted_at.is_(None))
            .order_by(FormP3Raw.id)
            .all()
        )
        return jsonify([
            {
                "id": r.id,
                "batch_id": r.batch_id,
                "semester": r.semester,
                "kode_mk": r.kode_mk,
                "mata_kuliah": r.mata_kuliah,
                "sks": r.sks,
                "kelas_paralel": r.kelas_paralel,
                "dosen_pengampu": r.dosen_pengampu,
                "rps": r.rps,
                "bahan_ajar": r.bahan_ajar,
                "buku_referensi": r.buku_referensi,
                "sarana_prasarana": r.sarana_prasarana,
                "keterangan_tambahan": r.keterangan_tambahan,
                "created_at": r.created_at.isoformat() if r.created_at else None,
            }
            for r in rows
        ])
    finally:
        db.close()


@app.route("/api/form-p3/batch/<batch_id>", methods=["DELETE"])
def api_form_p3_batch_delete(batch_id):
    """Soft-delete all rows in a batch."""
    db = next(get_db())
    try:
        now = datetime.now()
        count = (
            db.query(FormP3Raw)
            .filter(FormP3Raw.batch_id == batch_id)
            .filter(FormP3Raw.deleted_at.is_(None))
            .update({"deleted_at": now}, synchronize_session="fetch")
        )
        db.commit()
        return jsonify({
            "status": "success",
            "message": f"Batch {batch_id} dihapus ({count} baris).",
            "deleted_count": count,
        })
    finally:
        db.close()


@app.route("/api/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy", "app": "Flask Genetic Algorithm"})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5001, debug=True)
