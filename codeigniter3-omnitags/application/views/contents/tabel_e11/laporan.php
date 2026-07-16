<table class="table">
  <thead class="thead">
    <tr>
      <th><?= $tabel_e11_field1_alias ?></th>
      <th><?= $tabel_e11_field2_alias ?></th>
      <th><?= $tabel_e11_field3_alias ?></th>
    </tr>
  </tr>
</thead>
<tbody>
      <?php foreach ($tbl_e11->result() as $tl_e11): ?>
      <tr>
        <td width=""><?= $tl_e11->$tabel_e11_field1; ?></td>
        <td width=""><?= $tl_e11->$tabel_e11_field2 ?></td>
        <td width=""><?= $tl_e11->$tabel_e11_field3 ?></td>
      </tr>
      <?php endforeach ?>
    </tbody>
  </table>