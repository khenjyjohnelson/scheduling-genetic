# View Patterns — Standard Structure for All Pages

## Layouts (Shell Files)

| Layout | Used for | Location |
|---|---|---|
| `layouts/template` | Public pages | `views/layouts/template.php` |
| `layouts/template_admin` | Admin CRUD pages | `views/layouts/template_admin.php` |
| `layouts/printpage` | Print/report (laporan) | `views/layouts/printpage.php` |

The layout renders the full HTML shell. The `$konten` variable tells it which
content view to include. DataTables init, Bootstrap, jQuery, FontAwesome are all
loaded via `partials/head.php` and `partials/pre-script.php`/`partials/script.php`.

## Standard Admin View Structure (admin.php)

Every `admin.php` follows this exact block order:

```
1. Header row (title + count_data + dekor)
2. <hr>
3. Action buttons row (btn_tambah, btn_laporan, custom buttons + view_switcher)
4. #card-view div (data-view active)
5. #table-view div (data-view, display:none) — id="data" for DataTables
6. Modal: #tambah
7. Modal: #optimasi (if applicable)
8. Per-record loop: Modal #ubahXXX + Modal #lihatXXX
9. <script> block
10. adjust_col_js() + load_card_pagination_js()
```

## Standard Public Index View Structure (index.php)

```
1. Header row (title + count_data + dekor)
2. <hr>
3. Filter form (optional GET filter with btn_cari + btn_redo)
4. view_switcher row
5. #card-view div (data-view active)
6. #table-view div (id="data") — thead-light for public, thead-dark for admin
7. Per-record loop: Modal #lihatXXX (read-only, no edit/history)
8. adjust_col_js() + load_card_pagination_js()
```

## Helper Function Reference

### Buttons (button_helper.php)

```php
btn_tambah()             // Green "+ Add" button → opens #tambah modal
btn_simpan()             // Green "Save Data" submit button
btn_update()             // Green "Update" submit button
btn_tutup()              // "Close" button for modals
btn_edit($id)            // "Edit" button → opens #ubah{id} modal
btn_lihat($id)           // "View" button → opens #lihat{id} modal
btn_laporan($tabel)      // "Report" button → links to tabel/laporan
btn_history($tabel, $id) // "History" link in lihat modal
btn_cari()               // Search/filter submit button
btn_redo($tabel, $path)  // Reset filter link
```

### Input Helpers (input in view context)

Input helpers auto-generate the correct `name="txt_{real_column}"` attribute:

```php
// In tambah modal:
input_add('text', 'tabel_e13_field5', 'required')
// → <input type="text" name="txt_day_of_week" id="txt_day_of_week" ...>

// In ubah modal:
input_edit($record_id, 'number', 'tabel_e13_field6', $current_value, 'required')

// Hidden field (for primary key in update forms):
input_hidden('tabel_e13_field1', $tl_e13->$tabel_e13_field1, 'required')
```

### Select Helpers

```php
// Tambah modal (no pre-selected value):
select_add(
    'tabel_e13_field2',  // alias key for the field being set
    $tbl_e8,             // the result set to populate options from
    $tabel_e8_field1,    // option value column (from aliases)
    $tabel_e8_field2,    // option label column (from aliases)
    'required'
);

// Ubah modal (pre-selects current value):
select_edit(
    'tabel_e13_field2',
    $tbl_e8,
    $tabel_e8_field1,
    $tabel_e8_field2,
    $tl_e13->$tabel_e13_field2,  // current value to pre-select
    'required'
);
```

> **Important:** `select_edit()` argument order differs from `select_add()`.
> In `select_edit`, the current value comes **after** the result set and **before** the required flag.
> Check the actual helper signature if unsure.

### Modal Helpers

```php
modal_header('Add Scheduled Class', '')
// → renders modal-header div with title and close button

modal_header_id($tabel_e13_alias, $tl_e13->$tabel_e13_field1)
// → "Scheduled Classes (ID = ABC01)"
```

### Card Helper

```php
card_regular(
    $counter,                          // card number
    $record_id,                        // used for modal targets
    'ID: ' . $record->$field1,         // card title
    '<div>' . card_content(...) . '</div>',  // card body HTML
    btn_lihat($id) . ' ' . btn_edit($id),   // card footer buttons
    'text-light bg-dark',              // CSS classes (bg-primary for locked)
    'col-md-3',                        // Bootstrap column width
    $tabel_alias_key,                  // table alias key
);
```

### Data Display Helpers (in lihat modal)

```php
// Wraps rows in a <table class="$style">
table_data(
    row_data('tabel_e13_field2', $tl_e13->$tabel_e13_field2) .
    row_data('tabel_e13_field5', $tl_e13->$tabel_e13_field5),
    'table-light'
)
```

### Layout / Pagination Helpers

```php
view_switcher()
// → Renders two buttons (card view / table view toggle)
// → Uses .view-toggle class, data-target attr, managed by script.php

card_pagination()
// → Renders pagination controls (depends on load_card_pagination_js)

adjust_col_js('col-md-3', 'col-md-4')
// → JS that adjusts card grid on window resize

load_card_pagination_js($tbl->num_rows(), 28)
// → JS that chunks card view into pages of 28
```

### Dashboard/Count Helpers

```php
count_data($tbl_e13)
// → "(N records)" shown in <h1>

tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4)
// → renders the small decorative badge image
```

## DataTables Integration

DataTables is **globally initialized** in `partials/script.php`:

```js
$('#data').DataTable({
    "createdRow": function(row, data, dataIndex) {
        $(row).find('td:first').html(dataIndex + 1); // auto-numbering
    }
});
```

To use DataTables on a table:
1. Give the table `id="data"`
2. Leave the first `<td></td>` empty — it gets auto-numbered
3. Use `thead-light` for public views, `thead-dark` for admin views

The DataTables CSS/JS is loaded via `head.php` and `pre-script.php` globally —
no per-view import needed.

## The view_switcher() Pattern

```js
// From script.php — handles card/table toggle
$('.view-toggle').on('click', function() {
    $('.view-toggle').removeClass('active');
    $(this).addClass('active');
    var target = $(this).data('target');
    $('.data-view').removeClass('active').hide();
    $('#' + target).addClass('active').show();
});
```

Custom views (like `#grid-view`, `#index-view`) added beyond card/table must:
- Also use `class="data-view"` so the switcher hides them
- Be manually toggled via `showGridView()` etc. in a `<script>` block
- Have their own toggle button with `onclick="showXxxView()"`

## thead-light vs. thead-dark Rule

| View type | thead class |
|---|---|
| `admin.php` (admin CRUD) | `thead-dark` |
| `index.php` (public view) | `thead-light` |
| `laporan.php` (print) | `thead-dark` |
