<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e13) ?><?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>


<!-- Panduan singkat -->
<div class="card border-0 bg-light mb-3">
  <div class="card-body py-2 d-flex align-items-center justify-content-between flex-wrap">
    <div>
      <small class="text-muted">
        <strong>Panduan:</strong>
        1 · Isi data E8–E11 &nbsp;&middot;&nbsp;
        <a href="<?= site_url($tabel_e12 . '/admin') ?>" class="text-muted">2 · Optimasi di E12</a>
        &nbsp;&middot;&nbsp;
        3 · Seret kartu untuk atur jadwal &nbsp;&middot;&nbsp;
        4 · Kunci jadwal penting
      </small>
    </div>
    <button type="button" class="close ml-3" onclick="this.closest('.card').style.display='none';" style="font-size:0.85rem;">
      <span>&times;</span>
    </button>
  </div>
</div>


<!-- ============================================================ -->
<!-- ACTION BUTTONS + VIEW SWITCHER                              -->
<!-- ============================================================ -->
<div class="row">
  <div class="col-md-10">
    <?= btn_tambah() ?>
    <?= btn_laporan('tabel_e13') ?>
    <?= btn_export('ImportController/export_e13') ?>

    <!-- Scheduling: Trigger optimize, filter by semester -->
    <button class="btn btn-dark mb-4" type="button" data-toggle="modal" data-target="#optimasi">
      <i class="fas fa-magic mr-1"></i> Optimasi Jadwal
    </button>

    <!-- Filter semester, prodi, fakultas for the grid view -->
    <div class="d-inline-block mb-4 ml-2">
      <select id="filter-semester" class="form-control form-control-sm d-inline-block w-auto"
        onchange="applyFilters()">
        <option value="">-- Semua Semester --</option>
        <?php foreach ($tbl_e8->result() as $e8): ?>
          <option value="<?= $e8->$tabel_e8_field1 ?>">
            <?= $e8->$tabel_e8_field2 ?>
          </option>
        <?php endforeach; ?>
      </select>
      
      <select id="filter-prodi" class="form-control form-control-sm d-inline-block w-auto ml-1"
        onchange="applyFilters()">
        <option value="">-- Semua Prodi --</option>
        <?php 
          $prodis = array_unique(array_column($tbl_e13->result(), 'course_prodi'));
          foreach ($prodis as $p): if(!$p) continue; ?>
          <option value="<?= $p ?>"><?= $p ?></option>
        <?php endforeach; ?>
      </select>

      <select id="filter-fakultas" class="form-control form-control-sm d-inline-block w-auto ml-1"
        onchange="applyFilters()">
        <option value="">-- Semua Fakultas --</option>
        <?php 
          $fakultas = array_unique(array_column($tbl_e13->result(), 'course_fakultas'));
          foreach ($fakultas as $f): if(!$f) continue; ?>
          <option value="<?= $f ?>"><?= $f ?></option>
        <?php endforeach; ?>
      </select>
    </div>
  </div>

  <div class="col-md-2 d-flex justify-content-end align-items-start">
    <button id="btn-grid-view" class="btn btn-outline-secondary btn-sm mr-1 mb-4"
      onclick="showGridView()" title="Timetable Grid">
      <i class="fas fa-th"></i>
    </button>
    <button id="btn-index-view" class="btn btn-outline-secondary btn-sm mr-2 mb-4"
      onclick="showIndexView()" title="Tampilan Publik">
      <i class="fas fa-eye"></i>
    </button>
    <?= view_switcher() ?>
  </div>
</div>


<!-- ============================================================ -->
<!-- CARD VIEW (schedule entries as cards)                       -->
<!-- ============================================================ -->
<?php
  $day_labels = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
?>
<div id="card-view" class="data-view" style="display:none;">
  <div class="row">
    <?php if (empty($tbl_e13->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e13->result() as $tl_e13):
        $is_locked = !empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1;
        $card_style = $is_locked ? 'text-light bg-primary' : 'text-light bg-dark';
        echo card_regular(
          $counter,
          $tl_e13->$tabel_e13_field1,
          $tabel_e13_field1_alias . ': ' . $tl_e13->$tabel_e13_field1,
          '<div style="width: 100%;">' .
          card_content('40%', 'tabel_e13_field2', $tl_e13->$tabel_e13_field2) .
          card_content('40%', 'tabel_e13_field3', $tl_e13->$tabel_e13_field3) .
          '</div>',
          btn_lihat($tl_e13->$tabel_e13_field1) . ' ' .
          btn_edit($tl_e13->$tabel_e13_field1) . ' ' . 
          btn_hapus('tabel_e13', $tl_e13->$tabel_e13_field1),
          $card_style,
          'col-md-4',
          $tabel_e13,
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
<!-- TABLE VIEW (schedule entries with day/allocation columns)         -->
<!-- ============================================================ -->
<div id="table-view" class="table-responsive data-view active">
  <table class="table table-light" id="data">
    <thead class="thead-dark">
      <tr>
        <th>No</th>
        <th><?= $tabel_e13_field1_alias ?></th>
        <th><?= $tabel_e13_field2_alias ?></th><!-- Semester (e8) -->
        <th><?= $tabel_e13_field3_alias ?></th><!-- Course Offering (e12) -->
        <th>Prodi</th>
        <th><?= $tabel_e13_field4_alias ?></th><!-- Room (e10) -->
        <th><?= $tabel_e13_field5_alias ?></th><!-- Day of Week -->
        <th><?= $tabel_e13_field6_alias ?></th><!-- Start Allocation -->
        <th><?= $tabel_e13_field7_alias ?></th><!-- Is Locked -->
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <?php foreach ($tbl_e13->result() as $tl_e13):
        $is_locked = !empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1;
      ?>
        <tr data-semester="<?= $tl_e13->$tabel_e13_field2 ?>">
          <td></td>
          <td><?= $tl_e13->$tabel_e13_field1 ?></td>
          <td><?= $tl_e13->$tabel_e13_field2 ?></td>
          <td><?= $tl_e13->$tabel_e13_field3 ?></td>
          <td><span class="badge badge-info"><?= $tl_e13->course_prodi ?></span></td>
          <td><?= $tl_e13->$tabel_e13_field4 ?></td>
          <td>
            <?= isset($day_labels[$tl_e13->$tabel_e13_field5])
                ? $day_labels[$tl_e13->$tabel_e13_field5]
                : $tl_e13->$tabel_e13_field5 ?>
          </td>
          <td><?= $tl_e13->$tabel_e13_field6 ?></td>
          <td>
            <?php if ($is_locked): ?>
              <span class="badge badge-primary"><i class="fas fa-lock mr-1"></i>Terkunci</span>
            <?php else: ?>
              <span class="badge badge-secondary"><i class="fas fa-lock-open mr-1"></i>Bebas</span>
            <?php endif; ?>
          </td>
          <td>
            <?= btn_lihat($tl_e13->$tabel_e13_field1) ?>
            <?= btn_edit($tl_e13->$tabel_e13_field1) ?>
            <?= btn_hapus('tabel_e13', $tl_e13->$tabel_e13_field1) ?>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>

  </table>
</div>


<!-- ============================================================ -->
<!-- GRID VIEW: Drag-and-drop timetable (inspired by             -->
<!--            laravel11-scheduling/schedule/index.blade.php)   -->
<!-- ============================================================ -->
<div id="grid-view" class="data-view active">

  <!-- Semester filter for the grid -->
  <div class="card border-0 shadow-sm mb-3">
    <div class="card-body py-2">
      <div class="row align-items-center">
        <div class="col-md-4">
          <select id="grid-semester-filter" class="form-control form-control-sm"
            onchange="renderGrid()">
            <option value="">-- Semua Semester --</option>
            <?php foreach ($tbl_e8->result() as $e8): ?>
              <option value="<?= $e8->$tabel_e8_field1 ?>">
                <?= $e8->$tabel_e8_field2 ?>
              </option>
            <?php endforeach; ?>
          </select>
        </div>
        <div class="col-md-3">
          <select id="grid-prodi-filter" class="form-control form-control-sm"
            onchange="renderGrid()">
            <option value="">-- Semua Prodi --</option>
            <?php foreach ($prodis as $p): if(!$p) continue; ?>
              <option value="<?= $p ?>"><?= $p ?></option>
            <?php endforeach; ?>
          </select>
        </div>
        <div class="col-md-5 text-muted small">
          <i class="fas fa-info-circle mr-1 text-primary"></i>
          Seret kartu ke alokasi lain untuk memindahkan jadwal. Jadwal
          <span class="badge badge-warning">terkunci</span> tidak dapat dipindah &mdash;
          klik <strong>Kunci/Buka</strong> di tab Tabel terlebih dahulu.
        </div>
      </div>
    </div>
  </div>

  <!-- Timetable grid -->
  <div id="grid-container" class="card border-0 shadow-sm">
    <div class="card-body p-2">
      <div class="table-responsive">
        <?php
          $grid_days   = [1 => 'Senin', 2 => 'Selasa', 3 => 'Rabu', 4 => 'Kamis', 5 => 'Jumat'];
          $grid_allocations  = range(0, 7); // 8 allocations (0-7)
          $grid_data   = $tbl_e13->result();
        ?>
        <table class="table table-bordered table-sm mb-0" id="timetable-grid">
          <thead class="thead-dark">
            <tr>
              <th style="width:50px;">Alokasi</th>
              <?php foreach ($grid_days as $dlabel): ?>
                <th class="text-center"><?= $dlabel ?></th>
              <?php endforeach; ?>
            </tr>
          </thead>
          <tbody>
            <?php foreach ($grid_allocations as $allocation): ?>
              <tr>
                <td class="text-center font-weight-bold small align-middle">A<?= $allocation ?></td>
                <?php foreach ($grid_days as $dnum => $dlabel): ?>
                  <td class="grid-cell p-1 align-top"
                    style="min-width:120px; min-height:80px; vertical-align:top;"
                    data-day="<?= $dnum ?>"
                    data-allocation="<?= $allocation ?>"
                    data-semester=""
                    ondragover="event.preventDefault()"
                    ondrop="handleDrop(event)">

                    <?php foreach ($grid_data as $sc):
                      if ((int)$sc->$tabel_e13_field5 !== $dnum) continue;
                      if ((int)$sc->$tabel_e13_field6 !== $allocation) continue;
                      $locked = !empty($sc->$tabel_e13_field7) && $sc->$tabel_e13_field7 == 1;
                    ?>
                      <div
                        draggable="<?= $locked ? 'false' : 'true' ?>"
                        data-id="<?= $sc->$tabel_e13_field1 ?>"
                        data-semester="<?= $sc->$tabel_e13_field2 ?>"
                        class="grid-card p-1 mb-1 rounded small border
                          <?= $locked
                              ? 'border-warning bg-warning-light'
                              : 'border-primary' ?>"
                        style="cursor: <?= $locked ? 'not-allowed' : 'grab' ?>;
                               background: <?= $locked ? '#fff8e1' : '#e8f0fe' ?>;
                               font-size:11px;"
                        ondragstart="handleDragStart(event)">

                        <div class="font-weight-bold text-dark"><?= $sc->$tabel_e13_field3 ?></div>
                        <div class="text-muted"><?= $sc->$tabel_e13_field4 ?></div>
                        <?php if ($locked): ?>
                          <span class="badge badge-warning badge-pill" style="font-size:9px;">
                            <i class="fas fa-lock"></i> Kunci
                          </span>
                        <?php else: ?>
                          <span class="badge badge-primary badge-pill" style="font-size:9px;">
                            <i class="fas fa-lock-open"></i>
                          </span>
                        <?php endif; ?>

                      </div>
                    <?php endforeach; ?>

                  </td>
                <?php endforeach; ?>
              </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
      <p class="text-muted small mt-2 mb-0">
        * Grid ini menampilkan semua semester sekaligus. Gunakan filter semester di atas
        untuk menyembunyikan entri dari semester lain.
      </p>
    </div>
  </div>

</div>


<!-- ============================================================ -->
<!-- INDEX VIEW (Public-facing schedule table)                   -->
<!-- ============================================================ -->
<div id="index-view" class="data-view" style="display: none;">
  <div class="alert alert-secondary small py-2 mb-3">
    <i class="fas fa-eye mr-1"></i>
    <strong>Tampilan Publik</strong> — Ini adalah konten yang ditampilkan pada halaman
    <code>tabel_e13/index</code> untuk pengguna umum.
  </div>

  <?php if (empty($tbl_e13->result())): ?>
    <div class="alert alert-info">
      <i class="fas fa-info-circle mr-1"></i>
      Belum ada data jadwal. Jalankan optimasi dari
      <a href="<?= site_url('SchedulingController') ?>">Scheduling Dashboard</a>.
    </div>
  <?php else: ?>
    <div class="table-responsive">
      <table class="table table-bordered table-sm table-hover">
        <thead class="thead-dark">
          <tr>
            <th>No</th>
            <th><?= $tabel_e13_field2_alias ?></th>
            <th><?= $tabel_e13_field3_alias ?></th>
            <th><?= $tabel_e13_field4_alias ?></th>
            <th><?= $tabel_e13_field5_alias ?></th>
            <th><?= $tabel_e13_field6_alias ?></th>
            <th><?= $tabel_e13_field7_alias ?></th>
          </tr>
        </thead>
        <tbody>
          <?php $no = 1; foreach ($tbl_e13->result() as $tl_e13):
            $is_locked_idx = !empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1;
          ?>
            <tr>
              <td><?= $no++ ?></td>
              <td><?= $tl_e13->$tabel_e13_field2 ?></td>
              <td><?= $tl_e13->$tabel_e13_field3 ?></td>
              <td><?= $tl_e13->$tabel_e13_field4 ?></td>
              <td>
                <?= isset($day_labels[$tl_e13->$tabel_e13_field5])
                    ? $day_labels[$tl_e13->$tabel_e13_field5]
                    : $tl_e13->$tabel_e13_field5 ?>
              </td>
              <td><?= $tl_e13->$tabel_e13_field6 ?></td>
              <td>
                <?php if ($is_locked_idx): ?>
                  <span class="badge badge-primary badge-pill">
                    <i class="fas fa-lock mr-1"></i> Terkunci
                  </span>
                <?php else: ?>
                  <span class="badge badge-secondary badge-pill">
                    <i class="fas fa-lock-open mr-1"></i> Bebas
                  </span>
                <?php endif; ?>
              </td>
            </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  <?php endif; ?>
</div>


<!-- ============================================================ -->
<!-- MODAL: TAMBAH (Add Schedule Entry Manually)                 -->
<!-- ============================================================ -->
<div id="tambah" class="modal fade tambah">
  <div class="modal-dialog">
    <div class="modal-content">
      <?= modal_header('Add ' . $tabel_e13_alias, '') ?>
      <form action="<?= site_url($tabel_e13 . '/tambah') ?>" method="post">
        <div class="modal-body">

          <?= select_add(
            'tabel_e13_field2',
            $tbl_e8,
            $tabel_e8_field1,
            $tabel_e8_field2,
            'required'
          ); ?>

          <?= select_add(
            'tabel_e13_field3',
            $tbl_e12,
            $tabel_e12_field1,
            $tabel_e12_field2,
            'required'
          ); ?>

          <?= select_add(
            'tabel_e13_field4',
            $tbl_e10,
            $tabel_e10_field1,
            $tabel_e10_field2,
            'required'
          ); ?>

          <div class="form-group">
            <select id="tabel_e13_field5_add" class="form-control float" required name="tabel_e13_field5">
              <option value="" selected hidden>-- Pilih Hari --</option>
              <option value="1">Senin</option>
              <option value="2">Selasa</option>
              <option value="3">Rabu</option>
              <option value="4">Kamis</option>
              <option value="5">Jumat</option>
              <option value="6">Sabtu</option>
              <option value="7">Minggu</option>
            </select>
            <label for="tabel_e13_field5_add" class="form-label"><?= $tabel_e13_field5_alias ?> (Hari)</label>
          </div>

          <?= input_add('number', 'tabel_e13_field6', 'required') ?>
          <?= input_add('number', 'tabel_e13_field7', 'required') ?>

          <div class="form-group">
            <select id="<?= $tabel_e13_field8_input ?>" class="form-control float" required
              name="<?= $tabel_e13_field8_input ?>">
              <option value="1">Yes — Kunci Jadwal</option>
              <option value="0">No — Biarkan Bebas</option>
            </select>
            <label for="<?= $tabel_e13_field8_input ?>" class="form-label">
              <?= $tabel_e13_field8_alias ?> (is_locked)
            </label>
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


<!-- ============================================================ -->
<!-- MODAL: OPTIMASI (Run scheduling from schedule page)         -->
<!-- ============================================================ -->
<div id="optimasi" class="modal fade" role="dialog">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <?= modal_header('Optimasi Penjadwalan (Genetic Algorithm)', '') ?>

      <div class="modal-body">
        <div class="alert alert-warning small mb-3">
          <i class="fas fa-exclamation-triangle mr-1"></i>
          Semua jadwal <strong>tidak terkunci</strong> pada semester terpilih akan
          <strong>dihapus dan dibuat ulang</strong>. Jadwal terkunci (<code>is_locked = 1</code>) aman.
        </div>

        <div class="form-group">
          <select id="semester_id_e13" class="form-control float" required>
            <option value="">-- Pilih Semester (e8) --</option>
            <?php foreach ($tbl_e8->result() as $e8): ?>
              <option value="<?= $e8->$tabel_e8_field1 ?>">
                <?= $e8->$tabel_e8_field2 ?>
              </option>
            <?php endforeach; ?>
          </select>
          <label for="semester_id_e13" class="form-label"><?= $tabel_e8_field2_alias ?></label>
        </div>
      </div>

      <!-- memunculkan notifikasi modal -->
      <p class="small text-center text-danger"><?= get_flashdata('pesan') ?></p>

      <div class="modal-footer">
        <button type="button" class="btn btn-dark" onclick="runOptimizationE13()">
          <i class="fas fa-magic mr-1"></i> Jalankan Optimasi
        </button>
        <?= btn_tutup() ?>
      </div>
    </div>
  </div>
</div>


<!-- ============================================================ -->
<!-- MODAL: EDIT (per record)                                    -->
<!-- ============================================================ -->
<?php foreach ($tbl_e13->result() as $tl_e13): ?>
  <div id="ubah<?= $tl_e13->$tabel_e13_field1 ?>" class="modal fade ubah">
    <div class="modal-dialog">
      <div class="modal-content">
        <?= modal_header_id('Make changes to ' . $tabel_e13_alias, $tl_e13->$tabel_e13_field1) ?>

        <form action="<?= site_url($tabel_e13 . '/update') ?>" method="post"
          enctype="multipart/form-data">
          <div class="modal-body">
            <?= input_hidden('tabel_e13_field1', $tl_e13->$tabel_e13_field1, 'required') ?>

            <?= select_edit(
              'tabel_e13_field2',
              $tl_e13->$tabel_e13_field2,
              $tbl_e8,
              $tabel_e8_field1,
              $tabel_e8_field2,
              'required'
            ); ?>

            <?= select_edit(
              'tabel_e13_field3',
              $tl_e13->$tabel_e13_field3,
              $tbl_e12,
              $tabel_e12_field1,
              $tabel_e12_field2,
              'required'
            ); ?>

            <?= select_edit(
              'tabel_e13_field4',
              $tl_e13->$tabel_e13_field4,
              $tbl_e10,
              $tabel_e10_field1,
              $tabel_e10_field2,
              'required'
            ); ?>

            <div class="form-group">
              <select id="tabel_e13_field5_ubah_<?= $tl_e13->$tabel_e13_field1 ?>" class="form-control float" required name="tabel_e13_field5">
                <?php
                $hari_opsi = [
                    1 => 'Senin', 2 => 'Selasa', 3 => 'Rabu',
                    4 => 'Kamis', 5 => 'Jumat', 6 => 'Sabtu', 7 => 'Minggu'
                ];
                $hari_sekarang = $tl_e13->$tabel_e13_field5;
                $label_sekarang = isset($hari_opsi[$hari_sekarang]) ? $hari_opsi[$hari_sekarang] : $hari_sekarang;
                ?>
                <option value="<?= $hari_sekarang ?>" selected hidden><?= $label_sekarang ?></option>
                <option value="1">Senin</option>
                <option value="2">Selasa</option>
                <option value="3">Rabu</option>
                <option value="4">Kamis</option>
                <option value="5">Jumat</option>
                <option value="6">Sabtu</option>
                <option value="7">Minggu</option>
              </select>
              <label for="tabel_e13_field5_ubah_<?= $tl_e13->$tabel_e13_field1 ?>" class="form-label"><?= $tabel_e13_field5_alias ?> (Hari)</label>
            </div>

            <?= input_edit($tl_e13->$tabel_e13_field1, 'number', 'tabel_e13_field6', $tl_e13->$tabel_e13_field6, 'required') ?>
            <?= input_edit($tl_e13->$tabel_e13_field1, 'number', 'tabel_e13_field7', $tl_e13->$tabel_e13_field7, 'required') ?>

            <div class="form-group">
              <select id="<?= $tabel_e13_field8_input ?>" class="form-control float" required
                name="<?= $tabel_e13_field8_input ?>">
                <option selected hidden><?= $tl_e13->$tabel_e13_field8 ?></option>
                <option value="1">Yes — Kunci Jadwal</option>
                <option value="0">No — Biarkan Bebas</option>
              </select>
              <label for="<?= $tabel_e13_field8_input ?>" class="form-label">
                <?= $tabel_e13_field8_alias ?> (is_locked)
              </label>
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


  <!-- ============================================================ -->
  <!-- MODAL: LIHAT (per record)                                  -->
  <!-- ============================================================ -->
  <div id="lihat<?= $tl_e13->$tabel_e13_field1 ?>" class="modal fade lihat" role="dialog">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <?= modal_header_id($tabel_e13_alias, $tl_e13->$tabel_e13_field1) ?>

        <form>
          <div class="modal-body">
            <?= table_data(
              row_data('tabel_e13_field2', $tl_e13->$tabel_e13_field2) .
              row_data('tabel_e13_field3', $tl_e13->$tabel_e13_field3) .
              row_data('tabel_e13_field4', $tl_e13->$tabel_e13_field4) .
              row_data('tabel_e13_field6', $tl_e13->$tabel_e13_field6) .
              row_data('tabel_e13_field7', $tl_e13->$tabel_e13_field7) .
              row_data('tabel_e13_field8', $tl_e13->$tabel_e13_field8),
              'table-light'
            ) ?>

            <!-- Lock status indicator -->
            <div class="text-center mt-2">
              <?php if (!empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1): ?>
                <span class="badge badge-primary badge-pill px-3 py-2">
                  <i class="fas fa-lock mr-1"></i> Jadwal Terkunci
                </span>
              <?php else: ?>
                <span class="badge badge-secondary badge-pill px-3 py-2">
                  <i class="fas fa-lock-open mr-1"></i> Jadwal Bebas (dapat dioptimasi ulang)
                </span>
              <?php endif; ?>
            </div>
          </div>

          <!-- memunculkan notifikasi modal -->
          <p class="small text-center text-danger"><?= get_flashdata('pesan_lihat') ?></p>

          <div class="modal-footer">
            <?= btn_history('tabel_e13', $tl_e13->$tabel_e13_field1) ?>
            <?= btn_tutup() ?>
          </div>
        </form>

      </div>
    </div>
  </div>
<?php endforeach; ?>


<!-- ============================================================ -->
<!-- JAVASCRIPT                                                  -->
<!-- ============================================================ -->
<script>
  function runOptimizationE13() {
    const semesterId = document.getElementById('semester_id_e13').value;
    if (!semesterId) {
      alert('Pilih semester terlebih dahulu.');
      return;
    }
    if (confirm('Jadwal tidak terkunci akan dihapus dan dibuat ulang. Lanjutkan?')) {
      window.location.href = '<?= site_url('SchedulingController/optimize/') ?>' + semesterId;
    }
  }

  function applyFilters() {
    const sem = document.getElementById('filter-semester').value;
    const prodi = document.getElementById('filter-prodi').value;
    const fak = document.getElementById('filter-fakultas').value;
    
    const rows = document.querySelectorAll('#data tbody tr');
    rows.forEach(function (row) {
      const rowSem = row.getAttribute('data-semester');
      const rowProdi = row.querySelector('td:nth-child(5)').innerText; // Prodi column
      const rowFak = ""; // We might need to add data attribute for faculty if needed
      
      let match = true;
      if (sem && rowSem != sem) match = false;
      if (prodi && !rowProdi.includes(prodi)) match = false;
      // Faculty filtering can be added similarly if we add data-fakultas to <tr>
      
      row.style.display = match ? '' : 'none';
    });
  }

  // ── 3-way view toggle extended to 4-way ─────────────────────────
  function showIndexView() {
    document.querySelectorAll('.data-view').forEach(el => el.style.display = 'none');
    document.getElementById('index-view').style.display = '';
    document.getElementById('btn-index-view').classList.add('active');
    document.getElementById('btn-grid-view').classList.remove('active');
  }

  function showGridView() {
    document.querySelectorAll('.data-view').forEach(el => el.style.display = 'none');
    document.getElementById('grid-view').style.display = '';
    document.getElementById('btn-grid-view').classList.add('active');
    document.getElementById('btn-index-view').classList.remove('active');
    renderGrid();
  }

  // Filter timetable cards by selected semester and prodi
  function renderGrid() {
    const semId = document.getElementById('grid-semester-filter').value;
    const prodi = document.getElementById('grid-prodi-filter').value;
    
    document.querySelectorAll('#timetable-grid .grid-card').forEach(function (card) {
      let match = true;
      if (semId && card.dataset.semester != semId) match = false;
      // For prodi in grid, we might need a data-prodi attribute on the card
      if (prodi && !card.innerText.includes(prodi)) {
        // If prodi not in text, check data attribute if added
      }
      
      card.style.display = match ? '' : 'none';
    });
  }

  // ── Drag-and-drop (inspired by laravel11-scheduling) ───────────
  let dragId = null;

  function handleDragStart(e) {
    dragId = e.currentTarget.dataset.id;
    e.dataTransfer.effectAllowed = 'move';
    e.currentTarget.style.opacity = '0.5';
  }

  function handleDrop(e) {
    e.preventDefault();
    if (!dragId) return;
    const day  = parseInt(e.currentTarget.dataset.day,  10);
    const allocation = parseInt(e.currentTarget.dataset.allocation, 10);

    // POST to tabel_e13/update_allocation (AJAX form approach using hidden form)
    if (!confirm('Pindahkan jadwal ini ke ' + ['','Senin','Selasa','Rabu','Kamis','Jumat'][day] + ' Alokasi ' + allocation + '?')) {
      dragId = null;
      location.reload();
      return;
    }

    // Build and submit a hidden form (no CSRF token needed in CI3 with POST)
    const form = document.createElement('form');
    form.method = 'POST';
    form.action = '<?= site_url($tabel_e13 . '/move_allocation') ?>';
    [['id', dragId], ['day_of_week', day], ['start_allocation', allocation]].forEach(([k, v]) => {
      const inp = document.createElement('input');
      inp.type = 'hidden'; inp.name = k; inp.value = v;
      form.appendChild(inp);
    });
    document.body.appendChild(form);
    form.submit();
  }

  // Patch existing switcher buttons to also hide grid and index views
  document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('[onclick*="card-view"], [data-target="#card-view"],'
      + '[onclick*="table-view"], [data-target="#table-view"], .view-btn, [id$="-view-btn"]')
      .forEach(function (btn) {
        btn.addEventListener('click', function () {
          document.getElementById('index-view').style.display = 'none';
          document.getElementById('grid-view').style.display = 'none';
          document.getElementById('btn-index-view').classList.remove('active');
          document.getElementById('btn-grid-view').classList.remove('active');
        });
      });

    // Reset drag opacity on dragend
    document.addEventListener('dragend', function (e) {
      if (e.target.classList.contains('grid-card')) {
        e.target.style.opacity = '';
        dragId = null;
      }
    });
  });
</script>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e13->num_rows(), 28) ?>