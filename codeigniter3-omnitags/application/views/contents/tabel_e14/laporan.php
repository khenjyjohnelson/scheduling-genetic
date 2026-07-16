<div class="row align-items-center mb-4">
  <div class="col-sm-2 text-center">
    <img src="<?= base_url() ?>assets/images/logo.png" alt="Logo" class="img-fluid" style="max-height: 80px;">
  </div>
  <div class="col-sm-8 text-center">
    <h3 class="mb-0">UNIVERSITAS CONTOH</h3>
    <p class="mb-0">Laporan Data Jurusan</p>
  </div>
</div>
<hr style="border: 1px solid black;">

<h4 class="text-center my-4">Data Jurusan</h4>

<table class="table table-bordered table-sm table-laporan">
  <thead>
    <tr>
      <th>No</th>
      <th><?= $tabel_e14_field1_alias ?></th>
      <th><?= $tabel_e14_field2_alias ?></th>
    </tr>
  </thead>
  <tbody>
    <?php $no = 1; foreach ($tbl_e14->result() as $tl_e14): ?>
      <tr>
        <td class="text-center"><?= $no++ ?></td>
        <td><?= $tl_e14->$tabel_e14_field1; ?></td>
        <td><?= $tl_e14->$tabel_e14_field2 ?></td>
      </tr>
    <?php endforeach; ?>
  </tbody>
</table>

<div class="row mt-5">
  <div class="col-sm-8"></div>
  <div class="col-sm-4 text-center">
    <p>Batam, <?= date('d M Y') ?></p>
    <br><br><br>
    <p><b>Admin</b></p>
  </div>
</div>
