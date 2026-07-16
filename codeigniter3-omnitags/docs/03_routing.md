# Routing — How URLs Map to Controllers

## How Routes Are Generated

`application/config/routes.php` reads `app.postman_environment.json` and auto-generates
routes for **every alias key** in the file. You never write individual routes for
standard CRUD operations.

For each alias key (e.g., `tabel_e13`), the file generates:

```php
// The table alias value is the URL segment: e13_scheduled_classes/...
// The controller prefix is: Tabel_e13Controller/...
```

### Route Groups

```php
// 1. VIEW ROUTES — no extra segment, maps directly
$viewRoutes = ['index','daftar','admin','archive','laporan','konfirmasi','profil'];
// → URL: tabel_e13/admin  → Tabel_e13Controller/admin

// 2. COMMON FUNCTION ROUTES — no extra segment, ID via POST body
$commonFunctionRoutes = ['tambah','update','filter','filter_user','move_slot'];
// → URL: tabel_e13/tambah → Tabel_e13Controller/tambah

// 3. UNCOMMON FUNCTION ROUTES — one ID segment in URL
$uncommonFunctionRoutes = ['soft_delete','restore','history','detail',
                           'aktifkan','nonaktifkan','lihat','push','delete',
                           'print','sync_theme','approve','reject'];
// → URL: tabel_e13/ABC01/soft_delete → Tabel_e13Controller/soft_delete/ABC01

// 4. UNIQUE FUNCTION ROUTES — one-off routes (login, logout, etc.)
$uniqueFunctionRoutes = ['login','signup','logout','cari','book', ...];

// 5. CATCH-ALL (last resort)
// → URL: tabel_e13/ABC01 → Tabel_e13Controller/detail/ABC01
```

## URL ↔ Controller Mapping Examples

| URL typed in browser | Controller method called |
|---|---|
| `tabel_e13/admin` | `Tabel_e13Controller::admin()` |
| `tabel_e13/tambah` | `Tabel_e13Controller::tambah()` |
| `tabel_e13/update` | `Tabel_e13Controller::update()` |
| `tabel_e13/move_slot` | `Tabel_e13Controller::move_slot()` |
| `tabel_e13/ABC01/soft_delete` | `Tabel_e13Controller::soft_delete('ABC01')` |
| `tabel_e13/ABC01/history` | `Tabel_e13Controller::history('ABC01')` |
| `tabel_e13/ABC01` | `Tabel_e13Controller::detail('ABC01')` |
| `SchedulingController/optimize/1` | `SchedulingController::optimize('1')` |
| `SchedulingController/admin` | `SchedulingController::admin()` |

> **Note:** `SchedulingController` is a custom controller not in the JSON alias file.
> Its routes follow CI3 default routing (class/method/param).

## Common 404 Causes

### 1. Adding a new method without knowing its route group

If your method receives its ID via POST body → put it in `$commonFunctionRoutes`.  
If your method receives ID via the URL segment → put it in `$uncommonFunctionRoutes`.

**The `move_slot` bug (already fixed):**  
It was in `$uncommonFunctionRoutes`, generating `tabel_e13/([id])/move_slot`.  
But `handleDrop()` POSTs to `tabel_e13/move_slot` with no URL segment.  
Fix: moved to `$commonFunctionRoutes`.

### 2. Using the alias key value in URLs instead of the alias key

The URL segment is the **alias key** (e.g., `tabel_e13`), not the DB table name
(`e13_scheduled_classes`). The routes file maps `$item2['key']` (the alias key) to
`$item2['value'] . 'Controller'` (the controller class prefix).

Wait — re-check: the route uses `$item2['value']` as the URL and
`$item2['key'] . 'Controller'` as the controller. So:

- URL: `tabel_e13/admin` → controller: `Tabel_e13Controller/admin` ✓

### 3. Controller class name mismatch

The controller filename and class name must match the pattern:
- File: `Tabel_e13Controller.php`
- Class: `class Tabel_e13Controller extends OmnitagsController`

### 4. Method not in any route group + not in routes.php

Custom controller methods that aren't in any auto-generated group will 404.
Either add the method name to the appropriate group in `routes.php`, or add a
manual route entry.

## Adding a Custom Route Manually

For special cases (like `SchedulingController`), add above the foreach loop:

```php
// Manual routes before the auto-generation loop
$route['SchedulingController/admin']          = 'SchedulingController/admin';
$route['SchedulingController/optimize/(:num)'] = 'SchedulingController/optimize/$1';
```

Or simply use CI3's default routing — it works for controllers not in the JSON file.
