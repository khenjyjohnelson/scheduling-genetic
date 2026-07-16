# Migrating Omnitags → CodeIgniter 4

## Why CI4 First?

CI4 is the lowest-friction migration path:
- Same PHP ecosystem, same mental model
- Requires PHP 7.4+ minimum (8.1+ recommended)
- Same MVC structure — controllers, models, views all look familiar
- CI4's `Model` class adds query builder, soft-delete, timestamps natively

## Concept Mapping: CI3 → CI4

| CI3 (Omnitags) | CI4 Equivalent |
|---|---|
| `extends CI_Controller` | `extends BaseController` |
| `extends CI_Model` | `extends Model` |
| `$this->load->model()` | Auto-discovered or `new Tabel_e13()` |
| `$this->load->helper()` | `helper(['button','modal'])` in constructor |
| `$this->load->library('session')` | Built-in via `$session` service |
| `$this->input->post('txt_day_of_week')` | `$this->request->getPost('txt_day_of_week')` |
| `$this->input->get('txt_id_semester')` | `$this->request->getGet('txt_id_semester')` |
| `redirect($_SERVER['HTTP_REFERER'])` | `return redirect()->back()` |
| `set_flashdata('pesan', $msg)` | `session()->setFlashdata('pesan', $msg)` |
| `get_flashdata('pesan')` | `session()->getFlashdata('pesan')` |
| `site_url('tabel_e13/admin')` | `site_url('tabel_e13/admin')` ← same |
| `$this->db->get('table')` | `$this->db->table('table')->get()` |
| `userdata('id')` | `session()->get('id')` |

## The Alias System in CI4

The JSON alias file still works in CI4 — just move its load logic to a **Service**:

### `app/Config/Aliases.php` (new file)

```php
<?php
namespace Config;

class Aliases
{
    private static array $map = [];

    public static function load(): void
    {
        $json = file_get_contents(FCPATH . 'assets/json/app.postman_environment.json');
        $data = json_decode($json, true)['values'];
        foreach ($data as $item) {
            self::$map[$item['key']] = $item['value'];
        }
    }

    public static function get(string $key): string
    {
        return self::$map[$key] ?? $key;
    }

    public static function all(): array
    {
        return self::$map;
    }
}
```

Call `Aliases::load()` in `app/Config/Boot/constants.php` or a custom filter.

### In Controllers

```php
// CI3
$this->aliases['tabel_e13']
// CI4
\Config\Aliases::get('tabel_e13')
```

## CI4 Model (Tabel_e13 Example)

CI4's `Model` class handles soft-delete, timestamps, and validation natively:

```php
<?php
namespace App\Models;

use CodeIgniter\Model;

class Tabel_e13Model extends Model
{
    protected string $table       = 'e13_scheduled_classes'; // or from Aliases::get()
    protected string $primaryKey  = 'id';
    protected string $returnType  = 'object';

    // Soft delete support built-in
    protected bool $useSoftDeletes = true;
    protected string $deletedField = 'deleted_at';

    // Timestamps built-in
    protected bool $useTimestamps  = true;
    protected string $createdField = 'created_at';
    protected string $updatedField = 'updated_at';

    protected array $allowedFields = [
        'id', 'id_semester', 'id_course_offering',
        'id_room', 'day_of_week', 'start_slot', 'is_locked', 'updated_by',
    ];

    // Replaces get_e13_by_field()
    public function getByField(string|array $fields, mixed $params): object|array|null
    {
        if (is_array($fields)) {
            foreach ($fields as $i => $field) {
                $this->where(\Config\Aliases::get($field), $params[$i]);
            }
        } else {
            $this->where(\Config\Aliases::get($fields), $params);
        }
        return $this->orderBy('id', 'DESC')->findAll();
    }
}
```

## CI4 Controller (Tabel_e13Controller Example)

```php
<?php
namespace App\Controllers;

use App\Models\Tabel_e13Model;
use App\Models\Tabel_e8Model;

class Tabel_e13Controller extends BaseController
{
    protected Tabel_e13Model $e13;
    protected Tabel_e8Model  $e8;

    public function initController(...)
    {
        parent::initController(...);
        helper(['button', 'modal', 'input', 'tampil', 'views', 'session']);
        $this->e13 = new Tabel_e13Model();
        $this->e8  = new Tabel_e8Model();
    }

    public function admin()
    {
        // Access: admin only
        if (session()->get('role') !== \Config\Aliases::get('tabel_c2_field6_value3')) {
            return redirect()->to('invalid');
        }

        $data = [
            'title'   => 'Scheduled Classes Data',
            'tbl_e13' => $this->e13->orderBy('id', 'DESC')->findAll(),
            'tbl_e8'  => $this->e8->findAll(),
        ];

        return view('contents/tabel_e13/admin', $data);
    }

    public function tambah()
    {
        if (session()->get('role') !== \Config\Aliases::get('tabel_c2_field6_value3')) {
            return redirect()->to('invalid');
        }

        $post = $this->request->getPost();
        $id   = $this->generateCode('e13_scheduled_classes', 5, '13');

        $this->e13->insert([
            'id'                => $id,
            'id_semester'       => $post['txt_id_semester']       ?? null,
            'id_course_offering'=> $post['txt_id_course_offering'] ?? null,
            'id_room'           => $post['txt_id_room']            ?? null,
            'day_of_week'       => $post['txt_day_of_week']        ?? null,
            'start_slot'        => $post['txt_start_slot']         ?? null,
            'updated_by'        => session()->get('id'),
        ]);

        session()->setFlashdata('pesan', 'Data berhasil disimpan.');
        return redirect()->back();
    }

    public function moveSlot()
    {
        $id   = $this->request->getPost('id');
        $day  = (int) $this->request->getPost('day_of_week');
        $slot = (int) $this->request->getPost('start_slot');

        $row = $this->e13->find($id);
        if ($row && $row->is_locked) {
            session()->setFlashdata('pesan', 'Jadwal terkunci tidak dapat dipindah.');
            return redirect()->back();
        }

        $this->e13->update($id, ['day_of_week' => $day, 'start_slot' => $slot,
                                  'updated_by' => session()->get('id')]);

        session()->setFlashdata('pesan', 'Jadwal berhasil dipindah.');
        return redirect()->back();
    }

    private function generateCode(string $table, int $digits, string $prefix): string
    {
        $last = $this->db->table($table)->orderBy('id', 'DESC')->limit(1)->get()->getRow();
        $next = $last ? (intval(substr($last->id, -$digits)) + 1) : 1;
        return sprintf($prefix . '%0' . $digits . 'd', $next);
    }
}
```

## Routing in CI4

CI4 uses explicit route definitions in `app/Config/Routes.php`. 
You can replicate the JSON auto-generation:

```php
// app/Config/Routes.php
$json  = file_get_contents(FCPATH . 'assets/json/app.postman_environment.json');
$items = json_decode($json, true)['values'];

foreach ($items as $item) {
    $key    = $item['key'];   // 'tabel_e13'
    $prefix = $key . 'Controller';

    // View routes
    foreach (['index','admin','laporan','archive'] as $m) {
        $routes->get("$key/$m", "$prefix::$m");
    }
    // Function routes (POST, no URL segment ID)
    foreach (['tambah','update','moveSlot'] as $m) {
        $routes->post("$key/$m", "$prefix::$m");
    }
    // Routes with ID in URL
    foreach (['softDelete','history','detail'] as $m) {
        $routes->get("$key/(:segment)/$m", "$prefix::$m/$1");
        $routes->post("$key/(:segment)/$m", "$prefix::$m/$1");
    }
}
```

## Key CI4 Improvements You Gain

| Feature | CI3 (manual) | CI4 (built-in) |
|---|---|---|
| Soft deletes | Manual `deleted_at` | `useSoftDeletes = true` |
| Timestamps | Manual `date()` calls | `useTimestamps = true` |
| Model validation | Manual `validate_all()` helper | `$validationRules` in Model |
| Response types | `echo` / `load_view_data()` | `return view(...)` |
| PHP 8 compatibility | Breaks on 8.x | Native 8.x support |
| Namespaces | None | PSR-4 autoloading |

## Migration Steps (Ordered)

```
1. Create new CI4 project: composer create-project codeigniter4/appstarter omnitags-ci4
2. Copy assets/json/app.postman_environment.json → same path
3. Copy assets/ (css, js, datatables, bootstrap, fontawesome)
4. Migrate helpers one by one (they are plain PHP functions — mostly copy-paste)
5. Create typed Model class for each Tabel_xxx.php
6. Create controller for each Tabel_xxxController.php
7. Copy views/contents/ — view files are HTML+PHP, mostly identical
8. Copy views/partials/ — update any CI3-specific helpers to CI4 equivalents
9. Set up routes.php with auto-generation from JSON
10. Test: /tabel_e13/admin, /tabel_e13/tambah (POST), /tabel_e13/{id}/soft_delete
```
