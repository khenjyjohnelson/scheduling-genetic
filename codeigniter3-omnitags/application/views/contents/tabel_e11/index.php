<!-- menampilkan fasilitas kamar sesuai dengan tipe kamar yang ada
https://stackoverflow.com/questions/30531359/nested-foreach-in-codeigniter-view
https://stackoverflow.com/questions/22354514/message-trying-to-get-property-of-non-object-in-codeigniter
terima kasih pada link di atas -->
<?php foreach ($tbl_a1 as $tl_a1) : ?>
  <img src="img/<?= $tabel_b7 ?>/<?= $tl_a1->$tabel_b7_field5 ?>" class="img-fluid rounded">
<?php endforeach; ?>

<h2 class="pt-2"><?= $title ?><?= $phase ?></h2>
<hr>

<?php foreach ($tbl_e11->result() as $tl_e11) : ?>
  <img src='img/<?= $tabel_e11 ?>/<?= $tl_e11->$tabel_e11_field3 ?>' class="img-fluid rounded">
  <h2 class="pt-2"><?= $tl_e11->$tabel_e11_field2; ?> (Rp <?= number_format($tl_e11->$tabel_e11_field5, '2', ',', '.') ?> per hari)</h2>
  <ul class="list-unstyled ml-2">

  </ul>
<?php endforeach; ?>


<!-- method get supaya nilai dari form bisa tampil nanti (tidak langsung masuk ke database) -->
<!-- <form action="#" method="get">
  <div class="row justify-content-center align-items-end mt-2">
    <div class="col-md-1">
      <div class="form-group">
        <button class="btn btn-primary" type="submit">Pesan</button>
      </div>
    </div>
  </div>
</form> -->


<!-- Ide baru : jika tekan tombol di fasilitas bisa muncul pop up yang menampilkan
 keterangan fasilitas(termasuk gambar) -->