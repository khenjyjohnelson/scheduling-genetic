<?php
// Helper: highlight active sidebar link
function sidebar_active($segment) {
    $CI =& get_instance();
    $uri = $CI->uri->uri_string();
    return (strpos($uri, $segment) !== false)
        ? 'sidebar-link active'
        : 'sidebar-link';
}
?>

<nav id="sidebar" class="omni-sidebar">

  <!-- Brand -->
  <div class="sidebar-brand">
    <?php foreach ($tbl_a1 as $tl_a1): ?>
      <a href="<?= nav_url('') ?>" class="d-flex align-items-center text-decoration-none">
        <img src="img/<?= $tabel_b7 ?>/<?= $tl_a1->$tabel_b7_field4 ?>"
             height="36" class="mr-2" draggable="false" alt="logo">
        <span class="sidebar-brand-text font-weight-bold text-white"
              style="font-size:0.95rem; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; max-width:140px;">
          <?= $tl_a1->$tabel_a1_field2 ?>
        </span>
      </a>
    <?php endforeach; ?>
  </div>

  <hr class="sidebar-divider my-2">

  <!-- Dashboard -->
  <div class="sidebar-section-label">Utama</div>
  <a href="<?= nav_url('dashboard') ?>"
     class="<?= sidebar_active('dashboard') ?>">
    <i class="fas fa-tachometer-alt sidebar-icon"></i>
    <span>Dashboard</span>
  </a>

  <?php switch (userdata($tabel_c2_field6)):
    case $tabel_c2_field6_value3: /* Admin */ ?>

    <hr class="sidebar-divider my-2">
    <div class="sidebar-section-label">Penjadwalan</div>



    <!-- E12 with sub-hint: the optimize entry point -->
    <a href="<?= nav_url($tabel_e12 . '/admin') ?>"
       class="<?= sidebar_active($tabel_e12 . '/admin') ?>"
       data-toggle="tooltip" title="Kelola mata kuliah & jalankan Optimasi dari sini">
      <i class="fas fa-book-open sidebar-icon"></i>
      <span><?= $tabel_e12_alias ?></span>
    </a>

    <!-- Collapsible: Setup data -->
    <a href="#setup-collapse" data-toggle="collapse" role="button"
       aria-expanded="false" aria-controls="setup-collapse"
       class="sidebar-link sidebar-collapse-toggle">
      <i class="fas fa-database sidebar-icon"></i>
      <span>Data Master</span>
      <i class="fas fa-chevron-right sidebar-chevron ml-auto"></i>
    </a>
    <div class="collapse" id="setup-collapse">
      <div class="sidebar-sub">
        <a href="<?= nav_url($tabel_e8 . '/admin') ?>"
           class="<?= sidebar_active($tabel_e8 . '/admin') ?>">
          <i class="fas fa-graduation-cap sidebar-icon"></i><?= $tabel_e8_alias ?>
        </a>
        <a href="<?= nav_url($tabel_e9 . '/admin') ?>"
           class="<?= sidebar_active($tabel_e9 . '/admin') ?>">
          <i class="fas fa-chalkboard-teacher sidebar-icon"></i><?= $tabel_e9_alias ?>
        </a>
        <a href="<?= nav_url($tabel_e10 . '/admin') ?>"
           class="<?= sidebar_active($tabel_e10 . '/admin') ?>">
          <i class="fas fa-door-open sidebar-icon"></i><?= $tabel_e10_alias ?>
        </a>
        <a href="<?= nav_url($tabel_e11 . '/admin') ?>"
           class="<?= sidebar_active($tabel_e11 . '/admin') ?>">
          <i class="fas fa-book sidebar-icon"></i><?= $tabel_e11_alias ?>
        </a>
      </div>
    </div>

    <hr class="sidebar-divider my-2">
    <div class="sidebar-section-label">Operasional</div>


    <a href="<?= nav_url($tabel_c1 . '/admin') ?>"
       class="<?= sidebar_active($tabel_c1 . '/admin') ?>">
      <i class="fas fa-id-card sidebar-icon"></i>
      <span><?= $tabel_c1_alias ?></span>
    </a>
    <a href="<?= nav_url($tabel_c2 . '/admin') ?>"
       class="<?= sidebar_active($tabel_c2 . '/admin') ?>">
      <i class="fas fa-users sidebar-icon"></i>
      <span><?= $tabel_c2_alias ?></span>
    </a>



  <?php break; endswitch; ?>

  <!-- Always: settings + account -->
  <hr class="sidebar-divider my-2">
  <div class="sidebar-section-label">Akun</div>
  <a href="<?= nav_url($tabel_a1 . '/profil') ?>"
     class="<?= sidebar_active('profil') ?>">
    <i class="fas fa-cog sidebar-icon"></i>
    <span>Pengaturan Aplikasi</span>
  </a>
  <a href="<?= nav_url($tabel_c2 . '/profil') ?>"
     class="<?= sidebar_active($tabel_c2 . '/profil') ?>">
    <i class="fas fa-user-circle sidebar-icon"></i>
    <span>Profil Saya</span>
  </a>
  <a href="<?= nav_url($tabel_c2 . '/logout') ?>" class="sidebar-link text-danger">
    <i class="fas fa-sign-out-alt sidebar-icon"></i>
    <span>Keluar</span>
  </a>

  <!-- Notification badge at bottom -->
  <hr class="sidebar-divider my-2">
  <a href="<?= nav_url($tabel_b9 . '/daftar') ?>"
     class="sidebar-link d-flex align-items-center justify-content-between">
    <span>
      <i class="fas fa-bell sidebar-icon"></i> Notifikasi
    </span>
    <?php if ($notif_count > 0): ?>
      <span class="badge badge-danger badge-pill"><?= $notif_count ?></span>
    <?php endif; ?>
  </a>

</nav>
