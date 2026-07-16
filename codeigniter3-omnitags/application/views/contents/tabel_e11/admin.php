<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e11) ?><?= $phase ?></h1>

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
    <?= btn_laporan('tabel_e11') ?>
    <?= btn_import() ?>
    <?= btn_export('ImportController/export_matkul') ?>
    <!-- 
       -->

  </div>

  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>


<div id="card-view" class="data-view">
  <div class="row">
    <?php if (empty($tbl_e11->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e11->result() as $tl_e11):
        echo card_regular(
          $counter,
          $tl_e11->$tabel_e11_field1,
          $tabel_e11_field1_alias . ': ' . $tl_e11->$tabel_e11_field1,
          '<div style="width: 100%;">' .
          card_content('40%', 'tabel_e11_field2', $tl_e11->$tabel_e11_field2) .
          card_content('40%', 'tabel_e11_field3', $tl_e11->$tabel_e11_field3) .
          card_content('40%', 'tabel_e11_field6', $tl_e11->prodi_name ?? $tl_e11->$tabel_e11_field6) .
          '</div>',
          btn_lihat($tl_e11->$tabel_e11_field1) . ' ' .
          btn_edit($tl_e11->$tabel_e11_field1) . ' ' . 
          btn_hapus('tabel_e11', $tl_e11->$tabel_e11_field1),
          'text-light bg-dark',
          'col-md-4',
          $tabel_e11,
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
        <th><?= $tabel_e11_field1_alias ?> <i class="fas fa-info-circle text-info" data-toggle="tooltip" title="Primary Key (Auto Increment)"></i></th>
        <th><?= $tabel_e11_field2_alias ?> <i class="fas fa-info-circle text-info" data-toggle="tooltip" title="Unique Key"></i></th>
        <th><?= $tabel_e11_field3_alias ?></th>
        <th><?= $tabel_e11_field6_alias ?></th>
        <th><?= $tabel_e11_field4_alias ?></th>
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <?php foreach ($tbl_e11->result() as $tl_e11): ?>
        <tr>
          <td></td>
          <td><?= $tl_e11->$tabel_e11_field1; ?></td>
          <td><?= $tl_e11->$tabel_e11_field2 ?></td>
          <td><?= $tl_e11->$tabel_e11_field3 ?></td>
          <td><?= $tl_e11->prodi_name ?? $tl_e11->$tabel_e11_field6 ?></td>
          <td><?= $tl_e11->$tabel_e11_field4 ?></td>
          <td>
            <?= btn_lihat($tl_e11->$tabel_e11_field1) ?>
            <?= btn_edit($tl_e11->$tabel_e11_field1) ?>
            <?= btn_hapus('tabel_e11', $tl_e11->$tabel_e11_field1) ?>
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
      <?= modal_header('Add ' . $tabel_e11_alias, '') ?>
      <form action="<?= site_url($tabel_e11 . '/tambah') ?>" method="post">
        <div class="modal-body">
          <?= input_add('text', 'tabel_e11_field2', 'required') ?>
          <?= input_add('text', 'tabel_e11_field3', 'required') ?>
          <?= input_add('number', 'tabel_e11_field4', 'required') ?>
          <div class="form-group">
            <select id="<?= $tabel_e11_field6_input ?>" class="form-control float" required name="<?= $tabel_e11_field6_input ?>">
              <option value="" selected hidden>Pilih <?= $tabel_e11_field6_alias ?></option>
              <?php foreach ($tbl_e15->result() as $prodi): ?>
                <option value="<?= $prodi->$tabel_e15_field1 ?>"><?= $prodi->$tabel_e15_field3 ?></option>
              <?php endforeach; ?>
            </select>
            <label for="<?= $tabel_e11_field6_input ?>" class="form-label"><?= $tabel_e11_field6_alias ?></label>
          </div>

          <div class="form-group">
            <select id="<?= $tabel_e11_field7_input ?>" class="form-control float" required name="<?= $tabel_e11_field7_input ?>">
              <option value="" selected hidden>Pilih <?= $tabel_e11_field7_alias ?></option>
              <?php foreach ($tbl_e14->result() as $jurusan): ?>
                <option value="<?= $jurusan->$tabel_e14_field1 ?>"><?= $jurusan->$tabel_e14_field2 ?></option>
              <?php endforeach; ?>
            </select>
            <label for="<?= $tabel_e11_field7_input ?>" class="form-label"><?= $tabel_e11_field7_alias ?></label>
          </div>

          <div class="form-group">
            <select id="<?= $tabel_e11_field5_input ?>" class="form-control float" required
              name="<?= $tabel_e11_field5_input ?>">
              <option value="1">Ya</option>
              <option value="0">Tidak</option>
            </select>
            <label for="<?= $tabel_e11_field5_input ?>" class="form-label">Select
              <?= $tabel_e11_field5_alias ?></label>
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
<?php foreach ($tbl_e11->result() as $tl_e11): ?>
  <div id="ubah<?= $tl_e11->$tabel_e11_field1; ?>" class="modal fade ubah">
    <div class="modal-dialog">
      <div class="modal-content">
        <?= modal_header_id('Make changes to ' . $tabel_e11_alias, $tl_e11->$tabel_e11_field1) ?>

        <!-- administrator tidak dapat mengubah password akun lain -->
        <form action="<?= site_url($tabel_e11 . '/update') ?>" method="post" enctype="multipart/form-data">
          <div class="modal-body">
            <?= input_hidden('tabel_e11_field1', $tl_e11->$tabel_e11_field1, 'required') ?>

            <?= input_edit($tl_e11->$tabel_e11_field1, 'text', 'tabel_e11_field2', $tl_e11->$tabel_e11_field2, 'required') ?>
            <?= input_edit($tl_e11->$tabel_e11_field1, 'text', 'tabel_e11_field3', $tl_e11->$tabel_e11_field3, 'required') ?>
            <?= edit_min_max('number', 'tabel_e11_field4', $tl_e11->$tabel_e11_field4, 'required', '1', '10') ?>
            <div class="form-group">
              <select class="form-control float" required name="<?= $tabel_e11_field6_input ?>">
                <option value="<?= $tl_e11->$tabel_e11_field6 ?>" selected hidden><?= $tl_e11->$tabel_e11_field6 ?></option>
                <?php foreach ($tbl_e15->result() as $prodi): ?>
                  <option value="<?= $prodi->$tabel_e15_field1 ?>"><?= $prodi->$tabel_e15_field3 ?></option>
                <?php endforeach; ?>
              </select>
              <label class="form-label"><?= $tabel_e11_field6_alias ?></label>
            </div>

            <div class="form-group">
              <select class="form-control float" required name="<?= $tabel_e11_field7_input ?>">
                <option value="<?= $tl_e11->$tabel_e11_field7 ?>" selected hidden><?= $tl_e11->$tabel_e11_field7 ?></option>
                <?php foreach ($tbl_e14->result() as $jurusan): ?>
                  <option value="<?= $jurusan->$tabel_e14_field1 ?>"><?= $jurusan->$tabel_e14_field2 ?></option>
                <?php endforeach; ?>
              </select>
              <label class="form-label"><?= $tabel_e11_field7_alias ?></label>
            </div>

            <div class="form-group">
              <select class="form-control float" required name="<?= $tabel_e11_field5_input ?>">
                <option selected hidden><?= $tl_e11->$tabel_e11_field5 ?></option>
                <option value="1">Ya</option>
                <option value="0">Tidak</option>
              </select>
              <label class="form-label"><?= $tabel_e11_field5_alias ?></label>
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


  <div id="lihat<?= $tl_e11->$tabel_e11_field1; ?>" class="modal fade lihat" role="dialog">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <?= modal_header_id($tabel_e11_alias, $tl_e11->$tabel_e11_field1) ?>

        <!-- administrator tidak bisa melihat password user lain -->
        <form>
          <div class="modal-body">
            <?= table_data(
              row_data('tabel_e11_field2', $tl_e11->$tabel_e11_field2) .
              row_data('tabel_e11_field3', $tl_e11->$tabel_e11_field3) .
              row_data('tabel_e11_field4', $tl_e11->$tabel_e11_field4) .
              row_data('tabel_e11_field5', $tl_e11->$tabel_e11_field5) .
              row_data('tabel_e11_field6', $tl_e11->prodi_name ?? $tl_e11->$tabel_e11_field6) .
              row_data('tabel_e11_field7', $tl_e11->jurusan_name ?? $tl_e11->$tabel_e11_field7),
              'table-light'
            ) ?>

          </div>

          <!-- memunculkan notifikasi modal -->
          <p class="small text-center text-danger"><?= get_flashdata('pesan_lihat') ?></p>

          <div class="modal-footer">
            <?= btn_history('tabel_e11', $tl_e11->$tabel_e11_field1) ?>
            <?= btn_tutup() ?>
          </div>
        </form>

      </div>
    </div>
  </div>
<?php endforeach; ?>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e11->num_rows(), 28) ?><?= modal_import('ImportController/matkul', 'Import Data Mata Kuliah') ?>
