# Migrating Omnitags → Laravel 11

## Why Laravel?

The `inspirations/laravel11-scheduling/` folder in this repo is a **partial
proof-of-concept** already built in Laravel 11. It covers the scheduling
domain (E8–E13), authentication, and a drag-and-drop timetable view.
Reading its source compiled views (`storage/framework/views/*.php`) gives
a head start — the UI patterns and domain logic are already translated.

Laravel 11 is the recommended long-term target because:
- PHP 8.2+ native (typed properties, enums, match expressions)
- Eloquent ORM replaces the JSON alias system with typed models
- Built-in queue system → `optimize()` can run as a background job
- Livewire or Inertia.js → reactive drag-and-drop without full SPA rewrite
- Laravel Sanctum → API auth for mobile/Flutter consumers
- First-class testing (Pest/PHPUnit)

## Concept Mapping: CI3 → Laravel 11

| CI3 (Omnitags) | Laravel 11 Equivalent |
|---|---|
| `app.postman_environment.json` alias file | Eloquent model class properties |
| `$this->aliases['tabel_e13']` | `ScheduledClass::class` (the model is the alias) |
| `$this->aliases['tabel_e13_field5']` | `ScheduledClass::$table = 'e13_scheduled_classes'`; column `day_of_week` |
| `$this->tl_e13->get_all_e13()` | `ScheduledClass::all()` |
| `$this->tl_e13->get_e13_by_field('tabel_e13_field2', $id)` | `ScheduledClass::where('id_semester', $id)->get()` |
| `$this->tl_e13->insert_e13($data)` | `ScheduledClass::create($data)` |
| `$this->tl_e13->update_e13($data, $id)` | `ScheduledClass::find($id)->update($data)` |
| `$this->page_session_3()` | `middleware('role:admin')` |
| `$this->views['flash1']` | `session()->flash('status', $msg)` |
| `set_flashdata('toast', ...)` | `back()->with('toast', $msg)` |
| `redirect($_SERVER['HTTP_REFERER'])` | `back()` |
| `$this->add_code('tabel_e13', 'id', 5, '13')` | Auto-increment PK or UUID |
| `$this->v_post['tabel_e13_field5']` | `$request->input('txt_day_of_week')` or `$request->day_of_week` |
| `validate_all(...)` | `$request->validate([...])` |
| `helpers/button_helper.php`, `modal_helper.php` | Blade components: `<x-btn-tambah />` |
| `view_switcher()` | AlpineJS / Livewire toggle |
| `DataTables + jQuery` | Livewire tables or DataTables (kept) |
| `layouts/template_admin.php` | `layouts/app.blade.php` |

## The Alias File → Eloquent Models

Each JSON table entry becomes one Eloquent model. The concept of "one source of truth"
is maintained — it's just class-based instead of JSON-based.

### Example: `ScheduledClass` Model

```php
<?php
// app/Models/ScheduledClass.php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class ScheduledClass extends Model
{
    use SoftDeletes;

    protected $table      = 'e13_scheduled_classes';
    protected $primaryKey = 'id';
    public    $incrementing = false;   // custom string IDs like '1300001'
    protected $keyType    = 'string';

    protected $fillable = [
        'id', 'id_semester', 'id_course_offering',
        'id_room', 'day_of_week', 'start_slot', 'is_locked', 'updated_by',
    ];

    protected $casts = [
        'is_locked'  => 'boolean',
        'day_of_week' => 'integer',
        'start_slot'  => 'integer',
    ];

    // Relationships
    public function semester()     { return $this->belongsTo(Semester::class, 'id_semester'); }
    public function courseOffering(){ return $this->belongsTo(CourseOffering::class, 'id_course_offering'); }
    public function room()         { return $this->belongsTo(Room::class, 'id_room'); }

    // Computed: slot duration from course SKS
    public function slotDuration(): int
    {
        return max(1, $this->courseOffering->course->sks ?? 1);
    }
}
```

### All Scheduling Models

| Model class | Table | Key relationships |
|---|---|---|
| `Semester` | `e8_semesters` | hasMany CourseOffering, hasMany ScheduledClass |
| `Lecturer` | `e9_lecturers` | hasMany CourseOffering |
| `Room` | `e10_rooms` | hasMany ScheduledClass |
| `Course` | `e11_courses` | hasMany CourseOffering |
| `CourseOffering` | `e12_course_offerings` | belongsTo Semester, Course, Lecturer; hasOne ScheduledClass |
| `ScheduledClass` | `e13_scheduled_classes` | belongsTo CourseOffering, Room |

## Request Handling — The `txt_` Prefix

CI3 Omnitags uses `txt_{column_name}` as the HTML `<input name>`. In Laravel, you have
two options:

### Option A — Keep the `txt_` prefix (fastest migration)

```php
// FormRequest
public function rules(): array {
    return [
        'txt_id_semester'        => 'required|string',
        'txt_id_course_offering' => 'required|string',
        'txt_day_of_week'        => 'required|integer|between:1,5',
        'txt_start_slot'         => 'required|integer|between:0,7',
    ];
}
// In controller:
$data = [
    'id_semester'        => $request->txt_id_semester,
    'id_course_offering' => $request->txt_id_course_offering,
    'day_of_week'        => $request->txt_day_of_week,
];
```

### Option B — Clean names (recommended for new code)

Remove the `txt_` prefix in Blade templates and use Laravel naming conventions.

## Routes

```php
// routes/web.php
use App\Http\Controllers\ScheduledClassController;

Route::middleware(['auth', 'role:admin'])->group(function () {
    Route::get('/tabel_e13/admin',        [ScheduledClassController::class, 'admin']);
    Route::get('/tabel_e13/laporan',      [ScheduledClassController::class, 'laporan']);
    Route::post('/tabel_e13/tambah',      [ScheduledClassController::class, 'tambah']);
    Route::post('/tabel_e13/update',      [ScheduledClassController::class, 'update']);
    Route::post('/tabel_e13/move-slot',   [ScheduledClassController::class, 'moveSlot']);
    Route::post('/tabel_e13/{id}/soft-delete', [ScheduledClassController::class, 'softDelete']);
});
Route::get('/tabel_e13',                 [ScheduledClassController::class, 'index']);
```

## Controller

```php
<?php
namespace App\Http\Controllers;

use App\Models\ScheduledClass;
use App\Models\Semester;
use Illuminate\Http\Request;

class ScheduledClassController extends Controller
{
    public function admin()
    {
        return view('tabel_e13.admin', [
            'tbl_e13' => ScheduledClass::with(['courseOffering.course','room'])->get(),
            'tbl_e8'  => Semester::all(),
            'tbl_e10' => \App\Models\Room::all(),
            'tbl_e12' => \App\Models\CourseOffering::all(),
        ]);
    }

    public function moveSlot(Request $request)
    {
        $request->validate([
            'id'          => 'required|string|exists:e13_scheduled_classes,id',
            'day_of_week' => 'required|integer|between:1,5',
            'start_slot'  => 'required|integer|between:0,7',
        ]);

        $sc = ScheduledClass::findOrFail($request->id);

        if ($sc->is_locked) {
            return back()->with('error', 'Jadwal terkunci tidak dapat dipindah.');
        }

        $sc->update([
            'day_of_week' => $request->day_of_week,
            'start_slot'  => $request->start_slot,
            'updated_by'  => auth()->id(),
        ]);

        return back()->with('success', 'Jadwal berhasil dipindah.');
    }
}
```

## Scheduling Optimizer → Laravel Job

Move `SchedulingController::optimize()` to a **queued job** so it doesn't block the
HTTP thread when there are many offerings:

```php
// app/Jobs/OptimizeSchedule.php
namespace App\Jobs;

use App\Models\{Semester, ScheduledClass, CourseOffering, Room};
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;

class OptimizeSchedule implements ShouldQueue
{
    use Queueable;

    public function __construct(public string $semesterId) {}

    public function handle(): void
    {
        // 1. Delete non-locked entries for this semester
        ScheduledClass::where('id_semester', $this->semesterId)
                       ->where('is_locked', false)
                       ->delete();

        // 2. Reserve locked slots (same logic as SchedulingController::optimize())
        $lecturerSlots = [];
        $roomSlots     = [];

        $locked = ScheduledClass::with('courseOffering.course')
                    ->where('id_semester', $this->semesterId)
                    ->where('is_locked', true)
                    ->get();

        foreach ($locked as $l) {
            $this->markSlots($lecturerSlots, $roomSlots,
                $l->courseOffering->id_lecturer, $l->id_room,
                $l->day_of_week, $l->start_slot,
                $l->courseOffering->course->sks);
        }

        // 3. Iterate offerings and schedule greedily (same algorithm)
        $offerings = CourseOffering::with('course')
                        ->where('id_semester', $this->semesterId)
                        ->get()
                        ->sortByDesc(fn($o) => $o->course->sks);

        foreach ($offerings as $offering) {
            if (ScheduledClass::where('id_course_offering', $offering->id)
                               ->where('is_locked', true)->exists()) {
                continue;
            }
            // ... same day/slot search logic as current SchedulingController
        }
    }

    private function markSlots(array &$lec, array &$room, ...) { /* same as current */ }
}

// In controller — dispatch and return immediately
OptimizeSchedule::dispatch($semesterId);
return back()->with('success', 'Optimasi sedang berjalan di background.');
```

## Views — Blade vs PHP

CI3 views are plain PHP. They map almost 1:1 to Blade:

```php
// CI3 view
<?php foreach ($tbl_e13->result() as $tl_e13): ?>
  <tr><td><?= $tl_e13->$tabel_e13_field5 ?></td></tr>
<?php endforeach; ?>

// Blade equivalent
@foreach ($tbl_e13 as $tl_e13)
  <tr><td>{{ $tl_e13->day_of_week }}</td></tr>
@endforeach
```

The helper functions (`btn_tambah()`, `modal_header()`, etc.) become **Blade components**:

```blade
{{-- resources/views/components/btn-tambah.blade.php --}}
<button class="btn btn-success" data-toggle="modal" data-target="#tambah">+ Add</button>

{{-- Usage --}}
<x-btn-tambah />
```

## Migration Steps (Ordered)

```
1. Install: composer create-project laravel/laravel omnitags-laravel
2. Set up .env with database credentials
3. Create migrations for e8–e13 tables (run: php artisan make:migration)
4. Import existing data: mysql < omnitags_dump.sql
5. Create Eloquent models with relationships (start with E11, E9, E10, then E8, E12, E13)
6. Set up Jetstream or Breeze for auth (has roles built-in or add spatie/laravel-permission)
7. Create one controller at a time, starting with the simplest (e.g., Tabel_e8Controller)
8. Convert helpers to Blade components (keep button/modal HTML identical to avoid CSS rework)
9. Port scheduling optimizer to OptimizeSchedule Job
10. Port views: replace <?php foreach ?> with @foreach, <?= ?> with {{ }}
11. Test: admin CRUD, optimization dispatch, drag-and-drop move_slot
```

## What You Get That CI3 Cannot Do

```
✓ php artisan queue:work → optimize() runs async
✓ Typed Eloquent models → IDE autocomplete, no silent null bugs
✓ Laravel Telescope → inspect every query, job, request in dev
✓ Laravel Sanctum → add mobile API without changing any logic
✓ PHPStan / Larastan → static analysis catches alias typos at compile time
✓ PHP 8.3 enums → replace 'classroom'/'lab' string checks with Room::Type enum
```
