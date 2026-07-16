<ul class="navbar-nav ml-auto">
    <?php switch (userdata($tabel_c2_field6)) {
        case $tabel_c2_field6_value1:
            ?>
            <li class="nav-item pb-2">
                <a class="nav-link text-decoration-none text-light"
                    href="<?= nav_url('') ?>">Home</a>
            </li>
            <!-- ?= nav_item($tabel_b10_alias, $tabel_b10, '/') ?> -->
            <?= nav_item('Login', 'login', '') ?>
            <?php break;
        case $tabel_c2_field6_value5:
        case $tabel_c2_field6_value2:
        case $tabel_c2_field6_value4:
        case $tabel_c2_field6_value3:

            switch (userdata($tabel_c2_field6)) {
                case $tabel_c2_field6_value2:
                case $tabel_c2_field6_value3:
                case $tabel_c2_field6_value4:
                    ?>

                    <?= nav_item("Dashboard", '', '') ?>

                    <li class="nav-item d-flex align-items-center">
                        <div class="dropdown">
                            <?= menu_logo("Master Data") ?>

                            <div class="dropdown-menu dropdown-menu-right shadow" style="max-height: 450px; overflow-y: auto;">
                                <?php switch (userdata($tabel_c2_field6)) {


                                    case $tabel_c2_field6_value3:
                                        ?>
                                        <h6 class="dropdown-header">Jadwal</h6>

                                        <div class="dropdown-item-text px-3 pb-0">
                                            <small class="text-muted" style="font-size:10px;">Langkah 1 — Data Master</small>
                                        </div>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e8 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">1a</small> <?= $tabel_e8_alias ?>
                                        </a>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e14 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">1b</small> <?= $tabel_e14_alias ?>
                                        </a>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e15 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">1c</small> <?= $tabel_e15_alias ?>
                                        </a>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e9 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">1d</small> <?= $tabel_e9_alias ?>
                                        </a>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e10 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">1e</small> <?= $tabel_e10_alias ?>
                                        </a>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e11 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">1f</small> <?= $tabel_e11_alias ?>
                                        </a>

                                        <div class="dropdown-divider"></div>

                                        <div class="dropdown-item-text px-3 pb-0">
                                            <small class="text-muted" style="font-size:10px;">Langkah 2 — Buat Offering &amp; Optimasi</small>
                                        </div>
                                        <a class="dropdown-item" href="<?= nav_url($tabel_e12 . '/admin') ?>">
                                            <small class="text-muted mr-1" style="font-size:10px;">2</small> <?= $tabel_e12_alias ?>
                                        </a>


                                        <div class="dropdown-divider"></div>
                                        <h6 class="dropdown-header">Operasional</h6>
                                        <?= dropdown_nav('tabel_c2', '/admin') ?>
                                        <div class="dropdown-divider"></div>
                                        <?= dropdown_nav('tabel_a1', '/profil') ?>
                                        <?php break;




                                    default:
                                        ?>
                                        <!-- Show the dropdown for other cases -->
                                        <?php break;
                                } ?>
                            </div>
                        </div>
                    </li>

                    <?php break;
                default:
                    break;
            } ?>

            <li class="nav-item d-flex align-items-center dropdown">
                <a type="button" class="nav-link text-decoration-none h4 mt-1 text-light font-weight-bold"
                    data-toggle="dropdown" href="#">
                    <i class="fas fa-bell"></i><?php if (!$notif_count) { ?><span>&nbsp;&nbsp;</span><?php
                    } else { ?>
                        <span class="badge badge-light"><?= $notif_count ?></span><?php } ?>
                </a>

                <div class="dropdown-menu dropdown-menu-right shadow" aria-labelledby="alertsDropdown">
                    <div class="dropdown-header d-flex justify-content-between align-items-center">
                        <span><?= $notif_count . ' new notifications' ?></span>
                        <div>
                            <span class="px-3"></span> <!-- Adding space between buttons -->
                            <a href="<?= nav_url($tabel_b9 . '/update') ?>" class="btn btn-link">
                                <i class="far fa-check-circle"></i>
                            </a>
                            <!-- <a class="btn btn-link">
                                <i class="fas fa-cog"></i>
                            </a> -->
                        </div>
                    </div>

                    <div class="list-group" style="min-width: 350px; max-height: 300px; overflow-y: auto;">

                        <?php if (!$notif) { ?>         <?php } else {
                            foreach ($notif as $nf):

                                if ($nf->$tabel_b9_field2 == userdata($tabel_c2_field1)) {
                                    if ($nf->read_at == NULL) { ?>
                                        <?= list_group_nav(
                                            'tabel_b9',
                                            $nf->$tabel_b9_field1 . '/detail',
                                            $nf->$tabel_b8_field4,
                                            $nf->$tabel_b8_field3,
                                            $nf->$tabel_b9_field4,
                                            datetime_elapsed_string($nf->created_at),
                                            'bg-light'
                                        );
                                    } else { ?>
                                        <?= list_group_nav(
                                            'tabel_b9',
                                            $nf->$tabel_b9_field1 . '/detail',
                                            $nf->$tabel_b8_field4,
                                            $nf->$tabel_b8_field3,
                                            $nf->$tabel_b9_field4,
                                            datetime_elapsed_string($nf->created_at),
                                            ''
                                        );
                                    }
                                } else { ?>

                                    <a href="#" class="list-group-item bg-light">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <i class="text-danger fas fa-bell-slash"></i>
                                            </div>
                                            <div class="col-10">
                                                <div class="text-dark">No Notifications Available</div>
                                            </div>
                                        </div>
                                    </a>
                                <?php }
                            endforeach;
                        } ?>
                    </div>
                    <div class="dropdown-header">
                        <a href="<?= nav_url($tabel_b9 . '/daftar') ?>"
                            class="text-muted">Show All Notifications</a>
                    </div>
                </div>
            </li>



            <li class="nav-item d-flex align-items-center">
                <div class="dropdown">
                    <!-- tombol ini akan memunculkan dropdown tanpa menggunakan button: https://stackoverflow.com/questions/38576503/how-to-remove-the-arrow-in-dropdown-in-bootstrap- terimakasih pada link di atas -->
                    <?php switch (userdata($tabel_c2_field6)) {
                        case $tabel_c2_field6_value2:
                        case $tabel_c2_field6_value3: ?>
                            <?= menu_logo('<i class="fas fa-user-tie"></i>') ?>
                            <?php break;
                        case $tabel_c2_field6_value4: ?>
                            <?= menu_logo('<i class="fas fa-user"></i>') ?>
                            <?php break;
                        case $tabel_c2_field6_value5: ?>
                            <?= menu_logo(userdata($tabel_c2_field2)) ?>
                            <?php break;
                        default: ?>
                            <!-- Show the dropdown for other cases -->
                            <?php break;
                    } ?>
                    <div class="dropdown-menu dropdown-menu-right shadow" style="max-height: 450px; overflow-y: auto;">
                        <?php switch (userdata($tabel_c2_field6)) {
                            case $tabel_c2_field6_value5:
                                ?>
                                <h6 class="dropdown-header">Explore</h6>
                                <?= dropdown_nav_unique("Order Now", '', '') ?>

                                <?php break;
                            case $tabel_c2_field6_value2:
                            case $tabel_c2_field6_value3:
                            case $tabel_c2_field6_value4:
                                ?>
                                <?php break;
                            default:
                                ?>
                                <!-- Show the dropdown for other cases -->
                                <?php break;
                        } ?>

                        <?= dropdown_nav_unique($tabel_c2_alias2, $tabel_c2, '/profil') ?>
                        <?= dropdown_nav_unique("Logout", $tabel_c2, '/logout') ?>


                    </div>
                </div>
            </li>
            <?php break;
        default:
            break;
    } ?>