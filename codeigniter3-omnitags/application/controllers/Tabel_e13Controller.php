<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

class Tabel_e13Controller extends OmnitagsController
{
	// Pages
	// Public Pages
	public function index()
	{
		$this->declarew();
		$this->session_all();

		// GET filter: semester (tabel_e13_field2 = id_semester)
		$filter_semester = $this->input->get($this->aliases['tabel_e13_field2'])
			?: $this->input->get('tabel_e13_field2');

		$tbl_e13_filtered = $this->tl_e13->get_all_e13_with_relations($filter_semester);

		$data1 = array(
			'title'                    => $this->title['tabel_e13_alias_v1'],
			'konten'                   => $this->v1['tabel_e13'],
			'dekor'                    => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
			'tbl_e13'                  => $tbl_e13_filtered,
			'tbl_e8'                   => $this->tl_e8->get_all_e8(),
			'tbl_e10'                  => $this->tl_e10->get_all_e10(),
			'tbl_e12'                  => $this->tl_e12->get_all_e12(),
			'tabel_e13_field2_value'   => $filter_semester,
		);

		$this->load_page('tabel_e13', 'layouts/template', $data1);
	}

	// Public Pages
	public function detail($code = null)
	{
		$this->declarew();
		$this->page_session_all();

		$tabel = $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code)->result();
		$this->check_data($tabel);

		$data1 = array(
			'title' => $this->title['tabel_e13_alias_v8'],
			'konten' => $this->v8['tabel_e13'],
			'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_b2']),
			'tbl_e13' => $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code),
		);

		$this->load_page('tabel_e13', 'layouts/template_admin', $data1);
	}

	// Account Only Pages

	// Admin Pages
	public function admin()
	{
		$this->declarew();
		$this->page_session_3();

		$data1 = array(
			'title' => $this->title['tabel_e13_alias_v3'],
			'konten' => $this->v3['tabel_e13'],
			'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
			'tbl_e13' => $this->tl_e13->get_all_e13_with_relations(),
			'tbl_e8' => $this->tl_e8->get_all_e8(),
			'tbl_e10' => $this->tl_e10->get_all_e10(),
			'tbl_e12' => $this->tl_e12->get_all_e12(),
		);

		$this->load_page('tabel_e13', 'layouts/template_admin', $data1);
	}

	// Print all data
	public function laporan()
	{
		$this->declarew();
		$this->page_session_3();

		$data1 = array(
			'title' => $this->title['tabel_e13_alias_v4'],
			'konten' => $this->v4['tabel_e13'],
			'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
			'tbl_e13' => $this->tl_e13->get_all_e13(),
		);

		$this->load_page('tabel_e13', 'layouts/printpage', $data1);
	}

	/**
	 * Handles the submission of the form for adding new data to the 'tabel_e13' table.
	 *
	 * This function validates the form input and if successful, inserts the data into the 'tabel_e13' table.
	 * It then redirects the user back to the previous page with a notification message.
	 *
	 * @return void
	 */
	// Functions
	// Add data
	public function tambah()
	{
		$this->declarew();
		$this->session_3();

		validate_all(
			array(
				$this->v_post['tabel_e13_field2'],
			),
			$this->views['flash2'],
			'tambah'
		);

		$code = $this->add_code('tabel_e13', 'id', 5, '04');

		$data = array(
			'id' => $code,
			$this->aliases['tabel_e13_field2'] => $this->v_post['tabel_e13_field2'],
			$this->aliases['tabel_e13_field3'] => $this->v_post['tabel_e13_field3'],
			$this->aliases['tabel_e13_field4'] => $this->v_post['tabel_e13_field4'],
			$this->aliases['tabel_e13_field5'] => $this->v_post['tabel_e13_field5'],
			$this->aliases['tabel_e13_field6'] => $this->v_post['tabel_e13_field6'],
			$this->aliases['tabel_e13_field7'] => $this->v_post['tabel_e13_field7'],


			'created_at' => date("Y-m-d\TH:i:s"),
			'updated_at' => date("Y-m-d\TH:i:s"),
			'updated_by' => userdata('id'),
		);

		$aksi = $this->tl_e13->insert_e13($data);
		$this->insert_history('tabel_e13', $data);

		$notif = $this->handle_4b($aksi, 'tabel_e13');

		redirect($_SERVER['HTTP_REFERER']);
	}

	// Update data
	public function update()
	{
		// Di sini aku masih ada perdebatan apakah akan menggunakan gambar dengan nama file yang sama atau tidak
		// Atau menggunakan menggunakan data dari field lain sebagai nama gambar
		// Hal itu tentunya tergantung preferensi user
		// Fitur update gambar di bawah sudah selesai
		// Bisa mengupload gambar dengan tulisan yang dihapus, tentunya dengan minim data double

		$this->declarew();
		$this->session_3();

		$code = $this->v_post['tabel_e13_field1'];

		$tabel = $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code)->result();
		$this->check_data($tabel);

		validate_all(
			array(
				$this->v_post['tabel_e13_field1'],
				$this->v_post['tabel_e13_field2'],
			),
			$this->views['flash3'],
			'ubah' . $code
		);

		$data = array(
			$this->aliases['tabel_e13_field2'] => $this->v_post['tabel_e13_field2'],
			$this->aliases['tabel_e13_field3'] => $this->v_post['tabel_e13_field3'],
			$this->aliases['tabel_e13_field4'] => $this->v_post['tabel_e13_field4'],
			$this->aliases['tabel_e13_field5'] => $this->v_post['tabel_e13_field5'],
			$this->aliases['tabel_e13_field6'] => $this->v_post['tabel_e13_field6'],
			$this->aliases['tabel_e13_field7'] => $this->v_post['tabel_e13_field7'],

			'updated_at' => date("Y-m-d\TH:i:s"),
			'updated_by' => userdata('id'),
		);

		$aksi = $this->tl_e13->update_e13($data, $code);
		$this->insert_history('tabel_e13', $data);

		$notif = $this->handle_4c($aksi, 'tabel_e13', $code);

		redirect($_SERVER['HTTP_REFERER']);
	}

	// Drag-and-drop: move a schedule entry to a new day/allocation
	public function move_allocation()
	{
		$this->declarew();
		$this->session_3();

		$code    = $this->input->post('id');
		$day     = (int) $this->input->post('day_of_week');
		$allocation    = (int) $this->input->post('start_allocation');

		if (!$code || !$day || $allocation === false) {
			redirect($_SERVER['HTTP_REFERER']);
		}

		// Refuse move if the entry is locked
		$entry = $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code)->row();
		if ($entry && !empty($entry->is_locked) && $entry->is_locked == 1) {
			set_flashdata($this->views['flash2'], 'Jadwal terkunci tidak dapat dipindah.');
			set_flashdata('toast', $this->views['flash2_func1']);
			redirect($_SERVER['HTTP_REFERER']);
		}

		$data = array(
			$this->aliases['tabel_e13_field5'] => $day,
			$this->aliases['tabel_e13_field6'] => $allocation,
			'updated_at' => date("Y-m-d\TH:i:s"),
			'updated_by' => userdata('id'),
		);

		$this->tl_e13->update_e13($data, $code);

		set_flashdata($this->views['flash1'], 'Jadwal berhasil dipindah ke alokasi baru.');
		set_flashdata('toast', $this->views['flash1_func1']);
		redirect($_SERVER['HTTP_REFERER']);
	}

	//Soft Delete Data
	public function soft_delete($code = null)
	{
		$this->declarew();
		$this->session_3();

		$tabel = $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code)->result();
		$this->check_data($tabel);

		// menggunakan nama khusus sama dengan konfigurasi
		$data = array(
			'deleted_at' => date("Y-m-d\TH:i:s"),
			'updated_by' => userdata('id'),
		);

		$aksi = $this->tl_e13->update_e13($data, $code);
		$this->insert_history('tabel_e13', $data);

		$notif = $this->handle_4e($aksi, 'tabel_e13', $code);

		redirect($_SERVER['HTTP_REFERER']);
	}

	// Soft Delete data
	public function restore($code = null)
	{
		$this->declarew();
		$this->session_3();

		$tabel = $this->tl_e13->get_e13_by_field_archive('tabel_e13_field1', $code)->result();
		$this->check_data($tabel);

		// menggunakan nama khusus sama dengan konfigurasi
		$data = array(
			'deleted_at' => NULL,
			'updated_by' => userdata('id'),
		);

		$aksi = $this->tl_e13->update_e13($data, $code);
		$this->insert_history('tabel_e13', $data);

		$notif = $this->handle_4e($aksi, 'tabel_e13', $code);

		redirect($_SERVER['HTTP_REFERER']);
	}

	// Delete data
	public function delete($code = null)
	{
		$this->declarew();
		$this->session_3();

		$tabel_e13 = $this->tl_e13->get_e13_by_field_archive('tabel_e13_field1', $code)->result();
		$this->check_data($tabel_e13);

		$aksi = $this->tl_e13->delete_e13_by_field('tabel_e13_field1', $code);

		$notif = $this->handle_4e($aksi, 'tabel_e13', $code);

		redirect($_SERVER['HTTP_REFERER']);
	}

	// Print one data

	// Archive Page
	public function archive()
	{
		$this->declarew();
		$this->page_session_3();

		$data1 = array(
			'title' => $this->title['tabel_e13_alias_v9'],
			'konten' => $this->v9['tabel_e13'],
			'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
			'tbl_e13' => $this->tl_e13->get_all_e13_archive(),
		);

		$this->load_page('tabel_e13', 'layouts/template', $data1);
	}
	
	public function detai_archive($code = null)
	{
		$this->declarew();
		$this->page_session_all();

		$tabel = $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code)->result();
		$this->check_data($tabel);

		$data1 = array(
			'title' => $this->title['tabel_e13_alias_v10'],
			'konten' => $this->v10['tabel_e13'],
			'dekor' => $this->tl_e13->dekor($this->theme_id, $this->aliases['tabel_e13']),
			'tbl_e13' => $this->tl_e13->get_e13_by_field_archive('tabel_e13_field1', $code),
		);

		$this->load_page('tabel_e13', 'layouts/template', $data1);
	}
	
	public function history($code = null)
	{
		$this->declarew();
		$this->page_session_all();

		$tabel = $this->tl_e13->get_e13_by_field('tabel_e13_field1', $code)->result();
		$this->check_data($tabel);

		$data1 = array(
			'table_id' => $code,
			'title' => $this->title['tabel_e13_alias_v11'],
			'konten' => $this->v11['tabel_e13'],
			'dekor' => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e13']),
			'tbl_e13' => $this->tl_ot->get_by_field_history('tabel_e13', 'tabel_e13_field1', $code),
			'current' => $this->tl_ot->get_by_field('tabel_e13', 'tabel_e13_field1', $code),
		);

		$this->load_page('tabel_e13', 'layouts/template_admin', $data1);
	}	

	//Push History Data into current data
	public function push($code = null)
	{
		$this->declarew();
		$this->session_3();

		$tabel = $this->tl_ot->get_by_id_history('tabel_e13', $code)->result();
		$this->check_data($tabel);

		$code = $tabel[0]->id;

		// menggunakan nama khusus sama dengan konfigurasi
		$data = array(
			$this->aliases['tabel_e13_field2'] => $tabel[0]->{$this->aliases['tabel_e13_field2']},

			'updated_at' => date("Y-m-d\TH:i:s"),
			'updated_by' => userdata('id'),
		);

		$aksi = $this->tl_e13->update_e13($data, $code);

		$notif = $this->handle_4c($aksi, 'tabel_e13', $code);

		redirect($_SERVER['HTTP_REFERER']);
	}
}

