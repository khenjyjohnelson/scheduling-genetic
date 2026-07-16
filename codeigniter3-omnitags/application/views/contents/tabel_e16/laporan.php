<div class="row align-items-center mb-4">
  <div class="col-sm-2 text-center">
    <img src="<?= base_url() ?>assets/images/logo.png" alt="Logo" class="img-fluid" style="max-height: 80px;">
  </div>
  <div class="col-sm-8 text-center">
    <h3 class="mb-0">UNIVERSITAS</h3>
    <p class="mb-0">Laporan Data Form P3 (Raw)</p>
  </div>
</div>
<hr style="border: 1px solid black;">

<h4 class="text-center my-4">Data Form P3</h4>

<table class="table table-bordered table-sm table-laporan">
  <thead>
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
    </tr>
  </thead>
  <tbody>
    <?php $no = 1; foreach ($tbl_e16->result() as $tl_e16): ?>
      <tr>
        <td class="text-center"><?= $no++ ?></td>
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
