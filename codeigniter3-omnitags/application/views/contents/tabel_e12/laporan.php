<table class="table table-bordered table-sm">
  <thead class="thead-dark">
    <tr>
      <th>No</th>
      <th><?= $tabel_e12_field1_alias ?></th>
      <th><?= $tabel_e8_alias ?></th>
      <th><?= $tabel_e9_alias ?></th>
      <th><?= $tabel_e11_alias ?></th>
      <th><?= $tabel_e12_field5_alias ?></th>
      <th><?= $tabel_e12_field6_alias ?></th>
    </tr>
  </thead>
  <tbody>
    <?php $no = 1; foreach ($tbl_e12->result() as $tl_e12):
    foreach ($tbl_e8->result() as $tl_e8):
    foreach ($tbl_e9->result() as $tl_e9):
    foreach ($tbl_e11->result() as $tl_e11):

      if ($tl_e12->$tabel_e12_field2 == $tl_e8->$tabel_e8_field1 &&
          $tl_e12->$tabel_e12_field3 == $tl_e9->$tabel_e9_field1 && 
          $tl_e12->$tabel_e12_field4 == $tl_e11->$tabel_e11_field1) {
      ?>
      <tr>
        <td><?= $no++ ?></td>
        <td><?= $tl_e12->$tabel_e12_field1 ?></td>
        <td><?= $tl_e8->$tabel_e8_field2 ?></td>
        <td><?= $tl_e9->$tabel_e9_field3 ?></td>
        <td><?= $tl_e11->$tabel_e11_field3 ?></td>
        <td><?= $tl_e12->$tabel_e12_field5 ?></td>
        <td><?= $tl_e12->$tabel_e12_field6 ?></td>
      </tr>
    <?php 
      } 
    endforeach; 
    endforeach; 
    endforeach; 
    endforeach; ?>
  </tbody>
</table>