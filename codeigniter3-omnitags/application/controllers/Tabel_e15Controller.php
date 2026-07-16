<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

class Tabel_e15Controller extends OmnitagsController
{
    // Public page
    public function index()
    {
        $this->declarew();
        $this->session_all();

        $data1 = array(
            'title'   => $this->title['tabel_e15_alias_v1'],
            'konten'  => $this->v1['tabel_e15'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e15']),
            'tbl_e15' => $this->tl_e15->get_all_e15_with_relations(),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
        );

        $this->load_page('tabel_e15', 'layouts/template', $data1);
    }

    // Admin CRUD page
    public function admin()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title'   => $this->title['tabel_e15_alias_v3'],
            'konten'  => $this->v3['tabel_e15'],
            'dekor'   => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e15']),
            'tbl_e15' => $this->tl_e15->get_all_e15_with_relations(),
            'tbl_e14' => $this->tl_e14->get_all_e14(),
        );

        $this->load_page('tabel_e15', 'layouts/template_admin', $data1);
    }

    // Print all data
    public function laporan()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = array(
            'title' => $this->title['tabel_e15_alias_v4'],
            'konten' => $this->v4['tabel_e15'],
            'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e15']),
            'tbl_e15' => $this->tl_e15->get_all_e15_with_relations(),
        );

        $this->load_page('tabel_e15', 'layouts/printpage', $data1);
    }

    // Add new record
    public function tambah()
    {
        $this->declarew();
        $this->session_3();

        validate_all(
            array(
                $this->v_post['tabel_e15_field2'],
                $this->v_post['tabel_e15_field3']
            ),
            $this->views['flash2'],
            'tambah'
        );

        $code = $this->add_code('tabel_e15', 'id', 5, '15');

        $data = array(
            'id' => $code,
            $this->aliases['tabel_e15_field2'] => $this->v_post['tabel_e15_field2'],
            $this->aliases['tabel_e15_field3'] => $this->v_post['tabel_e15_field3'],
            'created_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e15->insert_e15($data);
        $this->insert_history('tabel_e15', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e15', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Update record
    public function update()
    {
        $this->declarew();
        $this->session_3();

        $code = $this->v_post['tabel_e15_field1'];

        $tabel = $this->tl_e15->get_e15_by_field('tabel_e15_field1', $code)->result();
        $this->check_data($tabel);

        validate_all(
            array(
                $this->v_post['tabel_e15_field1'],
                $this->v_post['tabel_e15_field2'],
                $this->v_post['tabel_e15_field3'],
            ),
            $this->views['flash3'],
            'ubah' . $code
        );

        $data = array(
            $this->aliases['tabel_e15_field2'] => $this->v_post['tabel_e15_field2'],
            $this->aliases['tabel_e15_field3'] => $this->v_post['tabel_e15_field3'],
            'updated_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e15->update_e15($data, $code);
        $this->insert_history('tabel_e15', $data);
        $notif = $this->handle_4c($aksi, 'tabel_e15', $code);
        redirect($_SERVER['HTTP_REFERER']);
    }

    // Soft delete
    public function soft_delete($code = null)
    {
        $this->declarew();
        $this->session_3();

        $tabel = $this->tl_e15->get_e15_by_field('tabel_e15_field1', $code)->result();
        $this->check_data($tabel);

        $data = array(
            'deleted_at' => date("Y-m-d\TH:i:s"),
            'updated_by' => userdata('id'),
        );

        $aksi = $this->tl_e15->update_e15($data, $code);
        redirect($_SERVER['HTTP_REFERER']);
    }
}
