# The Alias System — The Most Important Concept in Omnitags

## What It Is

Every database table name, column name, human-readable label, and UI string in the app
is defined **once** in:

```
assets/json/app.postman_environment.json
```

The `declarew()` method in `OmnitagsController` reads this file on every request and
builds dozens of arrays that are then merged into every view via `load_page()`.

## The JSON Structure

```json
{
  "values": [
    { "key": "tabel_e13",            "value": "e13_scheduled_classes" },
    { "key": "tabel_e13_alias",      "value": "Scheduled Classes" },
    { "key": "tabel_e13_field1",     "value": "id" },
    { "key": "tabel_e13_field1_alias","value": "Id" },
    { "key": "tabel_e13_field2",     "value": "id_semester" },
    { "key": "tabel_e13_field2_alias","value": "Id Semester" },
    ...
  ]
}
```

### Naming Convention

| Key pattern | Meaning | Example value |
|---|---|---|
| `tabel_xxx` | Physical DB table name | `e13_scheduled_classes` |
| `tabel_xxx_alias` | Human label for the table | `Scheduled Classes` |
| `tabel_xxx_fieldN` | Physical DB column name | `id_semester` |
| `tabel_xxx_fieldN_alias` | Human label for the column | `Id Semester` |
| `tabel_xxx_fieldN_valueN` | Enum/constant value | `classroom`, `lab` |

### E8–E13 Scheduling Table Aliases (complete)

| Key | Value (real DB name) |
|---|---|
| `tabel_e8` | `e8_semesters` |
| `tabel_e8_field1` | `id` |
| `tabel_e8_field2` | `name` |
| `tabel_e8_field3` | `year` |
| `tabel_e8_field4` | `term` |
| `tabel_e8_field5` | `starts_on` |
| `tabel_e8_field6` | `ends_on` |
| `tabel_e8_field7` | `is_active` |
| `tabel_e9` | `e9_lecturers` |
| `tabel_e9_field2` | `nidn` |
| `tabel_e9_field3` | `name` |
| `tabel_e9_field4` | `email` |
| `tabel_e9_field5` | `max_daily_slots` |
| `tabel_e10` | `e10_rooms` |
| `tabel_e10_field2` | `code` |
| `tabel_e10_field3` | `name` |
| `tabel_e10_field4` | `building` |
| `tabel_e10_field5` | `capacity` |
| `tabel_e10_field6` | `type` (`classroom` or `lab`) |
| `tabel_e11` | `e11_courses` |
| `tabel_e11_field2` | `code` |
| `tabel_e11_field3` | `name` |
| `tabel_e11_field4` | `sks` |
| `tabel_e11_field5` | `requires_lab` |
| `tabel_e12` | `e12_course_offerings` |
| `tabel_e12_field2` | `id_semester` |
| `tabel_e12_field3` | `id_course` |
| `tabel_e12_field4` | `id_lecturer` |
| `tabel_e12_field5` | `section` |
| `tabel_e12_field6` | `enrolled_students` |
| `tabel_e13` | `e13_scheduled_classes` |
| `tabel_e13_field2` | `id_semester` |
| `tabel_e13_field3` | `id_course_offering` |
| `tabel_e13_field4` | `id_room` |
| `tabel_e13_field5` | `day_of_week` |
| `tabel_e13_field6` | `start_slot` |
| `tabel_e13_field7` | `is_locked` |

## How `declarew()` Builds Arrays

When `$this->declarew()` is called in any controller method, it:

1. Reads the JSON file
2. For each `{key, value}` pair, populates:

```php
$this->aliases['tabel_e13']       = 'e13_scheduled_classes';  // DB table name
$this->aliases['tabel_e13_field5'] = 'day_of_week';            // DB column name

$this->v_post['tabel_e13_field5'] = post('txt_day_of_week');   // POST value
$this->v_input['tabel_e13_field5_input'] = 'txt_day_of_week';  // HTML input name

$this->v1['tabel_e13'] = 'contents/tabel_e13/index';           // view path
$this->v3['tabel_e13'] = 'contents/tabel_e13/admin';           // admin view path

$this->title['tabel_e13_alias_v3'] = 'Scheduled Classes Data'; // page title
```

3. Merges all into `$this->package`

## How View Variables Are Available

`load_page()` merges `$data1` (controller-specific) with `$this->package` (global aliases):

```php
$data = array_merge($data1, $this->package);
load_view_data($view_name, $data);
```

In the view, every alias key becomes a PHP variable:

```php
// In view, automatically available:
$tabel_e13                // = 'e13_scheduled_classes'
$tabel_e13_alias          // = 'Scheduled Classes'
$tabel_e13_field5         // = 'day_of_week'
$tabel_e13_field5_alias   // = 'Day Of Week'
$tabel_e13_field5_input   // = 'txt_day_of_week'  (for HTML input name=)
```

## Critical Rule: Aliases vs. Physical Columns

The `get_xxx_by_field()` model method resolves field names **through aliases**:

```php
// CORRECT — 'tabel_e13_field2' resolves to 'id_semester' via aliases
$this->tl_e13->get_e13_by_field('tabel_e13_field2', $semester_id);

// WRONG — 'is_locked' has no alias key → PHP Notice + broken SQL
$this->tl_e13->get_e13_by_field('is_locked', 1);
```

For raw DB columns that aren't in the alias map (e.g., `is_locked`, `deleted_at`,
`created_at`, `updated_at`, `updated_by`), use the query builder directly:

```php
$this->db->where($this->aliases['tabel_e13_field2'], $semester_id);
$this->db->where('is_locked', 1);  // raw column — no alias lookup
$result = $this->db->get($this->aliases['tabel_e13'])->result();
```

## How to Find a Key

If you know the real column name and need the alias key, grep the JSON:

```bash
grep "id_semester" assets/json/app.postman_environment.json
# → "tabel_e12_field2" and "tabel_e13_field2"
```
