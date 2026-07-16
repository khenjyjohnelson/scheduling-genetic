<h2 class="pt-2"><?= $title ?><?= $phase ?></h2>
<hr>

<?php if (empty($tbl_e12->result())): ?>
  <div class="alert alert-info">
    <i class="fas fa-info-circle mr-1"></i> Belum ada data course offering tersedia.
  </div>
<?php else: ?>
  <div class="row">
    <?php foreach ($tbl_e12->result() as $tl_e12): ?>
      <div class="col-md-4 mb-3">
        <div class="card border-0 shadow-sm h-100">
          <div class="card-body">
            <h6 class="font-weight-bold"><?= $tl_e12->$tabel_e12_field2 ?></h6>
            <p class="text-muted small mb-1">
              <i class="fas fa-book mr-1"></i> <?= $tl_e12->$tabel_e12_field3 ?>
            </p>
            <p class="text-muted small mb-1">
              <i class="fas fa-user-tie mr-1"></i> <?= $tl_e12->$tabel_e12_field4 ?>
            </p>
            <p class="text-muted small mb-0">
              <i class="fas fa-users mr-1"></i> <?= $tl_e12->$tabel_e12_field6 ?> mahasiswa
            </p>
          </div>
        </div>
      </div>
    <?php endforeach; ?>
  </div>
<?php endif; ?>