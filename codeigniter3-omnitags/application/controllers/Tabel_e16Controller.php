<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

class Tabel_e16Controller extends OmnitagsController
{
    // Public page
    public function index()
    {
        $this->declarew();
        $this->session_all();

        $data1 = array(
            'title'   => $this->title['tabel_e16_alias_v1'],
            'konten'  => $this->v1['tabel_e16'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e16']),
            'tbl_e16' => $this->tl_e16->get_all_e16(),
            'batches' => $this->tl_e16->get_batches(),
        );

        $this->load_page('tabel_e16', 'layouts/template', $data1);
    }

    // Admin CRUD page
    public function admin()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title'   => $this->title['tabel_e16_alias_v3'],
            'konten'  => $this->v3['tabel_e16'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e16']),
            'tbl_e16' => $this->tl_e16->get_all_e16(),
            'batches' => $this->tl_e16->get_batches(),
        );

        $this->load_page('tabel_e16', 'layouts/template_admin', $data1);
    }

    // Print all data
    public function laporan()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title'   => $this->title['tabel_e16_alias_v4'],
            'konten'  => $this->v4['tabel_e16'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e16']),
            'tbl_e16' => $this->tl_e16->get_all_e16(),
        );

        $this->load_page('tabel_e16', 'layouts/printpage', $data1);
    }

    // Add new record manually
    public function tambah()
    {
        $this->declarew();
        $this->session_3();

        validate_all(
            array(
                $this->v_post['tabel_e16_field4'],  // kode_mk required
                $this->v_post['tabel_e16_field5'],  // mata_kuliah required
            ),
            $this->views['flash2'],
            'tambah'
        );

        // Generate batch_id for manual entries
        $batch_id = 'manual_' . date('Ymd_His') . '_' . rand(100, 999);

        $code = $this->add_code('tabel_e16', 'id', 5, '16');

        $data = array(
            'id'     => $code,
            $this->aliases['tabel_e16_field2']  => $batch_id,
            $this->aliases['tabel_e16_field3']  => $this->v_post['tabel_e16_field3'],
            $this->aliases['tabel_e16_field4']  => $this->v_post['tabel_e16_field4'],
            $this->aliases['tabel_e16_field5']  => $this->v_post['tabel_e16_field5'],
            $this->aliases['tabel_e16_field6']  => $this->v_post['tabel_e16_field6'],
            $this->aliases['tabel_e16_field7']  => $this->v_post['tabel_e16_field7'],
            $this->aliases['tabel_e16_field8']  => $this->v_post['tabel_e16_field8'],
            $this->aliases['tabel_e16_field9']  => $this->v_post['tabel_e16_field9'],
            $this->aliases['tabel_e16_field10'] => $this->v_post['tabel_e16_field10'],
            $this->aliases['tabel_e16_field11'] => $this->v_post['tabel_e16_field11'],
            $this->aliases['tabel_e16_field12'] => $this->v_post['tabel_e16_field12'],
            $this->aliases['tabel_e16_field13'] => $this->v_post['tabel_e16_field13'],
            'created_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e16->insert_e16($data);
        $this->insert_history('tabel_e16', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e16', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Update record
    public function update()
    {
        $this->declarew();
        $this->session_3();

        $code = $this->v_post['tabel_e16_field1'];

        $tabel = $this->tl_e16->get_e16_by_field('tabel_e16_field1', $code)->result();
        $this->check_data($tabel);

        validate_all(
            array(
                $this->v_post['tabel_e16_field1'],
                $this->v_post['tabel_e16_field4'],
                $this->v_post['tabel_e16_field5'],
            ),
            $this->views['flash3'],
            'ubah' . $code
        );

        $data = array(
            $this->aliases['tabel_e16_field3']  => $this->v_post['tabel_e16_field3'],
            $this->aliases['tabel_e16_field4']  => $this->v_post['tabel_e16_field4'],
            $this->aliases['tabel_e16_field5']  => $this->v_post['tabel_e16_field5'],
            $this->aliases['tabel_e16_field6']  => $this->v_post['tabel_e16_field6'],
            $this->aliases['tabel_e16_field7']  => $this->v_post['tabel_e16_field7'],
            $this->aliases['tabel_e16_field8']  => $this->v_post['tabel_e16_field8'],
            $this->aliases['tabel_e16_field9']  => $this->v_post['tabel_e16_field9'],
            $this->aliases['tabel_e16_field10'] => $this->v_post['tabel_e16_field10'],
            $this->aliases['tabel_e16_field11'] => $this->v_post['tabel_e16_field11'],
            $this->aliases['tabel_e16_field12'] => $this->v_post['tabel_e16_field12'],
            $this->aliases['tabel_e16_field13'] => $this->v_post['tabel_e16_field13'],
            'updated_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e16->update_e16($data, $code);
        $this->insert_history('tabel_e16', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e16', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Soft delete
    public function soft_delete($code = null)
    {
        $this->declarew();
        $this->session_3();

        $tabel = $this->tl_e16->get_e16_by_field('tabel_e16_field1', $code)->result();
        $this->check_data($tabel);

        $data = array(
            'deleted_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e16->update_e16($data, $code);
        redirect($_SERVER['HTTP_REFERER']);
    }
}
