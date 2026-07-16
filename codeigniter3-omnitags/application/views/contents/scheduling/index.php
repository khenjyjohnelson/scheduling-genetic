<div class="row align-items-center mb-4">
  <div class="col-md-9">
    <h1>Dashboard Penjadwalan <span class="badge badge-primary">Sistem Otomatis (e8+)</span></h1>
    <p class="text-muted">Kelola semester, dosen, ruangan, dan hasil penjadwalan secara efisien menggunakan key sytem baru.</p>
  </div>
  <div class="col-md-3 text-right">
    <i class="fas fa-calendar-alt fa-3x text-primary"></i>
  </div>
</div>

<hr>

<div class="row mb-4">
  <!-- Semester Statistics (e8) -->
  <div class="col-md-4">
    <div class="card bg-info text-white shadow">
      <div class="card-body mt-2">
        <h5 class="card-title">Semester (e8)</h5>
        <div class="d-flex justify-content-between align-items-center">
          <h2 class="mb-0"><?= count($semesters) ?></h2>
          <i class="fas fa-graduation-cap fa-2x"></i>
        </div>
      </div>
    </div>
  </div>
  
  <!-- Lecturer Statistics (e9) -->
  <div class="col-md-4">
    <div class="card bg-success text-white shadow">
      <div class="card-body mt-2">
        <h5 class="card-title">Dosen (e9)</h5>
        <div class="d-flex justify-content-between align-items-center">
          <h2 class="mb-0"><?= count($lecturers) ?></h2>
          <i class="fas fa-user-tie fa-2x"></i>
        </div>
      </div>
    </div>
  </div>

  <!-- Room Statistics (e10) -->
  <div class="col-md-4">
    <div class="card bg-warning text-white shadow">
      <div class="card-body mt-2">
        <h5 class="card-title">Ruangan (e10)</h5>
        <div class="d-flex justify-content-between align-items-center">
          <h2 class="mb-0"><?= count($rooms) ?></h2>
          <i class="fas fa-door-open fa-2x"></i>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="card shadow mb-4">
  <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between bg-dark">
    <h6 class="m-0 font-weight-bold text-white">Kontrol Optimasi Penjadwalan</h6>
  </div>
  <div class="card-body text-center py-5">
    <?php if (empty($semesters)): ?>
      <div class="alert alert-warning">
        Belum ada data semester aktif di sistem e8. Silakan tambah data semester terlebih dahulu.
      </div>
    <?php else: ?>
      <form action="" id="opt-form">
        <div class="row justify-content-center align-items-center">
          <div class="col-md-5">
            <select name="semester_id" id="semester_id" class="form-control form-control-lg" required>
              <option value="">-- Pilih Semester (e8) --</option>
              <?php foreach ($semesters as $s): ?>
                <option value="<?= $s->id ?>"><?= $s->name ?> (<?= $s->year ?>)</option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="col-md-4">
            <button type="button" onclick="runOptimization()" class="btn btn-primary btn-lg btn-block shadow-sm">
              <i class="fas fa-magic"></i> Jalankan Optimasi
            </button>
          </div>
        </div>
      </form>
    <?php endif; ?>
  </div>
</div>

<script>
function runOptimization() {
  const semesterId = document.getElementById('semester_id').value;
  if (!semesterId) {
    alert('Pilih semester terlebih dahulu.');
    return;
  }
  
  if (confirm('Jalankan optimasi penjadwalan otomatis menggunakan database e8+? Jadwal yang tidak dikunci akan dihapus dan dibuat ulang.')) {
     window.location.href = '<?= site_url('SchedulingController/optimize/') ?>' + semesterId;
  }
}
</script>
