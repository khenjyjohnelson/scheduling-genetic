<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e16) ?><?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>

<div class="row">
  <div class="col-md-10">
    <!-- Read only view -->
  </div>
  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>

<div id="card-view" class="data-view">
  <div class="row">
    <?php if (empty($tbl_e16->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e16->result() as $tl_e16):
        echo card_regular(
          $counter,
          $tl_e16->$tabel_e16_field1,
          $tl_e16->$tabel_e16_field4 . ' - ' . $tl_e16->$tabel_e16_field5,
          '<div style="width: 100%;">' .
          card_content('100%', 'tabel_e16_field3', $tl_e16->$tabel_e16_field3) .
          card_content('50%', 'tabel_e16_field6', $tl_e16->$tabel_e16_field6) .
          card_content('50%', 'tabel_e16_field7', $tl_e16->$tabel_e16_field7) .
          card_content('100%', 'tabel_e16_field8', $tl_e16->$tabel_e16_field8) .
          '</div>',
          '',
          'text-light bg-dark',
          'col-md-4',
          $tabel_e16,
        );
        $counter++;
      endforeach;
    } ?>
  </div>
  <div class="row">
    <?= card_pagination() ?>
  </div>
</div>

<div id="table-view" class="table-responsive data-view active">
  <table class="table table-light table-sm" id="data">
    <thead class="thead-light">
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
      </tr>
    </thead>
    <tbody>
      <?php foreach ($tbl_e16->result() as $tl_e16): ?>
        <tr>
          <td></td>
          <td><?= $tl_e16->$tabel_e16_field3 ?></td>
          <td><?= $tl_e16->$tabel_e16_field4 ?></td>
          <td><?= $tl_e16->$tabel_e16_field5 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field6 ?></td>
          <td><?= $tl_e16->$tabel_e16_field7 ?></td>
          <td><?= $tl_e16->$tabel_e16_field8 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field9 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field10 ?></td>
          <td class="text-center"><?= $tl_e16->$tabel_e16_field11 ?></td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e16->num_rows(), 28) ?>
