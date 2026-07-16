<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e10) ?><?= $phase ?></h1>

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
    <?= btn_laporan('tabel_e10') ?>
    <?= btn_import() ?>
    <?= btn_export('ImportController/export_ruangan') ?>
    <!-- 
       -->

  </div>

  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>


<div id="card-view" class="data-view">
  <div class="row">
    <?php if (empty($tbl_e10->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e10->result() as $tl_e10):
        echo card_regular(
          $counter,
          $tl_e10->$tabel_e10_field1,
          $tabel_e10_field1_alias . ': ' . $tl_e10->$tabel_e10_field1,
          '<div style="width: 100%;">' .
          card_content('40%', 'tabel_e10_field2', $tl_e10->$tabel_e10_field2) .
          card_content('40%', 'tabel_e10_field3', $tl_e10->$tabel_e10_field3) .
          '</div>',
          btn_lihat($tl_e10->$tabel_e10_field1) . ' ' .
          btn_edit($tl_e10->$tabel_e10_field1) . ' ' . 
          btn_hapus('tabel_e10', $tl_e10->$tabel_e10_field1),
          'text-light bg-dark',
          'col-md-4',
          $tabel_e10,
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
        <th><?= $tabel_e10_field1_alias ?> <i class="fas fa-info-circle text-info" data-toggle="tooltip" title="Primary Key (Auto Increment)"></i></th>
        <th><?= $tabel_e10_field2_alias ?> <i class="fas fa-info-circle text-info" data-toggle="tooltip" title="Unique Key"></i></th>
        <th><?= $tabel_e10_field3_alias ?></th>
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <?php foreach ($tbl_e10->result() as $tl_e10): ?>
        <tr>
          <td></td>
          <td><?= $tl_e10->$tabel_e10_field1; ?></td>
          <td><?= $tl_e10->$tabel_e10_field2 ?></td>
          <td><?= $tl_e10->$tabel_e10_field3 ?></td>
          <td>
            <?= btn_lihat($tl_e10->$tabel_e10_field1) ?>
            <?= btn_edit($tl_e10->$tabel_e10_field1) ?>
            <?= btn_hapus('tabel_e10', $tl_e10->$tabel_e10_field1) ?>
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
      <?= modal_header('Add ' . $tabel_e10_alias, '') ?>
      <form action="<?= site_url($tabel_e10 . '/tambah') ?>" method="post">
        <div class="modal-body">

          <?= input_add('text', 'tabel_e10_field2', 'required') ?>
          <?= input_add('text', 'tabel_e10_field3', 'required') ?>
          <?= input_add('number', 'tabel_e10_field5', 'required') ?>
          <div class="form-group">
            <select id="<?= $tabel_e10_field6_input ?>" class="form-control float" required
              name="<?= $tabel_e10_field6_input ?>">
              <option value="classroom">Kelas</option>
              <option value="lab">Lab Komputer</option>
            </select>
            <label for="<?= $tabel_e10_field6_input ?>" class="form-label">Select
              <?= $tabel_e8_field7_alias ?></label>
          </div>


        </div>
        <!-- memunculkan notifikasi modal -->
        <p class="small text-center text-danger"><?= get_flashdata('pesan_tambah') ?></p>
        <div class="modal-footer">
          <?= btn_simpan() ?>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- modal edit -->
<?php foreach ($tbl_e10->result() as $tl_e10): ?>
  <div id="ubah<?= $tl_e10->$tabel_e10_field1; ?>" class="modal fade ubah">
    <div class="modal-dialog">
      <div class="modal-content">
        <?= modal_header_id('Make changes to ' . $tabel_e10_alias, $tl_e10->$tabel_e10_field1) ?>

        <!-- administrator tidak dapat mengubah password akun lain -->
        <form action="<?= site_url($tabel_e10 . '/update') ?>" method="post" enctype="multipart/form-data">
          <div class="modal-body">
            <?= input_hidden('tabel_e10_field1', $tl_e10->$tabel_e10_field1, 'required') ?>
            <?= input_edit($tl_e10->$tabel_e10_field1, 'text', 'tabel_e10_field2', $tl_e10->$tabel_e10_field2, 'required') ?>
            <?= input_edit($tl_e10->$tabel_e10_field1, 'text', 'tabel_e10_field3', $tl_e10->$tabel_e10_field3, 'required') ?>
            <?= edit_min_max('number', 'tabel_e10_field5', $tl_e10->$tabel_e10_field5, 'required', '2', '200') ?>
            <div class="form-group">
              <select class="form-control float" required name="<?= $tabel_e10_field6_input ?>">
                <option selected hidden><?= $tl_e10->$tabel_e10_field6 ?></option>
                <option value="classroom">Classroom</option>
                <option value="lab">Lab</option>
              </select>
              <label class="form-label"><?= $tabel_e10_field6_alias ?></label>
            </div>

          </div>

          <!-- memunculkan notifikasi modal -->
          <p class="small text-center text-danger"><?= get_flashdata('pesan_ubah') ?></p>

          <div class="modal-footer">
            <?= btn_update() ?>
          </div>
        </form>
      </div>
    </div>
  </div>


  <div id="lihat<?= $tl_e10->$tabel_e10_field1; ?>" class="modal fade lihat" role="dialog">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <?= modal_header_id($tabel_e10_alias, $tl_e10->$tabel_e10_field1) ?>

        <!-- administrator tidak bisa melihat password user lain -->
        <form>
          <div class="modal-body">
            <?= table_data(
              row_data('tabel_e10_field2', $tl_e10->$tabel_e10_field2) .
              row_data('tabel_e10_field3', $tl_e10->$tabel_e10_field3) .
              row_data('tabel_e10_field5', $tl_e10->$tabel_e10_field5) .
              row_data('tabel_e10_field6', $tl_e10->$tabel_e10_field6),
              'table-light'
            ) ?>

          </div>

          <!-- memunculkan notifikasi modal -->
          <p class="small text-center text-danger"><?= get_flashdata('pesan_lihat') ?></p>

          <div class="modal-footer">
            <?= btn_history('tabel_e10', $tl_e10->$tabel_e10_field1) ?>
            <?= btn_tutup() ?>
          </div>
        </form>

      </div>
    </div>
  </div>
<?php endforeach; ?>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e10->num_rows(), 28) ?><?= modal_import('ImportController/ruangan', 'Import Data Ruangan') ?>
