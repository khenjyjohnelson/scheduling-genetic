# Scheduling Domain — Tables E8–E13

## Domain Overview

```
E8 (Semesters)
    └─ E12 (Course Offerings)  ← E11 (Courses) + E9 (Lecturers)
            └─ E13 (Scheduled Classes)  ← E10 (Rooms)
```

The greedy optimization engine (`SchedulingController`) takes all E12 offerings for a
given semester and assigns each one a day (`day_of_week` 1–5) and time slot
(`start_slot` 0–7), writing results to E13. Locked E13 records (`is_locked=1`) are
never overwritten by the optimizer.

## Table Schemas

### E8 — Semesters (`e8_semesters`)

| Column | Type | Notes |
|---|---|---|
| `id` | varchar PK | |
| `name` | varchar | Display name |
| `year` | int | Academic year |
| `term` | varchar | e.g. "Ganjil" / "Genap" |
| `starts_on` | date | |
| `ends_on` | date | |
| `is_active` | tinyint | 1 = active semester |
| `deleted_at` | datetime | Soft delete |

### E9 — Lecturers (`e9_lecturers`)

| Column | Type | Notes |
|---|---|---|
| `id` | varchar PK | |
| `nidn` | varchar | National lecturer ID |
| `name` | varchar | |
| `email` | varchar | |
| `max_daily_slots` | int | Constraint for optimizer |
| `deleted_at` | datetime | |

### E10 — Rooms (`e10_rooms`)

| Column | Type | Notes |
|---|---|---|
| `id` | varchar PK | |
| `code` | varchar | Room code (e.g. "LAB-A") |
| `name` | varchar | |
| `building` | varchar | |
| `capacity` | int | |
| `type` | varchar | `'classroom'` or `'lab'` |
| `deleted_at` | datetime | |

### E11 — Courses (`e11_courses`)

| Column | Type | Notes |
|---|---|---|
| `id` | varchar PK | |
| `code` | varchar | Course code |
| `name` | varchar | |
| `sks` | int | Credit hours = slot duration |
| `requires_lab` | tinyint | 1 = needs a lab room |
| `deleted_at` | datetime | |

### E12 — Course Offerings (`e12_course_offerings`)

| Column | Type | Notes |
|---|---|---|
| `id` | varchar PK | |
| `id_semester` | varchar FK → E8.id | |
| `id_course` | varchar FK → E11.id | |
| `id_lecturer` | varchar FK → E9.id | |
| `section` | varchar | e.g. "A", "B" |
| `enrolled_students` | int | |
| `deleted_at` | datetime | |

### E13 — Scheduled Classes (`e13_scheduled_classes`)

| Column | Type | Notes |
|---|---|---|
| `id` | varchar PK | |
| `id_semester` | varchar FK → E8.id | |
| `id_course_offering` | varchar FK → E12.id | |
| `id_room` | varchar FK → E10.id | |
| `day_of_week` | int | 1=Senin, 2=Selasa, 3=Rabu, 4=Kamis, 5=Jumat |
| `start_slot` | int | 0-based slot index (0–7 = 8 slots) |
| `is_locked` | tinyint | 1 = do not overwrite in optimization |
| `deleted_at` | datetime | Soft delete |
| `updated_at` | datetime | |
| `updated_by` | varchar | user id |

## SchedulingController

Location: `application/controllers/SchedulingController.php`

This controller is **not** in the JSON alias file, so its routes follow
CI3 default routing (`ControllerClass/method/param`).

### Methods

| Method | URL | Access | Description |
|---|---|---|---|
| `admin()` | `SchedulingController/admin` | page_session_3 | Dashboard hub view |
| `optimize($semester_id)` | `SchedulingController/optimize/{id}` | session_3 | Run greedy optimizer |

### How `optimize()` Works

```
1. Delete all non-locked E13 records for the given semester
2. Load all locked E13 records → reserve their slots in $lecturer_slots / $room_slots
3. Load all E12 offerings for the semester (joined with E11 for SKS/requires_lab)
4. For each offering (sorted by SKS descending):
   a. Skip if it already has a locked schedule
   b. Try each day (1–5) × slot (0–7):
      - Check lecturer not busy for (slot … slot+SKS-1) on that day
      - Check room not busy for same range
      - If requires_lab → only consider rooms where type='lab'
   c. If a free slot found → insert new E13 record, mark slots used
   d. Else → increment $failed counter
5. Set flash: "{success} berhasil, {failed} gagal"
6. Redirect back
```

### Accessing Raw `is_locked` Column

The `is_locked` column is **NOT** in the alias map. Use raw `db->where()`:

```php
// CORRECT
$this->db->where($this->aliases['tabel_e13_field2'], $semester_id);
$this->db->where('is_locked', 1);
$locked = $this->db->get($this->aliases['tabel_e13'])->result();

// WRONG — causes "Undefined index: is_locked" PHP notice + broken SQL
$locked = $this->tl_e13->get_e13_by_field(['tabel_e13_field2','is_locked'], [...]);
```

## Admin Views Structure

### `scheduling/admin.php` — Dashboard Hub

- Stat cards for E8, E9, E10, E11 counts
- "Run Optimization" control panel with semester selector
- Shortcut cards to E12/E13 admin pages

### `tabel_e12/admin.php` — Course Offerings

- Standard CRUD (card + table views)
- **3rd view**: `#index-view` — public-preview (👁 button)
- **Optimasi modal**: semester selector → triggers `SchedulingController/optimize/{id}`

### `tabel_e13/admin.php` — Scheduled Classes

- Standard CRUD (card + table views)
- **3rd view**: `#index-view` — public-preview (👁 button)
- **4th view**: `#grid-view` — drag-and-drop timetable (🔲 button)
- **Optimasi modal**: semester selector

### `tabel_e13/index.php` — Public View

- Semester GET filter
- Card view (locked cards = `bg-primary`, unlocked = `bg-dark`)
- DataTable view (`id="data"`) with day labels (Senin–Jumat) and lock badge

## Drag-and-Drop Timetable

The grid view in `tabel_e13/admin.php` shows a 5-day × 8-slot matrix.

### UI Behavior

- Draggable cards have `draggable="true"` and `ondragstart="handleDragStart(event)"`
- Locked cards have `draggable="false"` and `cursor:not-allowed`
- Drop targets are `<td>` cells with `ondrop="handleDrop(event)"`

### Drop Flow

```js
handleDrop(e) {
    // 1. Shows confirm dialog
    // 2. Builds hidden form: {id, day_of_week, start_slot}
    // 3. POSTs to tabel_e13/move_slot
}
```

### `Tabel_e13Controller::move_slot()`

```
POST tabel_e13/move_slot
Body: id={record_id}, day_of_week={1-5}, start_slot={0-7}

1. Validates input
2. Checks is_locked on record → refuses if locked
3. Updates day_of_week and start_slot only
4. Flash success toast + redirect back
```

## Day Labels

```php
$day_labels = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
// day_of_week=1 → 'Senin', etc.
// Use: $day_labels[$row->day_of_week] ?? $row->day_of_week
```
