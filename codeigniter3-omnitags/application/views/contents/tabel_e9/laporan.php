<table class="table">
  <thead class="thead">
    <tr>
      <th><?= $tabel_e9_field1_alias ?></th>
      <th><?= $tabel_e9_field2_alias ?></th>
      <th><?= $tabel_e9_field3_alias ?></th>
    </tr>
  </tr>
</thead>
<tbody>
  <?php foreach ($tbl_e9->result() as $tl_e9): ?>
      <tr>
        <td width=""><?= $tl_e9->$tabel_e9_field1; ?></td>
        <td width=""><?= $tl_e9->$tabel_e9_field2 ?></td>
        <td width=""><?= $tl_e9->$tabel_e9_field3 ?></td>
      </tr>
      <?php endforeach ?>
    </tbody>
  </table>