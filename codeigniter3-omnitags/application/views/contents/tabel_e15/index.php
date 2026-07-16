<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e15) ?><?= $phase ?></h1>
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
    <?php if (empty($tbl_e15->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e15->result() as $tl_e15):
        echo card_regular(
          $counter,
          $tl_e15->$tabel_e15_field1,
          $tabel_e15_field1_alias . ': ' . $tl_e15->$tabel_e15_field1,
          '<div style="width: 100%;">' .
          card_content('50%', 'tabel_e15_field2', $tl_e15->jurusan_name ?? $tl_e15->$tabel_e15_field2) .
          card_content('50%', 'tabel_e15_field3', $tl_e15->$tabel_e15_field3) .
          '</div>',
          '',
          'text-light bg-dark',
          'col-md-4',
          $tabel_e15,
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
  <table class="table table-light" id="data">
    <thead class="thead-light">
      <tr>
        <th>No</th>
        <th><?= $tabel_e15_field1_alias ?></th>
        <th><?= $tabel_e15_field2_alias ?></th>
        <th><?= $tabel_e15_field3_alias ?></th>
      </tr>
    </thead>
    <tbody>
      <?php foreach ($tbl_e15->result() as $tl_e15): ?>
        <tr>
          <td></td>
          <td><?= $tl_e15->$tabel_e15_field1; ?></td>
          <td><?= $tl_e15->jurusan_name ?? $tl_e15->$tabel_e15_field2 ?></td>
          <td><?= $tl_e15->$tabel_e15_field3 ?></td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</div>

<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e15->num_rows(), 28) ?>
