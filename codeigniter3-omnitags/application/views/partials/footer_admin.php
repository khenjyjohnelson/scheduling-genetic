<?php /* Footer admin - Premium University Style (UVERS inspired) */ ?>
<footer class="omni-admin-footer">
  <div class="container-fluid">
    <div class="row py-5 px-4">
      
      <!-- Kolom 1: Branding -->
      <div class="col-lg-4 col-md-6 mb-4 mb-lg-0">
        <div class="footer-brand-section">
          <?php foreach ($tbl_a1 as $tl_a1): ?>
            <div class="d-flex align-items-center mb-3">
              <div class="footer-logo-container bg-white p-2 rounded mr-3">
                <img src="img/<?= $tabel_b7 ?>/<?= $tl_a1->$tabel_b7_field4; ?>" height="40" alt="Logo">
              </div>
              <h5 class="text-white mb-0 font-weight-bold"><?= $tl_a1->$tabel_a1_field2 ?></h5>
            </div>
            <p class="text-muted footer-desc">Sistem Manajemen Penjadwalan Kuliah Otomatis dengan Algoritma Genetika untuk efisiensi dan akurasi akademik.</p>
          <?php endforeach; ?>
          <div class="footer-sosmed mt-3">
            <?php foreach ($sosmed->result() as $sm): ?>
              <a href="<?= $sm->$tabel_b6_field4 ?>" target="_blank" class="sosmed-icon mr-3" title="<?= $sm->$tabel_b6_field2 ?>">
                <i class="<?= $sm->$tabel_b6_field5 ?>"></i>
              </a>
            <?php endforeach; ?>
          </div>
        </div>
      </div>

      <!-- Kolom 2: Navigasi Cepat -->
      <div class="col-lg-2 col-md-6 mb-4 mb-lg-0">
        <h6 class="text-uppercase text-white font-weight-bold mb-4">Navigasi</h6>
        <ul class="list-unstyled mb-0 footer-links">
          <li class="mb-2"><a href="<?= nav_url('dashboard') ?>">Dashboard</a></li>
          <li class="mb-2"><a href="<?= nav_url($tabel_c2 . '/profil') ?>">Profil Saya</a></li>
          <li class="mb-2"><a href="<?= nav_url($tabel_e13 . '/admin') ?>">Jadwal Kuliah</a></li>
          <li class="mb-2"><a href="<?= nav_url($tabel_b9 . '/daftar') ?>">Notifikasi</a></li>
        </ul>
      </div>

      <!-- Kolom 3: Kontak -->
      <div class="col-lg-4 col-md-6 mb-lg-0">
        <h6 class="text-uppercase text-white font-weight-bold mb-4">Kontak Kami</h6>
        <?php foreach ($tbl_a1 as $tl_a1): ?>
          <ul class="list-unstyled mb-0 footer-contact">
            <li class="mb-3 text-muted">
              <i class="fas fa-map-marker-alt footer-icon"></i> <?= $tl_a1->$tabel_a1_field3 ?>
            </li>
            <li class="mb-3 text-muted">
              <i class="fas fa-envelope footer-icon"></i> <?= $tl_a1->$tabel_a1_field4 ?>
            </li>
            <li class="mb-3 text-muted">
              <i class="fas fa-phone footer-icon"></i> <?= $tl_a1->$tabel_a1_field5 ?>
            </li>
          </ul>
        <?php endforeach; ?>
      </div>

    </div>
  </div>

  <!-- Copyright -->
  <div class="footer-copyright py-3 border-top border-secondary">
    <div class="container-fluid px-4">
      <div class="row align-items-center">
        <div class="col-md-6">
          <p class="text-muted mb-0 small">
            &copy; <?= $year_code ?> <?= $tl_a1->$tabel_a1_field2 ?>. Hak cipta dilindungi.
          </p>
        </div>
        <div class="col-md-6 text-md-right">
          <span class="text-muted small">Omnitags Scheduler v2.0 - Developed for Excellence</span>
        </div>
      </div>
    </div>
  </div>
</footer>
