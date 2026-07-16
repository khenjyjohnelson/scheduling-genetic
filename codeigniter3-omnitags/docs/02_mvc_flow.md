# MVC Flow — How a Page Request Works

## The Complete Request Cycle

```
Browser → routes.php → XxxController → declarew() → session check
       → build $data1 → load_page() → merge with $package → view renders
```

## 1. routes.php — Auto-Generated Routes

Routes are not manually written. The `routes.php` file reads the same JSON alias file
and auto-generates routes for every table key. See `03_routing.md` for full details.

## 2. Controller Structure

Every controller extends `OmnitagsController` and **must** call `declarew()` first:

```php
class Tabel_e13Controller extends OmnitagsController
{
    public function __construct()
    {
        parent::__construct();
        // Load models this controller needs
        $this->load->model(['Tabel_e8', 'Tabel_e9', 'Tabel_e10', 'Tabel_e11',
                            'Tabel_e12', 'Tabel_e13']);
    }

    public function admin()
    {
        $this->declarew();       // ALWAYS first — builds all alias arrays
        $this->page_session_3(); // Access control — admin only

        $data1 = array(
            'title'   => $this->title['tabel_e13_alias_v3'],  // "Scheduled Classes Data"
            'konten'  => $this->v3['tabel_e13'],              // view: contents/tabel_e13/admin
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
            'tbl_e13' => $this->tl_e13->get_all_e13(),
            'tbl_e8'  => $this->tl_e8->get_all_e8(),
            // ... other related tables
        );

        $this->load_page('tabel_e13', 'layouts/template_admin', $data1);
    }
}
```

### Controller Method Access Levels

| Method | Who can call it | Use for |
|---|---|---|
| `session_all()` + `page_session_all()` | All logged-in roles | Public functions & pages |
| `session_3()` + `page_session_3()` | Admin role (value3) | Admin actions & pages |
| `session_2()` + `page_session_2()` | Role 2 | Mid-level access |

- `session_X()` — for **function** methods (tambah, update, soft_delete…)
- `page_session_X()` — for **page** methods (index, admin, laporan…)

### Standard View Path Shorthands

```php
$this->v1['tabel_e13']  // 'contents/tabel_e13/index'    — public listing
$this->v2['tabel_e13']  // 'contents/tabel_e13/daftar'   — dashboard listing
$this->v3['tabel_e13']  // 'contents/tabel_e13/admin'    — admin CRUD
$this->v4['tabel_e13']  // 'contents/tabel_e13/laporan'  — print/report
$this->v8['tabel_e13']  // 'contents/tabel_e13/detail'   — detail page
$this->v9['tabel_e13']  // 'contents/tabel_e13/archive'  — archive listing
```

### Standard Title Shorthands

```php
$this->title['tabel_e13_alias_v1']  // = "Scheduled Classes"
$this->title['tabel_e13_alias_v3']  // = "Scheduled Classes Data"
$this->title['tabel_e13_alias_v8']  // = "Details of Scheduled Classes"
```

## 3. load_page() — The View Renderer

```php
public function load_page($tabel, $view_name, $data1)
{
    $this->tl_ot->create_or_update_history_table($tabel); // auto-creates history table
    $data = array_merge($data1, $this->package);          // merges aliases into data
    set_userdata('previous_url', current_url());           // saves for redirect
    $this->track_page();                                   // page analytics
    load_view_data($view_name, $data);                     // renders the view
}
```

The first argument (`$tabel`) is the alias key (e.g., `'tabel_e13'`) — it tells the system
which history table to maintain. Pass `''` if no history tracking is needed.

The `$view_name` is the **layout** file, not the content file. The layout file includes
the content via `$konten` from `$data1`:

```php
// layouts/template_admin.php includes:
<?php load_view($konten, $data); ?>
```

## 4. Model Pattern

All models follow the same pattern using `$this->aliases` inherited from CI_Model:

```php
class Tabel_e13 extends CI_Model
{
    public function get_all_e13()
    {
        $this->db->where('deleted_at', NULL);
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e13']); // uses alias for table name
    }

    // Field lookup via alias — works for alias keys ONLY, not raw columns
    public function get_e13_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e13']);
    }

    public function insert_e13($data)
    {
        return $this->db->insert($this->aliases['tabel_e13'], $data);
    }

    public function update_e13($data, $param1)
    {
        $this->db->where('id', $param1);
        return $this->db->update($this->aliases['tabel_e13'], $data);
    }
}
```

### Model Instance Naming

Models are accessed via `$this->tl_xxx` where `xxx` matches the model file stem:

```php
$this->tl_e8   // Tabel_e8 model
$this->tl_e13  // Tabel_e13 model
$this->tl_b1   // Tabel_b1 model (dekor/theme)
```

These are declared as public properties in `OmnitagsController` and auto-loaded by CI3.

## 5. Flash Notification Pattern

```php
// Show a toast notification on next page load
set_flashdata($this->views['flash1'], 'Your message here');
set_flashdata('toast', $this->views['flash1_func1']);
redirect($_SERVER['HTTP_REFERER']);

// To re-open the tambah modal after a failed save:
set_flashdata($this->views['flash2'], 'Validation error message');
set_flashdata('modal', $this->views['flash2_func1']);
redirect($_SERVER['HTTP_REFERER']);
```

| Key | Flash key | Modal triggered |
|---|---|---|
| `views['flash1']` | `'pesan'` | Toast (#element) |
| `views['flash2']` | `'pesan_tambah'` | `.tambah` modal |
| `views['flash3']` | `'pesan_ubah'` | `.ubah` modal |
| `views['flash4']` | `'pesan_lihat'` | `.lihat` modal |

## 6. Typical CRUD Function Method

```php
public function tambah()
{
    $this->declarew();
    $this->session_3();  // admin-only action

    // Validate required POST fields
    validate_all(
        array($this->v_post['tabel_e13_field2']),  // reads txt_id_semester from POST
        $this->views['flash2'],        // error flash key
        'tambah'                       // modal CSS class to re-open on error
    );

    // Generate a new ID code (prefix '13', 5 digits)
    $code = $this->add_code('tabel_e13', 'id', 5, '13');

    $data = array(
        'id'                                => $code,
        $this->aliases['tabel_e13_field2'] => $this->v_post['tabel_e13_field2'],
        $this->aliases['tabel_e13_field5'] => $this->v_post['tabel_e13_field5'],
        'created_at' => date("Y-m-d\TH:i:s"),
        'updated_by' => userdata('id'),
    );

    $aksi = $this->tl_e13->insert_e13($data);
    $this->insert_history('tabel_e13', $data);

    $notif = $this->handle_4c($aksi, 'tabel_e13', $code);
    redirect($_SERVER['HTTP_REFERER']);
}
```

### `$this->v_post['tabel_e13_field5']`

This reads `$_POST['txt_day_of_week']`.  
The input `name` attribute in the view must be `txt_day_of_week`.  
Use `input_add()` helper — it generates the correct `name` automatically.

## 7. Dekor (Decorative Badge)

Every page header shows a small decorative badge image:

```php
'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
```

In the view header:
```php
foreach ($dekor->result() as $dk):
    echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
endforeach
```
