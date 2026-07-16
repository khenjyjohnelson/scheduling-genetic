<table class="table">
  <thead class="thead">
    <tr>
      <th><?= $tabel_e10_field1_alias ?></th>
      <th><?= $tabel_e10_field2_alias ?></th>
      <th><?= $tabel_e10_field3_alias ?></th>
    </tr>
  </tr>
</thead>
<tbody>
      <?php foreach ($tbl_e10->result() as $tl_e10): ?>
      <tr>
        <td width=""><?= $tl_e10->$tabel_e10_field1; ?></td>
        <td width=""><?= $tl_e10->$tabel_e10_field2 ?></td>
        <td width=""><?= $tl_e10->$tabel_e10_field3 ?></td>
      </tr>
      <?php endforeach ?>
    </tbody>
  </table>