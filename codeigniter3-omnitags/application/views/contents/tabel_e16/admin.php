<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e16) ?><?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>


<!-- ============================================================ -->
<!-- ACTION BUTTONS                                                -->
<!-- ============================================================ -->
<div class="row">
  <div class="col-md-10">
    <?= btn_tambah() ?>
    <?= btn_laporan('tabel_e16') ?>
    <button class="btn btn-success mb-4" type="button" data-toggle="modal" data-target="#importP3Raw">
      <i class="fas fa-file-excel mr-1"></i> Import Form P3 (Raw)
    </button>
  </div>
  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>


<!-- ============================================================ -->
<!-- BATCH SUMMARY                                                 -->
<!-- ============================================================ -->
<?php if (!empty($batches->result())): ?>
<div class="alert alert-info small py-2 mb-3">
  <i class="fas fa-layer-group mr-1"></i>
  <strong>Import Batches:</strong>
  <?php foreach ($batches->result() as $batch): ?>
    <span class="badge badge-dark ml-1" title="<?= $batch->batch_id ?>">
      <?= $batch->batch_id ?> (<?= $batch->row_count ?> baris)
    </span>
  <?php endforeach; ?>
</div>
<?php endif; ?>


<!-- ============================================================ -->
<!-- CARD VIEW                                                     -->
<!-- ============================================================ -->
<div id="card-view" class="data-view">
  <div class="row">
    <?php if (empty($tbl_e16->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e16->result() as $tl_e16):
        echo card_regular(
          $counter,
          $tl_e16->$tabel_e16_field1,
          $tl_e16->$tabel_e16_field4 . ' - ' . $tl_e16->$tabel_e16_field5,
          '<div style="width: 100%;">' .
          card_content('100%', 'tabel_e16_field3', $tl_e16->$tabel_e16_field3) .
          card_content('50%', 'tabel_e16_field6', $tl_e16->$tabel_e16_field6) .
          card_content('50%', 'tabel_e16_field7', $tl_e16->$tabel_e16_field7) .
          card_content('100%', 'tabel_e16_field8', $tl_e16->$tabel_e16_field8) .
          '</div>',
          btn_edit($tl_e16->$tabel_e16_field1) . ' ' .
          btn_hapus('tabel_e16', $tl_e16->$tabel_e16_field1),
          'text-light bg-dark',
          'col-md-4',
          $tabel_e16,
        );
        $counter++;
      endforeach;
    } ?>
  </div>
  <div class="row">
    <?= card_pagination() ?>
  </div>
</div>


<!-- ============================================================ -->
<!-- TABLE VIEW                                                    -->
<!-- ============================================================ -->
<div id="table-view" class="table-responsive data-view active">
  <table class="table table-light table-sm" id="data">
    <thead class="thead-dark">
      <tr>
        <th>No</th>
        <th><?= $tabel_e16_field3_alias ?></th>
        <th><?= $tabel_e16_field4_alias ?></th>
        <th><?= $tabel_e16_field5_alias ?></th>
        <th><?= $tabel_e16_field6_alias ?></th>
        <th><?= $tabel_e16_field7_alias ?></th>
        <th><?= $tabel_e16_field8_alias ?></th>
        <th><?= $tabel_e16_field9_alias ?></th>
        <th><?= $tabel_e16_field10_alias ?></th>
        <th><?= $tabel_e16_field11_alias ?></th>
        <th><?= $tabel_e16_field12_alias ?></th>
        <th><?= $tabel_e16_field13_alias ?></th>
        <th>Action</th>
      </tr>
    </thead>
    <tbody>
      <?php foreach ($tbl_e16->result() as $tl_e16): ?>
        <tr>
          <td></td>
          <td><?= $tl_e16->$tabel_e16_field3 ?></td>
          <td><?= $tl_e16->$tabel_e16_field4 ?></td>
          <td><?= $tl_e16->$tabel_e16_field5 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field6 ?></td>
          <td><?= $tl_e16->$tabel_e16_field7 ?></td>
          <td><?= $tl_e16->$tabel_e16_field8 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field9 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field10 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field11 ?></td>
          <td><?= $tl_e16->$tabel_e16_field12 ?></td>
          <td><?= $tl_e16->$tabel_e16_field13 ?></td>
          <td>
            <?= btn_edit($tl_e16->$tabel_e16_field1) ?>
            <?= btn_hapus('tabel_e16', $tl_e16->$tabel_e16_field1) ?>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>


<!-- ============================================================ -->
<!-- MODAL: TAMBAH (Add Form P3 Row)                               -->
<!-- ============================================================ -->
<div id="tambah" class="modal fade tambah">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <?= modal_header('Tambah ' . $tabel_e16_alias, '') ?>
      <form action="<?= site_url($tabel_e16 . '/tambah') ?>" method="post">
        <div class="modal-body">
          <div class="row">
            <div class="col-md-4">
              <?= input_add('text', 'tabel_e16_field3', '') ?>
            </div>
            <div class="col-md-4">
              <?= input_add('text', 'tabel_e16_field4', 'required') ?>
            </div>
            <div class="col-md-4">
              <?= input_add('text', 'tabel_e16_field5', 'required') ?>
            </div>
          </div>
          <div class="row">
            <div class="col-md-2">
              <?= input_add('text', 'tabel_e16_field6', '') ?>
            </div>
            <div class="col-md-5">
              <?= input_add('text', 'tabel_e16_field7', '') ?>
            </div>
            <div class="col-md-5">
              <?= input_add('text', 'tabel_e16_field8', '') ?>
            </div>
          </div>
          <div class="row">
            <div class="col-md-4">
              <?= input_add('text', 'tabel_e16_field9', '') ?>
            </div>
            <div class="col-md-4">
              <?= input_add('text', 'tabel_e16_field10', '') ?>
            </div>
            <div class="col-md-4">
              <?= input_add('text', 'tabel_e16_field11', '') ?>
            </div>
          </div>
          <div class="row">
            <div class="col-md-6">
              <?= input_add('text', 'tabel_e16_field12', '') ?>
            </div>
            <div class="col-md-6">
              <?= input_add('text', 'tabel_e16_field13', '') ?>
            </div>
          </div>
        </div>
        <p class="small text-center text-danger"><?= get_flashdata('pesan_tambah') ?></p>
        <div class="modal-footer">
          <?= btn_simpan() ?>
        </div>
      </form>
    </div>
  </div>
</div>


<!-- ============================================================ -->
<!-- MODAL: EDIT                                                   -->
<!-- ============================================================ -->
<?php foreach ($tbl_e16->result() as $tl_e16): ?>
  <div id="ubah<?= $tl_e16->$tabel_e16_field1; ?>" class="modal fade ubah">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <?= modal_header_id('Edit ' . $tabel_e16_alias, $tl_e16->$tabel_e16_field1) ?>
        <form action="<?= site_url($tabel_e16 . '/update') ?>" method="post">
          <div class="modal-body">
            <?= input_hidden('tabel_e16_field1', $tl_e16->$tabel_e16_field1, 'required') ?>
            <div class="row">
              <div class="col-md-4">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field3', $tl_e16->$tabel_e16_field3, '') ?>
              </div>
              <div class="col-md-4">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field4', $tl_e16->$tabel_e16_field4, 'required') ?>
              </div>
              <div class="col-md-4">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field5', $tl_e16->$tabel_e16_field5, 'required') ?>
              </div>
            </div>
            <div class="row">
              <div class="col-md-2">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field6', $tl_e16->$tabel_e16_field6, '') ?>
              </div>
              <div class="col-md-5">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field7', $tl_e16->$tabel_e16_field7, '') ?>
              </div>
              <div class="col-md-5">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field8', $tl_e16->$tabel_e16_field8, '') ?>
              </div>
            </div>
            <div class="row">
              <div class="col-md-4">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field9', $tl_e16->$tabel_e16_field9, '') ?>
              </div>
              <div class="col-md-4">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field10', $tl_e16->$tabel_e16_field10, '') ?>
              </div>
              <div class="col-md-4">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field11', $tl_e16->$tabel_e16_field11, '') ?>
              </div>
            </div>
            <div class="row">
              <div class="col-md-6">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field12', $tl_e16->$tabel_e16_field12, '') ?>
              </div>
              <div class="col-md-6">
                <?= input_edit($tl_e16->$tabel_e16_field1, 'text', 'tabel_e16_field13', $tl_e16->$tabel_e16_field13, '') ?>
              </div>
            </div>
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


<!-- ============================================================ -->
<!-- MODAL: IMPORT Form P3 Raw                                     -->
<!-- ============================================================ -->
<div id="importP3Raw" class="modal fade">
  <div class="modal-dialog">
    <div class="modal-content">
      <?= modal_header('Import Form P3 (Raw)', '') ?>
      <form action="<?= site_url('ImportController/form_p3_raw') ?>" method="post" enctype="multipart/form-data">
        <div class="modal-body">
          <div class="form-group">
            <label><i class="fas fa-file-excel mr-1 text-success"></i> File Excel Form P3</label>
            <input type="file" name="excel_file" class="form-control-file" accept=".xlsx,.xls" required>
            <small class="form-text text-muted">Upload file Form P3 (.xlsx). Kolom akan dideteksi otomatis.</small>
          </div>
          <div class="form-group">
            <label>Mode Import</label>
            <select name="import_mode" class="form-control">
              <option value="append">Tambahkan ke data yang ada</option>
              <option value="replace">Ganti semua data (hapus lama)</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button type="submit" class="btn btn-success">
            <i class="fas fa-upload mr-1"></i> Import
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e16->num_rows(), 28) ?>
