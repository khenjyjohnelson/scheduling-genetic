<!-- ============================================================ -->
<!-- OMNITAGS STANDARD HEADER                                    -->
<!-- ============================================================ -->
<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>


<!-- ============================================================ -->
<!-- STAT SUMMARY CARDS (e8, e9, e10, e11)                       -->
<!-- ============================================================ -->
<div class="row mb-4">

  <!-- Semester (e8) -->
  <div class="col-md-3 mb-3">
    <a href="<?= site_url($tabel_e8.'/admin') ?>" class="text-decoration-none">
      <div class="card border-0 shadow-sm h-100">
        <div class="card-body d-flex justify-content-between align-items-center py-3">
          <div>
            <p class="text-xs font-weight-bold text-info text-uppercase mb-1 small">Semester</p>
            <h4 class="mb-0 font-weight-bold"><?= count($semesters) ?></h4>
            <small class="text-muted">Tabel E8</small>
          </div>
          <i class="fas fa-graduation-cap fa-2x text-info"></i>
        </div>
      </div>
    </a>
  </div>

  <!-- Dosen (e9) -->
  <div class="col-md-3 mb-3">
    <a href="<?= site_url($tabel_e9.'/admin') ?>" class="text-decoration-none">
      <div class="card border-0 shadow-sm h-100">
        <div class="card-body d-flex justify-content-between align-items-center py-3">
          <div>
            <p class="text-xs font-weight-bold text-success text-uppercase mb-1 small">Dosen</p>
            <h4 class="mb-0 font-weight-bold"><?= count($lecturers) ?></h4>
            <small class="text-muted">Tabel E9</small>
          </div>
          <i class="fas fa-user-tie fa-2x text-success"></i>
        </div>
      </div>
    </a>
  </div>

  <!-- Ruangan (e10) -->
  <div class="col-md-3 mb-3">
    <a href="<?= site_url($tabel_e10.'/admin') ?>" class="text-decoration-none">
      <div class="card border-0 shadow-sm h-100">
        <div class="card-body d-flex justify-content-between align-items-center py-3">
          <div>
            <p class="text-xs font-weight-bold text-warning text-uppercase mb-1 small">Ruangan</p>
            <h4 class="mb-0 font-weight-bold"><?= count($rooms) ?></h4>
            <small class="text-muted">Tabel E10</small>
          </div>
          <i class="fas fa-door-open fa-2x text-warning"></i>
        </div>
      </div>
    </a>
  </div>

  <!-- Mata Kuliah (e11) -->
  <div class="col-md-3 mb-3">
    <a href="<?= site_url($tabel_e11.'/admin') ?>" class="text-decoration-none">
      <div class="card border-0 shadow-sm h-100">
        <div class="card-body d-flex justify-content-between align-items-center py-3">
          <div>
            <p class="text-xs font-weight-bold text-danger text-uppercase mb-1 small">Mata Kuliah</p>
            <h4 class="mb-0 font-weight-bold"><?= count($courses) ?></h4>
            <small class="text-muted">Tabel E11</small>
          </div>
          <i class="fas fa-book fa-2x text-danger"></i>
        </div>
      </div>
    </a>
  </div>

</div>


<!-- ============================================================ -->
<!-- OPTIMIZATION CONTROL PANEL                                  -->
<!-- ============================================================ -->
<div class="card border-0 shadow-sm mb-4">
  <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center py-3">
    <h6 class="m-0 font-weight-bold">
      <i class="fas fa-magic mr-2"></i>Kontrol Optimasi Penjadwalan
      <span class="badge badge-secondary ml-1">Genetic Algorithm</span>
    </h6>
  </div>
  <div class="card-body py-4">
    <?php if (empty($semesters)): ?>
      <div class="alert alert-warning mb-0">
        <i class="fas fa-exclamation-triangle mr-1"></i>
        Belum ada data semester aktif. Tambah data di
        <a href="<?= site_url($tabel_e8.'/admin') ?>"><strong>Tabel E8</strong></a> terlebih dahulu.
      </div>
    <?php else: ?>
      <div class="row justify-content-center align-items-end">
        <div class="col-md-5">
          <label class="small font-weight-bold text-muted text-uppercase">Pilih Semester (e8)</label>
          <select id="semester_id" class="form-control form-control-lg" required>
            <option value="">-- Pilih Semester --</option>
            <?php foreach ($semesters as $s): ?>
              <option value="<?= $s->id ?>">
                <?= htmlspecialchars($s->name ?? '-') ?> (<?= htmlspecialchars($s->year ?? '-') ?>)
              </option>
            <?php endforeach; ?>
          </select>
        </div>
        <div class="col-md-4">
          <button type="button" onclick="runOptimization()" class="btn btn-dark btn-lg btn-block">
            <i class="fas fa-magic mr-1"></i> Jalankan Optimasi
          </button>
        </div>
        <div class="col-md-3 text-muted small pt-3">
          <i class="fas fa-info-circle mr-1"></i>
          Jadwal <strong>tidak terkunci</strong> pada semester ini akan dihapus dan dibuat ulang.
        </div>
      </div>
    <?php endif; ?>
  </div>
</div>


<!-- ============================================================ -->
<!-- MANAGEMENT SHORTCUTS (E12 & E13 Admin Pages)                -->
<!-- ============================================================ -->
<div class="row mb-4">

  <!-- Course Offerings (e12) -->
  <div class="col-md-6 mb-3">
    <div class="card border-0 shadow-sm h-100">
      <div class="card-header bg-primary text-white py-3">
        <h6 class="m-0 font-weight-bold">
          <i class="fas fa-list-alt mr-2"></i>Course Offerings
          <span class="badge badge-light text-primary ml-1">E12</span>
        </h6>
      </div>
      <div class="card-body">
        <p class="text-muted small mb-3">
          Kelola penawaran mata kuliah per semester. Setiap offering menghubungkan
          semester (e8), mata kuliah (e11), dan dosen (e9).
        </p>
        <ul class="list-unstyled small text-muted mb-3">
          <li><i class="fas fa-check text-primary mr-1"></i> Tambah / edit offering</li>
          <li><i class="fas fa-check text-primary mr-1"></i> Assign dosen per mata kuliah</li>
          <li><i class="fas fa-check text-primary mr-1"></i> Set jumlah mahasiswa terdaftar</li>
          <li><i class="fas fa-magic text-primary mr-1"></i> Trigger optimasi dari halaman ini</li>
        </ul>
      </div>
      <div class="card-footer bg-transparent border-top-0">
        <a href="<?= site_url($tabel_e12.'/admin') ?>" class="btn btn-primary btn-block">
          <i class="fas fa-arrow-right mr-1"></i> Kelola E12 (Course Offerings)
        </a>
      </div>
    </div>
  </div>

  <!-- Schedules (e13) -->
  <div class="col-md-6 mb-3">
    <div class="card border-0 shadow-sm h-100">
      <div class="card-header bg-dark text-white py-3">
        <h6 class="m-0 font-weight-bold">
          <i class="fas fa-calendar-check mr-2"></i>Hasil Jadwal
          <span class="badge badge-secondary ml-1">E13</span>
        </h6>
      </div>
      <div class="card-body">
        <p class="text-muted small mb-3">
          Hasil penjadwalan otomatis. Setiap entri mencatat hari, alokasi waktu, ruangan,
          dan apakah jadwal tersebut dikunci dari perubahan optimasi.
        </p>
        <ul class="list-unstyled small text-muted mb-3">
          <li><i class="fas fa-check text-dark mr-1"></i> Lihat & edit jadwal hasil optimasi</li>
          <li><i class="fas fa-lock text-dark mr-1"></i> Kunci / buka jadwal (is_locked)</li>
          <li><i class="fas fa-filter text-dark mr-1"></i> Filter jadwal per semester</li>
          <li><i class="fas fa-magic text-dark mr-1"></i> Trigger ulang optimasi dari halaman ini</li>
        </ul>
      </div>
      <div class="card-footer bg-transparent border-top-0">
        <a href="<?= site_url($tabel_e13.'/admin') ?>" class="btn btn-dark btn-block">
          <i class="fas fa-arrow-right mr-1"></i> Kelola E13 (Hasil Jadwal)
        </a>
      </div>
    </div>
  </div>

</div>


<!-- ============================================================ -->
<!-- SEMESTER LIST WITH PER-SEMESTER OPTIMIZE SHORTCUT           -->
<!-- ============================================================ -->
<?php if (!empty($semesters)): ?>
  <div class="card border-0 shadow-sm">
    <div class="card-header bg-light py-3">
      <h6 class="m-0 font-weight-bold text-dark">
        <i class="fas fa-list mr-2"></i>Daftar Semester — Aksi Cepat
      </h6>
    </div>
    <div class="table-responsive">
      <table class="table table-light mb-0">
        <thead class="thead-dark">
          <tr>
            <th>No</th>
            <th>Semester</th>
            <th>Tahun</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <?php $no = 1; foreach ($semesters as $s): ?>
            <tr>
              <td><?= $no++ ?></td>
              <td><?= htmlspecialchars($s->name ?? '-') ?></td>
              <td><?= htmlspecialchars($s->year ?? '-') ?></td>
              <td>
                <?php if (!empty($s->is_active) && $s->is_active): ?>
                  <span class="badge badge-success">Aktif</span>
                <?php else: ?>
                  <span class="badge badge-secondary">Nonaktif</span>
                <?php endif; ?>
              </td>
              <td>
                <a href="<?= site_url('SchedulingController/optimize/' . $s->id) ?>"
                   class="btn btn-sm btn-outline-dark"
                   onclick="return confirm('Jalankan optimasi untuk <?= htmlspecialchars($s->name ?? '') ?>?')">
                  <i class="fas fa-magic mr-1"></i> Optimasi
                </a>
                <a href="<?= site_url($tabel_e12.'/admin') ?>" class="btn btn-sm btn-outline-primary ml-1">
                  <i class="fas fa-list-alt"></i> E12
                </a>
                <a href="<?= site_url($tabel_e13.'/admin') ?>" class="btn btn-sm btn-outline-secondary ml-1">
                  <i class="fas fa-calendar-check"></i> E13
                </a>
              </td>
            </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </div>
<?php endif; ?>


<!-- ============================================================ -->
<!-- JAVASCRIPT                                                  -->
<!-- ============================================================ -->
<script>
  function runOptimization() {
    const semesterId = document.getElementById('semester_id').value;
    if (!semesterId) {
      alert('Pilih semester terlebih dahulu.');
      return;
    }
    if (confirm('Jadwal yang tidak dikunci akan dihapus dan dibuat ulang untuk semester ini. Lanjutkan?')) {
      window.location.href = '<?= site_url('SchedulingController/optimize/') ?>' + semesterId;
    }
  }
</script>
