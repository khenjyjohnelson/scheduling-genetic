<!-- Displaying footer for general users -->
<div class="row justify-content-center">
    <div class="col-lg-3 pt-3">
        <img src="img/<?= $tabel_b7 ?>/<?= $tl_a1->$tabel_b7_field4; ?>" height="50">
        <div class="row pt-2 py-0">
            <?php foreach ($lisensi->result() as $ls): ?>
                <div class="col-md-4 mt-2">
                    <a class="text-decoration-none text-light"
                        href="<?= footer_url($tabel_b5 . '/' . $ls->$tabel_b5_field1 . '/detail') ?>">
                        <img src="img/<?= $tabel_b5 ?>/<?= $ls->$tabel_b5_field4 ?>" height="25">
                    </a>
                </div>
            <?php endforeach; ?>

        </div>
        <p class="small mt-2 text-light">
            <?= $year_code ?>
            <?= $tl_a1->$tabel_a1_field2 ?>.
            <?= $copyright_notices ?>
        </p>
    </div>
    <div class="col-lg-1 pt3">

    </div>

    <div class="col-lg-3 pt-3">
        <h3 class="text-light">Explore</h3>
        <ul class="list-unstyled">
            <!--  -->

        </ul>
    </div>

    <div class="col-lg-3 pt-3">
        <h3 class="text-light">Address</h3>
        <ul class="list-unstyled text-light">
            <li>
                <?= $tl_a1->$tabel_a1_field5 ?>
            </li>
            <li>
                <?= $tl_a1->$tabel_a1_field4 ?>
            </li>
            <li>
                <?= $tl_a1->$tabel_a1_field3 ?>
            </li>
        </ul>
    </div>

    <div class="col-lg-2 pt-3">
        <h3 class="text-light">Follow</h3>
        <ul class="list-unstyled">
            <?php foreach ($sosmed->result() as $sm): ?>
                <li>
                    <a class="text-decoration-none text-light" href="<?= $sm->$tabel_b6_field4 ?>" target="_blank">
                        <?= $sm->$tabel_b6_field5 ?>     <?= $sm->$tabel_b6_field3 ?>
                    </a>
                </li>
            <?php endforeach; ?>
        </ul>
    </div>
</div>
</div>
</footer>