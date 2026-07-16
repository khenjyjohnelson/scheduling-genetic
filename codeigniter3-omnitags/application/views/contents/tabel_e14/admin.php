<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e14) ?><?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>

<div class="row">
  <div class="col-md-10">
    <?= btn_tambah() ?>
    <?= btn_laporan('tabel_e14') ?>
    <?= btn_import() ?>
    <?= btn_export('ImportController/export_jurusan') ?>
  </div>
  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>

<div id="card-view" class="data-view">
  <div class="row">
    <?php if (empty($tbl_e14->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e14->result() as $tl_e14):
        echo card_regular(
          $counter,
          $tl_e14->$tabel_e14_field1,
          $tabel_e14_field1_alias . ': ' . $tl_e14->$tabel_e14_field1,
          '<div style="width: 100%;">' .
          card_content('100%', 'tabel_e14_field2', $tl_e14->$tabel_e14_field2) .
          '</div>',
          btn_edit($tl_e14->$tabel_e14_field1) . ' ' .
          btn_hapus('tabel_e14', $tl_e14->$tabel_e14_field1),
          'text-light bg-dark',
          'col-md-4',
          $tabel_e14,
        );
        $counter++;
      endforeach;
    } ?>
  </div>
  <div class="row">
    <?= card_pagination() ?>
  </div>
</div>

<div id="table-view" class="table-responsive data-view active">
  <table class="table table-light" id="data">
    <thead class="thead-light">
      <tr>
        <th>No</th>
        <th><?= $tabel_e14_field1_alias ?></th>
        <th><?= $tabel_e14_field2_alias ?></th>
        <th>Action</th>
      </tr>
    </thead>
    <tbody>
      <?php foreach ($tbl_e14->result() as $tl_e14): ?>
        <tr>
          <td></td>
          <td><?= $tl_e14->$tabel_e14_field1; ?></td>
          <td><?= $tl_e14->$tabel_e14_field2 ?></td>
          <td>
            <?= btn_edit($tl_e14->$tabel_e14_field1) ?>
            <?= btn_hapus('tabel_e14', $tl_e14->$tabel_e14_field1) ?>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>

<!-- modal tambah -->
<div id="tambah" class="modal fade tambah">
  <div class="modal-dialog">
    <div class="modal-content">
      <?= modal_header('Tambah ' . $tabel_e14_alias, '') ?>
      <form action="<?= site_url($tabel_e14 . '/tambah') ?>" method="post">
        <div class="modal-body">
          <?= input_add('text', 'tabel_e14_field2', 'required') ?>
        </div>
        <p class="small text-center text-danger"><?= get_flashdata('pesan_tambah') ?></p>
        <div class="modal-footer">
          <?= btn_simpan() ?>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- modal edit -->
<?php foreach ($tbl_e14->result() as $tl_e14): ?>
  <div id="ubah<?= $tl_e14->$tabel_e14_field1; ?>" class="modal fade ubah">
    <div class="modal-dialog">
      <div class="modal-content">
        <?= modal_header_id('Make changes to ' . $tabel_e14_alias, $tl_e14->$tabel_e14_field1) ?>
        <form action="<?= site_url($tabel_e14 . '/update') ?>" method="post">
          <div class="modal-body">
            <?= input_hidden('tabel_e14_field1', $tl_e14->$tabel_e14_field1, 'required') ?>
            <?= input_edit($tl_e14->$tabel_e14_field1, 'text', 'tabel_e14_field2', $tl_e14->$tabel_e14_field2, 'required') ?>
          </div>
          <p class="small text-center text-danger"><?= get_flashdata('pesan_ubah') ?></p>
          <div class="modal-footer">
            <?= btn_update() ?>
          </div>
        </form>
      </div>
    </div>
  </div>
<?php endforeach; ?>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e14->num_rows(), 28) ?>
<?= modal_import('ImportController/jurusan', 'Import Data Jurusan') ?>
