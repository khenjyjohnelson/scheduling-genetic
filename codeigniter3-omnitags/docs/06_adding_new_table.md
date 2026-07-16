# Adding a New Table — Complete Checklist

Follow these steps in order. A new table (e.g., `tabel_e14`) takes
roughly 30 minutes using this checklist.

## Step 1 — Database

```sql
CREATE TABLE e14_example (
    id          VARCHAR(10)  NOT NULL PRIMARY KEY,
    id_semester VARCHAR(10)  NOT NULL,
    name        VARCHAR(100) NOT NULL,
    is_active   TINYINT      DEFAULT 1,
    created_at  DATETIME,
    updated_at  DATETIME,
    updated_by  VARCHAR(50),
    deleted_at  DATETIME     NULL
);
```

Always include `deleted_at` for soft-delete support.

## Step 2 — JSON Alias File

Open `assets/json/app.postman_environment.json` and add entries **inside** the
`"values"` array. One entry per key-value pair:

```json
{ "key": "tabel_e14",              "value": "e14_example" },
{ "key": "tabel_e14_alias",        "value": "Example" },
{ "key": "tabel_e14_field1",       "value": "id" },
{ "key": "tabel_e14_field1_alias", "value": "Id" },
{ "key": "tabel_e14_field2",       "value": "id_semester" },
{ "key": "tabel_e14_field2_alias", "value": "Id Semester" },
{ "key": "tabel_e14_field3",       "value": "name" },
{ "key": "tabel_e14_field3_alias", "value": "Name" }
```

> After editing the JSON, all routes, aliases, view paths, and titles for the
> new table are **automatically available** everywhere in the app.

## Step 3 — Model

Create `application/models/Tabel_e14.php`:

```php
<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e14 extends CI_Model
{
    public function get_all_e14()
    {
        $this->db->where('deleted_at', NULL);
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e14']);
    }

    public function get_e14_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e14']);
    }

    public function insert_e14($data)
    {
        return $this->db->insert($this->aliases['tabel_e14'], $data);
    }

    public function update_e14($data, $param1)
    {
        $this->db->where('id', $param1);
        return $this->db->update($this->aliases['tabel_e14'], $data);
    }

    public function delete_e14_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        return $this->db->delete($this->aliases['tabel_e14']);
    }
}
```

## Step 4 — Controller

Create `application/controllers/Tabel_e14Controller.php`:

```php
<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

class Tabel_e14Controller extends OmnitagsController
{
    // Public page
    public function index()
    {
        $this->declarew();
        $this->session_all();

        $data1 = array(
            'title'   => $this->title['tabel_e14_alias_v1'],
            'konten'  => $this->v1['tabel_e14'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e14']),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
            'tbl_e8'  => $this->tl_e8->get_all_e8(),
        );

        $this->load_page('tabel_e14', 'layouts/template', $data1);
    }

    // Admin CRUD page
    public function admin()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title'   => $this->title['tabel_e14_alias_v3'],
            'konten'  => $this->v3['tabel_e14'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e14']),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
            'tbl_e8'  => $this->tl_e8->get_all_e8(),
        );

        $this->load_page('tabel_e14', 'layouts/template_admin', $data1);
    }

    // Add new record
    public function tambah()
    {
        $this->declarew();
        $this->session_3();

        validate_all(
            array($this->v_post['tabel_e14_field3']),
            $this->views['flash2'],
            'tambah'
        );

        $code = $this->add_code('tabel_e14', 'id', 5, '14');

        $data = array(
            'id'                                => $code,
            $this->aliases['tabel_e14_field2'] => $this->v_post['tabel_e14_field2'],
            $this->aliases['tabel_e14_field3'] => $this->v_post['tabel_e14_field3'],
            'created_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e14->insert_e14($data);
        $this->insert_history('tabel_e14', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e14', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Update record
    public function update()
    {
        $this->declarew();
        $this->session_3();

        $code = $this->v_post['tabel_e14_field1'];

        $tabel = $this->tl_e14->get_e14_by_field('tabel_e14_field1', $code)->result();
        $this->check_data($tabel);

        validate_all(
            array(
                $this->v_post['tabel_e14_field1'],
                $this->v_post['tabel_e14_field3'],
            ),
            $this->views['flash3'],
            'ubah' . $code
        );

        $data = array(
            $this->aliases['tabel_e14_field2'] => $this->v_post['tabel_e14_field2'],
            $this->aliases['tabel_e14_field3'] => $this->v_post['tabel_e14_field3'],
            'updated_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e14->update_e14($data, $code);
        $this->insert_history('tabel_e14', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e14', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Soft delete
    public function soft_delete($code = null)
    {
        $this->declarew();
        $this->session_3();

        $tabel = $this->tl_e14->get_e14_by_field('tabel_e14_field1', $code)->result();
        $this->check_data($tabel);

        $data = array(
            'deleted_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e14->update_e14($data, $code);
        redirect($_SERVER['HTTP_REFERER']);
    }
}
```

## Step 5 — Register Model in OmnitagsController

Open `application/controllers/OmnitagsController.php` and add `$tl_e14` to the
public properties list (around line 60):

```php
public $tl_e1, ..., $tl_e13, $tl_e14;  // add tl_e14
```

Then in `declarew()` or the constructor (wherever other models are auto-loaded),
ensure CI3 loads it. If the project uses CI3's autoload config:
`application/config/autoload.php` → add to `$autoload['model']`.

## Step 6 — Views

Create the views directory and files:
```
application/views/contents/tabel_e14/
    index.php     ← public listing (copy tabel_e13/index.php as template)
    admin.php     ← admin CRUD (copy tabel_e13/admin.php as template)
    laporan.php   ← print view (copy tabel_e13/laporan.php as template)
```

In each file, do a search-and-replace: `e13` → `e14`, `e13_` → `e14_`.

## Step 7 — Verify Routes Are Auto-Generated

After editing the JSON file, routes for `tabel_e14/admin`, `tabel_e14/tambah`,
etc. are **automatically generated** by `routes.php`. No routes.php edit needed
for standard CRUD methods.

If you add a custom method (like `move_slot`) that receives its ID via POST, add it
to `$commonFunctionRoutes` in `routes.php`. If it receives ID via URL, add to
`$uncommonFunctionRoutes`.

## Step 8 — Quick Sanity Check

```
□ JSON has tabel_e14, alias, field1…fieldN + aliases
□ DB table e14_example exists with deleted_at column
□ Tabel_e14.php model has get_all, get_by_field, insert, update, delete_by_field
□ Tabel_e14Controller.php has index(), admin(), tambah(), update(), soft_delete()
□ $tl_e14 declared in OmnitagsController properties
□ views/contents/tabel_e14/ directory has index.php and admin.php
□ Navigating to tabel_e14/admin shows no 404 or PHP errors
```
