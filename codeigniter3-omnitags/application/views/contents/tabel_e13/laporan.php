<?php
  $day_labels = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
?>
<table class="table table-bordered table-sm">
  <thead class="thead-dark">
    <tr>
      <th>No</th>
      <th><?= $tabel_e13_field1_alias ?></th>
      <th><?= $tabel_e13_field2_alias ?></th>
      <th><?= $tabel_e13_field3_alias ?></th>
      <th><?= $tabel_e13_field4_alias ?></th>
      <th><?= $tabel_e13_field6_alias ?></th>
      <th><?= $tabel_e13_field7_alias ?></th>
      <th><?= $tabel_e13_field8_alias ?></th>
    </tr>
  </thead>
  <tbody>
    <?php $no = 1; foreach ($tbl_e13->result() as $tl_e13): ?>
      <tr>
        <td><?= $no++ ?></td>
        <td><?= $tl_e13->$tabel_e13_field1 ?></td>
        <td><?= $tl_e13->$tabel_e13_field2 ?></td>
        <td><?= $tl_e13->$tabel_e13_field3 ?></td>
        <td><?= $tl_e13->$tabel_e13_field4 ?></td>
        <td>
          <?= isset($day_labels[$tl_e13->$tabel_e13_field6])
              ? $day_labels[$tl_e13->$tabel_e13_field6]
              : $tl_e13->$tabel_e13_field6 ?>
        </td>
        <td><?= $tl_e13->$tabel_e13_field7 ?></td>
        <td>
          <?= (!empty($tl_e13->$tabel_e13_field8) && $tl_e13->$tabel_e13_field8 == 1)
              ? 'Terkunci' : 'Bebas' ?>
        </td>
      </tr>
    <?php endforeach ?>
  </tbody>
</table>