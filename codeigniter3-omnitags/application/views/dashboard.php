<?php /* Dashboard - Alur Penjadwalan */ ?>
<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1>Alur Penjadwalan<?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>

<?php switch (userdata($tabel_c2_field6)) {
  case $tabel_c2_field6_value3: ?>

    <br>

    <!-- ================================================ -->
    <!-- PANDUAN PENGGUNAAN (ADMIN)                        -->
    <!-- ================================================ -->

    <!-- <h5 class="panduan-main-title mb-4">
      <i class="fas fa-map-signs mr-2"></i> Panduan Penggunaan
    </h5> -->

    <!-- ===== LANGKAH ALTERNATIF ===== -->
    <div class="panduan-step-panel panduan-step-2 mb-3">
      <div class="panduan-step-tag tag-2" style="background: #475569;">
        <i class="fas fa-file-excel mr-1"></i> Langkah Alternatif
      </div>
      <div class="panduan-fullstep-body">
        <div class="fullstep-icon"><i class="fas fa-file-import"></i></div>
        <div class="fullstep-content">
          <div class="fullstep-title">Import Data Excel</div>
          <div class="fullstep-desc">
            Gunakan opsi ini untuk mengimport data secara langsung tanpa harus membuat penawaran kelas satu per satu (Via Tombol Import di Halaman Penawaran).
          </div>
        </div>
        <div class="fullstep-action">
          <div class="substep-count mb-2"><?= $tbl_e12 ?> penawaran</div>
          <a href="<?= nav_url($tabel_e12 . '/admin') ?>" class="btn fullstep-btn">
            Buka Halaman Penawaran <i class="fas fa-arrow-right ml-1"></i>
          </a>
        </div>
      </div>
    </div><!-- /.panduan-step-panel langkah alternatif -->

    <!-- ===== LANGKAH 1 : kotak besar membungkus 4 sub-kartu ===== -->
    <div class="panduan-step-panel panduan-step-1 mb-3">

      <div class="panduan-step-tag tag-1">
        <i class="fas fa-database mr-1"></i> Langkah 1
        <span class="panduan-step-hint ml-2">— Isi data master sebelum memulai</span>
      </div>

      <!-- 4 sub-kartu dengan panah di antaranya -->
      <div class="panduan-substeps">

        <!-- 1a -->
        <div class="panduan-substep-card substep-1">
          <div class="substep-num">1a</div>
          <div class="substep-icon"><i class="fas fa-graduation-cap"></i></div>
          <div class="substep-title"><?= $tabel_e8_alias ?></div>
          <div class="substep-desc">Semester yang akan dijadwalkan.</div>
          <div class="substep-count"><?= $tbl_e8 ?> data</div>
          <a href="<?= nav_url($tabel_e8 . '/admin') ?>" class="btn substep-btn">
            Buka
          </a>
        </div>

        <!-- Panah 1a → 1b -->
        <div class="panduan-arrow"><i class="fas fa-arrow-right"></i></div>

        <!-- 1b -->
        <div class="panduan-substep-card substep-1">
          <div class="substep-num">1b</div>
          <div class="substep-icon"><i class="fas fa-chalkboard-teacher"></i></div>
          <div class="substep-title"><?= $tabel_e9_alias ?></div>
          <div class="substep-desc">Dosen &amp; batas alokasi per hari.</div>
          <div class="substep-count"><?= $tbl_e9 ?> data</div>
          <a href="<?= nav_url($tabel_e9 . '/admin') ?>" class="btn substep-btn">
            Buka
          </a>
        </div>

        <!-- Panah 1b → 1c -->
        <div class="panduan-arrow"><i class="fas fa-arrow-right"></i></div>

        <!-- 1c -->
        <div class="panduan-substep-card substep-1">
          <div class="substep-num">1c</div>
          <div class="substep-icon"><i class="fas fa-door-open"></i></div>
          <div class="substep-title"><?= $tabel_e10_alias ?></div>
          <div class="substep-desc">Ruang kelas &amp; lab + kapasitas.</div>
          <div class="substep-count"><?= $tbl_e10 ?> data</div>
          <a href="<?= nav_url($tabel_e10 . '/admin') ?>" class="btn substep-btn">
            Buka
          </a>
        </div>

        <!-- Panah 1c → 1d -->
        <div class="panduan-arrow"><i class="fas fa-arrow-right"></i></div>

        <!-- 1d -->
        <div class="panduan-substep-card substep-1">
          <div class="substep-num">1d</div>
          <div class="substep-icon"><i class="fas fa-book"></i></div>
          <div class="substep-title"><?= $tabel_e11_alias ?></div>
          <div class="substep-desc">Mata kuliah, SKS, &amp; lab.</div>
          <div class="substep-count"><?= $tbl_e11 ?> data</div>
          <a href="<?= nav_url($tabel_e11 . '/admin') ?>" class="btn substep-btn">
            Buka
          </a>
        </div>

      </div><!-- /.panduan-substeps -->
    </div><!-- /.panduan-step-panel langkah 1 -->

    <!-- Penghubung vertikal antar langkah -->
    <!-- <div class="panduan-step-connector mb-3">
      <i class="fas fa-chevron-down"></i>
    </div> -->

    <!-- ===== LANGKAH 2 : kotak penuh lebar ===== -->
    <div class="panduan-step-panel panduan-step-2 mb-3">

      <div class="panduan-step-tag tag-2">
        <i class="fas fa-cogs mr-1"></i> Langkah 2
      </div>

      <div class="panduan-fullstep-body">
        <div class="fullstep-icon"><i class="fas fa-book-open"></i></div>
        <div class="fullstep-content">
          <div class="fullstep-title"><?= $tabel_e12_alias ?></div>
          <div class="fullstep-desc">
            Buat penawaran kelas, lalu jalankan <strong>Optimasi</strong> —
            sistem akan menjadwalkan secara otomatis ke ruang dan alokasi yang tersedia.
          </div>
        </div>
        <div class="fullstep-action">
          <div class="substep-count mb-2"><?= $tbl_e12 ?> penawaran</div>
          <a href="<?= nav_url($tabel_e12 . '/admin') ?>" class="btn fullstep-btn">
            Buka &amp; Optimasi <i class="fas fa-arrow-right ml-1"></i>
          </a>
        </div>
      </div>

    </div><!-- /.panduan-step-panel langkah 2 -->

    

    <!-- ===== LANGKAH 3 : kotak penuh lebar ===== -->
    <div class="panduan-step-panel panduan-step-3 mb-4">
      <div class="panduan-step-tag tag-3">
        <i class="fas fa-calendar-check mr-1"></i> Langkah 3
      </div>
      <div class="panduan-fullstep-body">
        <div class="fullstep-icon"><i class="fas fa-calendar-alt"></i></div>
        <div class="fullstep-content">
          <div class="fullstep-title"><?= $tabel_e13_alias ?></div>
          <div class="fullstep-desc">
            Tinjau hasil di grid timetable. Seret kartu untuk mengatur alokasi,
            kunci jadwal agar tidak tertimpa saat optimasi ulang.
          </div>
        </div>
        <div class="fullstep-action">
          <div class="substep-count mb-2"><?= $tbl_e13 ?> jadwal</div>
          <!-- Link to tabel_e12 (Langkah 2) as requested -->
          <a href="<?= nav_url($tabel_e12 . '/admin') ?>" class="btn fullstep-btn">
            Lihat Jadwal <i class="fas fa-arrow-right ml-1"></i>
          </a>
        </div>
      </div>
    </div><!-- /.panduan-step-panel langkah 3 -->

    <!-- Penghubung vertikal -->
    <!-- <div class="panduan-step-connector mb-3">
      <i class="fas fa-chevron-down"></i>
    </div> -->


    <?php break;

  default: ?>
    <?php break;
} ?>





<?= adjust_col_js('col-md-3', 'col-md-4') ?>