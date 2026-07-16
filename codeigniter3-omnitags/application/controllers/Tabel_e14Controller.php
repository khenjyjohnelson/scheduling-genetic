<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

class Tabel_e14Controller extends OmnitagsController
{
    // Public page
    public function index()
    {
        $this->declarew();
        $this->session_all();

        $data1 = array(
            'title'   => $this->title['tabel_e14_alias_v1'],
            'konten'  => $this->v1['tabel_e14'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e14']),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
        );

        $this->load_page('tabel_e14', 'layouts/template', $data1);
    }

    // Admin CRUD page
    public function admin()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title'   => $this->title['tabel_e14_alias_v3'],
            'konten'  => $this->v3['tabel_e14'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e14']),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
        );

        $this->load_page('tabel_e14', 'layouts/template_admin', $data1);
    }

    // Print all data
    public function laporan()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title' => $this->title['tabel_e14_alias_v4'],
            'konten' => $this->v4['tabel_e14'],
            'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e14']),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
        );

        $this->load_page('tabel_e14', 'layouts/printpage', $data1);
    }

    // Add new record
    public function tambah()
    {
        $this->declarew();
        $this->session_3();

        validate_all(
            array($this->v_post['tabel_e14_field2']),
            $this->views['flash2'],
            'tambah'
        );

        $code = $this->add_code('tabel_e14', 'id', 5, '14');

        $data = array(
            'id' => $code,
            $this->aliases['tabel_e14_field2'] => $this->v_post['tabel_e14_field2'],
            'created_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e14->insert_e14($data);
        $this->insert_history('tabel_e14', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e14', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Update record
    public function update()
    {
        $this->declarew();
        $this->session_3();

        $code = $this->v_post['tabel_e14_field1'];

        $tabel = $this->tl_e14->get_e14_by_field('tabel_e14_field1', $code)->result();
        $this->check_data($tabel);

        validate_all(
            array(
                $this->v_post['tabel_e14_field1'],
                $this->v_post['tabel_e14_field2'],
            ),
            $this->views['flash3'],
            'ubah' . $code
        );

        $data = array(
            $this->aliases['tabel_e14_field2'] => $this->v_post['tabel_e14_field2'],
            'updated_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e14->update_e14($data, $code);
        $this->insert_history('tabel_e14', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e14', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Soft delete
    public function soft_delete($code = null)
    {
        $this->declarew();
        $this->session_3();

        $tabel = $this->tl_e14->get_e14_by_field('tabel_e14_field1', $code)->result();
        $this->check_data($tabel);

        $data = array(
            'deleted_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e14->update_e14($data, $code);
        redirect($_SERVER['HTTP_REFERER']);
    }
}
