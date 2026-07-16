<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?><?= count_data($tbl_e13) ?><?= $phase ?></h1>
  </div>
  <div class="col-md-3 text-right">
    <?php foreach ($dekor->result() as $dk):
      echo tampil_dekor('175px', $tabel_b1, $dk->$tabel_b1_field4);
    endforeach ?>
  </div>
</div>
<hr>

<?php
  $day_labels = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
?>

<!-- Semester filter -->
<table class="mb-4">
  <form action="<?= site_url($tabel_e13 . '/index') ?>" method="get">
    <tr>
      <td class="pr-2">
        <?= select_edit(
          'tabel_e13_field2',
          $tabel_e13_field2_value ?? '',
          $tbl_e8,
          $tabel_e8_field1,
          $tabel_e8_field2,
          ''
        ); ?>
      </td>
      <td>
        <?= btn_cari() ?>
        <?= btn_redo($tabel_e13, '/index') ?>
      </td>
    </tr>
  </form>
</table>


<div class="row">
  <div class="col-md-10"></div>
  <div class="col-md-2 d-flex justify-content-end">
    <?= view_switcher() ?>
  </div>
</div>


<!-- ============================================================ -->
<!-- CARD VIEW                                                    -->
<!-- ============================================================ -->
<div id="card-view" class="data-view active">
  <div class="row">
    <?php if (empty($tbl_e13->result())) {
      load_view('partials/no_data');
    } else {
      $counter = 1;
      foreach ($tbl_e13->result() as $tl_e13):
        $is_locked = !empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1;
        $card_style = $is_locked ? 'text-light bg-primary' : 'text-light bg-dark';

        echo card_regular(
          $counter,
          $tl_e13->$tabel_e13_field1,
          $tabel_e13_field1_alias . ': ' . $tl_e13->$tabel_e13_field1,
          '<div style="width:100%;">' .
            card_content('40%', 'tabel_e13_field2', $tl_e13->$tabel_e13_field2) .
            card_content('40%', 'tabel_e13_field3', $tl_e13->$tabel_e13_field3) .
          '</div>',
          btn_lihat($tl_e13->$tabel_e13_field1),
          $card_style,
          'col-md-3',
          $tabel_e13,
        );
        $counter++;
      endforeach;
    } ?>
  </div>
  <div class="row">
    <?= card_pagination() ?>
  </div>
</div>


<!-- ============================================================ -->
<!-- TABLE VIEW (DataTable — id="data" picked up by script.php)  -->
<!-- ============================================================ -->
<div id="table-view" class="table-responsive data-view" style="display: none;">
  <table class="table table-light" id="data">
    <thead class="thead-light">
      <tr>
        <th>No</th>
        <th><?= $tabel_e13_field1_alias ?></th>
        <th><?= $tabel_e13_field2_alias ?></th><!-- Semester -->
        <th><?= $tabel_e13_field3_alias ?></th><!-- Course Offering -->
        <th><?= $tabel_e13_field4_alias ?></th><!-- Room -->
        <th><?= $tabel_e13_field5_alias ?></th><!-- Day -->
        <th><?= $tabel_e13_field6_alias ?></th><!-- Alokasi -->
        <th><?= $tabel_e13_field7_alias ?></th><!-- Locked -->
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <?php foreach ($tbl_e13->result() as $tl_e13):
        $is_locked = !empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1;
      ?>
        <tr>
          <td></td><!-- auto-numbered by DataTable createdRow -->
          <td><?= $tl_e13->$tabel_e13_field1 ?></td>
          <td><?= $tl_e13->$tabel_e13_field2 ?></td>
          <td><?= $tl_e13->$tabel_e13_field3 ?></td>
          <td><?= $tl_e13->$tabel_e13_field4 ?></td>
          <td>
            <?= isset($day_labels[$tl_e13->$tabel_e13_field5])
                ? $day_labels[$tl_e13->$tabel_e13_field5]
                : $tl_e13->$tabel_e13_field5 ?>
          </td>
          <td><?= $tl_e13->$tabel_e13_field6 ?></td>
          <td>
            <?php if ($is_locked): ?>
              <span class="badge badge-primary badge-pill">
                <i class="fas fa-lock mr-1"></i>Terkunci
              </span>
            <?php else: ?>
              <span class="badge badge-secondary badge-pill">
                <i class="fas fa-lock-open mr-1"></i>Bebas
              </span>
            <?php endif; ?>
          </td>
          <td>
            <?= btn_lihat($tl_e13->$tabel_e13_field1) ?>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>

  </table>
</div>


<!-- ============================================================ -->
<!-- MODAL: LIHAT (per record — read-only public view)           -->
<!-- ============================================================ -->
<?php foreach ($tbl_e13->result() as $tl_e13): ?>
  <div id="lihat<?= $tl_e13->$tabel_e13_field1 ?>" class="modal fade lihat" role="dialog">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <?= modal_header_id($tabel_e13_alias, $tl_e13->$tabel_e13_field1) ?>

        <form>
          <div class="modal-body">
            <?= table_data(
              row_data('tabel_e13_field2', $tl_e13->$tabel_e13_field2) .
              row_data('tabel_e13_field3', $tl_e13->$tabel_e13_field3) .
              row_data('tabel_e13_field4', $tl_e13->$tabel_e13_field4) .
              row_data('tabel_e13_field5', $tl_e13->$tabel_e13_field5) .
              row_data('tabel_e13_field6', $tl_e13->$tabel_e13_field6) .
              row_data('tabel_e13_field7', $tl_e13->$tabel_e13_field7),
              'table-light'
            ) ?>

            <!-- Lock status indicator -->
            <div class="text-center mt-2">
              <?php
                $is_locked = !empty($tl_e13->$tabel_e13_field7) && $tl_e13->$tabel_e13_field7 == 1;
              ?>
              <?php if ($is_locked): ?>
                <span class="badge badge-primary badge-pill px-3 py-2">
                  <i class="fas fa-lock mr-1"></i> Jadwal Terkunci
                </span>
              <?php else: ?>
                <span class="badge badge-secondary badge-pill px-3 py-2">
                  <i class="fas fa-lock-open mr-1"></i> Jadwal Bebas
                </span>
              <?php endif; ?>
            </div>
          </div>

          <p class="small text-center text-danger"><?= get_flashdata('pesan_lihat') ?></p>

          <div class="modal-footer">
            <?= btn_tutup() ?>
          </div>
        </form>

      </div>
    </div>
  </div>
<?php endforeach; ?>


<?= adjust_col_js('col-md-3', 'col-md-4') ?>
<?= load_card_pagination_js($tbl_e13->num_rows(), 28) ?>