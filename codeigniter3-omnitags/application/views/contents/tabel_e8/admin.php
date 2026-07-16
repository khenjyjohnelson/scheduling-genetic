<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e8) ?><?= $phase ?></h1>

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
    <?= btn_laporan('tabel_e8') ?>
    <!-- <button class="btn btn-info   b-4" type="button" data-toggle="modal" data-target="#import">+ Import</button>
    <button type="button" class="btn btn-info mb-4" id="export-btn" target="_blank">
      <i class="fas fa-print"></i> Cetak Excel</button> -->

  </div>

  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>


<div id="card-view" class="data-view">
  <div class="row">
    <?php if (empty($tbl_e8->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e8->result() as $tl_e8):
        echo card_regular(
          $counter,
          $tl_e8->$tabel_e8_field1,
          $tabel_e8_field1_alias . ': ' . $tl_e8->$tabel_e8_field1,
          '<div style="width: 100%;">' .
          card_content('25%', 'tabel_e8_field2', $tl_e8->$tabel_e8_field2) .
          card_content('25%', 'tabel_e8_field3', $tl_e8->$tabel_e8_field3) .
          '</div>',
          btn_lihat($tl_e8->$tabel_e8_field1) . ' ' .
          btn_edit($tl_e8->$tabel_e8_field1) . ' ' .
          btn_hapus('tabel_e8', $tl_e8->$tabel_e8_field1),
          'text-light bg-dark',
          'col-md-3',
          $tabel_e8,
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
        <th><?= $tabel_e8_field1_alias ?> <i class="fas fa-info-circle text-info" data-toggle="tooltip" title="Primary Key (Auto Increment)"></i></th>
        <th><?= $tabel_e8_field3_alias ?></th>
        <th><?= $tabel_e8_field4_alias ?></th>
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <?php foreach ($tbl_e8->result() as $tl_e8): ?>
        <tr>
          <td></td>
          <td><?= $tl_e8->$tabel_e8_field1; ?></td>
          <td><?= $tl_e8->$tabel_e8_field3 ?></td>
          <td><?= $tl_e8->$tabel_e8_field4 ?></td>
          <td>
            <?= btn_lihat($tl_e8->$tabel_e8_field1) ?>
            <?= btn_edit($tl_e8->$tabel_e8_field1) ?>
            <?= btn_hapus('tabel_e8', $tl_e8->$tabel_e8_field1) ?> 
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
      <?= modal_header('Tambah Periode Semester', '') ?>
      <form action="<?= site_url($tabel_e8 . '/tambah') ?>" method="post">
        <div class="modal-body">
          <div class="alert alert-info small mb-3">
            <i class="fas fa-lightbulb"></i> <b>Info:</b> Periode semester ini akan digunakan untuk proses <i>Calendar Generation</i> dan pengelompokan jadwal kuliah.
          </div>
          <?= input_add('text', 'tabel_e8_field2', 'readonly placeholder="Otomatis Terisi"') ?>
          
          <div class="form-group">
            <select id="<?= $tabel_e8_field3_input ?>_add" class="form-control float" required name="<?= $tabel_e8_field3_input ?>" onchange="updateNamaPeriodeAdd()">
              <option value="">-- Pilih Tahun --</option>
              <?php 
                $current_year = date('Y');
                for($y = $current_year - 2; $y <= $current_year + 5; $y++) {
                  echo "<option value=\"$y\">$y</option>";
                }
              ?>
            </select>
            <label for="<?= $tabel_e8_field3_input ?>_add" class="form-label"><?= $tabel_e8_field3_alias ?></label>
          </div>

          <div class="form-group">
            <select id="<?= $tabel_e8_field4_input ?>_add" class="form-control float" required
              name="<?= $tabel_e8_field4_input ?>" onchange="updateNamaPeriodeAdd()">
              <option value="">-- Pilih Term --</option>
              <option value="Ganjil">Ganjil</option>
              <option value="Genap">Genap</option>
              <option value="Antara">Antara (SP)</option>
            </select>
            <label for="<?= $tabel_e8_field4_input ?>_add" class="form-label">Pilih <?= $tabel_e8_field4_alias ?></label>
          </div>

          <?= add_min_max('date', 'tabel_e8_field5', 'required oninput="myFunction1()"', date('Y-m-d'), '') ?>

          <?= add_min_max('date', 'tabel_e8_field6', 'required', date('Y-m-d', strtotime("+1 day")), '') ?>

          <div class="form-group">
            <select id="<?= $tabel_e8_field7_input ?>" class="form-control float" required
              name="<?= $tabel_e8_field7_input ?>">
              <option value="1">Aktif</option>
              <option value="0">Tidak Aktif</option>
            </select>
            <label for="<?= $tabel_e8_field7_input ?>" class="form-label">Select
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
<?php foreach ($tbl_e8->result() as $tl_e8): ?>
  <div id="ubah<?= $tl_e8->$tabel_e8_field1; ?>" class="modal fade ubah">
    <div class="modal-dialog">
      <div class="modal-content">
        <?= modal_header_id('Make changes to ' . $tabel_e8_alias, $tl_e8->$tabel_e8_field1) ?>

        <!-- administrator tidak dapat mengubah password akun lain -->
        <form action="<?= site_url($tabel_e8 . '/update') ?>" method="post" enctype="multipart/form-data">
          <div class="modal-body">
            <div class="alert alert-info small mb-3">
              <i class="fas fa-calendar-check"></i> Periode ini menentukan rentang waktu aktif untuk perkuliahan.
            </div>
            <?= input_hidden('tabel_e8_field1', $tl_e8->$tabel_e8_field1, 'required') ?>

            <?= input_edit($tl_e8->$tabel_e8_field1, 'text', 'tabel_e8_field2', $tl_e8->$tabel_e8_field2, 'readonly placeholder="Otomatis Terisi"') ?>
            
            <div class="form-group">
              <select id="<?= $tabel_e8_field3_input ?><?= $tl_e8->$tabel_e8_field1 ?>_edit" class="form-control float" required name="<?= $tabel_e8_field3_input ?>" onchange="updateNamaPeriodeEdit(<?= $tl_e8->$tabel_e8_field1 ?>)">
                <option value="<?= $tl_e8->$tabel_e8_field3 ?>" selected hidden><?= $tl_e8->$tabel_e8_field3 ?></option>
                <?php 
                  $current_year = date('Y');
                  for($y = $current_year - 2; $y <= $current_year + 5; $y++) {
                    echo "<option value=\"$y\">$y</option>";
                  }
                ?>
              </select>
              <label for="<?= $tabel_e8_field3_input ?><?= $tl_e8->$tabel_e8_field1 ?>_edit" class="form-label"><?= $tabel_e8_field3_alias ?></label>
            </div>

            <div class="form-group">
              <select id="<?= $tabel_e8_field4_input ?><?= $tl_e8->$tabel_e8_field1 ?>_edit" class="form-control float" required
                name="<?= $tabel_e8_field4_input ?>" onchange="updateNamaPeriodeEdit(<?= $tl_e8->$tabel_e8_field1 ?>)">
                <option selected hidden value="<?= $tl_e8->$tabel_e8_field4 ?>"><?= ucfirst($tl_e8->$tabel_e8_field4) ?></option>
                <option value="ganjil">Ganjil</option>
                <option value="genap">Genap</option>
                <option value="antara">Antara (SP)</option>
              </select>
              <label for="<?= $tabel_e8_field4_input ?><?= $tl_e8->$tabel_e8_field1 ?>_edit" class="form-label">Pilih <?= $tabel_e8_field4_alias ?></label>
            </div>

            <?= edit_min_max('date', 'tabel_e8_field5', $tl_e8->$tabel_e8_field5, 'required oninput="myFunction1()"', '', '') ?>

            <?= edit_min_max('date', 'tabel_e8_field6', $tl_e8->$tabel_e8_field6, 'required', '', '') ?>

            <div class="form-group">
              <select class="form-control float" required name="<?= $tabel_e8_field7_input ?>">
                <option selected hidden><?= $tl_e8->$tabel_e8_field7 ?></option>
                <option value="1">Aktif</option>
                <option value="0">Tidak Aktif</option>
              </select>
              <label class="form-label"><?= $tabel_e8_field7_alias ?></label>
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


  <div id="lihat<?= $tl_e8->$tabel_e8_field1; ?>" class="modal fade lihat" role="dialog">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <?= modal_header_id($tabel_e8_alias, $tl_e8->$tabel_e8_field1) ?>

        <!-- administrator tidak bisa melihat password user lain -->
        <form>
          <div class="modal-body">
            <?= table_data(
              row_data('tabel_e8_field2', $tl_e8->$tabel_e8_field2) .
              row_data('tabel_e8_field3', $tl_e8->$tabel_e8_field3) .
              row_data('tabel_e8_field4', $tl_e8->$tabel_e8_field4) .
              row_data('tabel_e8_field5', $tl_e8->$tabel_e8_field5) .
              row_data('tabel_e8_field6', $tl_e8->$tabel_e8_field6) .
              row_data('tabel_e8_field7', $tl_e8->$tabel_e8_field7),
              'table-light'
            ) ?>

          </div>

          <!-- memunculkan notifikasi modal -->
          <p class="small text-center text-danger"><?= get_flashdata('pesan_lihat') ?></p>

          <div class="modal-footer">
            <?= btn_history('tabel_e8', $tl_e8->$tabel_e8_field1) ?>
            <?= btn_tutup() ?>
          </div>
        </form>

      </div>
    </div>
  </div>
<?php endforeach; ?>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e8->num_rows(), 28) ?>

<script>
function updateNamaPeriodeAdd() {
  const yearEl = document.getElementById('<?= $tabel_e8_field3_input ?>_add');
  const termEl = document.getElementById('<?= $tabel_e8_field4_input ?>_add');
  const nameInput = document.querySelector('form[action*="tambah"] input[name="tabel_e8_field2"]');
  
  if (yearEl && termEl && nameInput) {
    const termVal = termEl.options[termEl.selectedIndex].text;
    const yearVal = yearEl.value;
    if (termVal && yearVal && termEl.value) {
      nameInput.value = termVal + ' ' + yearVal + '/' + (parseInt(yearVal) + 1);
    }
  }
}

function updateNamaPeriodeEdit(id) {
  const yearEl = document.getElementById('<?= $tabel_e8_field3_input ?>' + id + '_edit');
  const termEl = document.getElementById('<?= $tabel_e8_field4_input ?>' + id + '_edit');
  const nameInput = document.querySelector('form[action*="update"] input[name="tabel_e8_field1"][value="' + id + '"]').closest('form').querySelector('input[name="tabel_e8_field2"]');
  
  if (yearEl && termEl && nameInput) {
    const termVal = termEl.options[termEl.selectedIndex].text;
    const yearVal = yearEl.value;
    if (termVal && yearVal && termEl.value) {
      nameInput.value = termVal + ' ' + yearVal + '/' + (parseInt(yearVal) + 1);
    }
  }
}
</script>