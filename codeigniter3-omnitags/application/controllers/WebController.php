<?php
defined('BASEPATH') or exit('No direct script access allowed');

// Calling the Omnitags file
include 'OmnitagsController.php';

// Using encapsulation
class WebController extends OmnitagsController
{
	// First loaded function
	public function index()
	{
		// Calling all variables from Omnitags
		$this->declarew();

		// Loading page for all session levels
		$this->page_session_all();

		// Load your URLs dynamically here (e.g., from database)
		$urls = array(
			base_url('home'),
		);

		// Load XML helper
		$this->load->helper('xml');

		// Load the sitemap view passing URLs
		$data['urls'] = $urls;

		// Cache control headers
		header("Cache-Control: no-cache, must-revalidate"); // HTTP 1.1.
		header("Pragma: no-cache"); // HTTP 1.0.
		header("Expires: 0"); // Proxies.

		// Forward users based on their roles in their session
		switch (userdata('role')) {
			case $this->aliases['tabel_c2_field6_value2']:
			case $this->aliases['tabel_c2_field6_value3']:
			case $this->aliases['tabel_c2_field6_value4']:

				set_flashdata($this->views['flash1'], $this->views['flash1_note1']);
				set_flashdata('toast', $this->views['flash1_func1']);

				redirect(site_url('dashboard'));
				break;

			default:
				// set_flashdata($this->views['flash1'], $this->views['flash1_note1']);
				// set_flashdata('toast', $this->views['flash1_func1']);

				// When you're the one who's developing this app, it's quite annoying to see this message over and over again.\
				// The feature below isn't working as expected
				// if (userdata($this->aliases['tabel_c2_field7']) < 2) {
				// 	set_flashdata($this->views['flash5'], "Anda hanya akan mendapatkan quick tour ini sebanyak 2 kali");
				// 	set_flashdata($this->views['flash5'], $this->views['flash5_func1']);
				// } else {
				// }

				// Preparing data to be loaded 

				redirect(site_url('login'));
				// $data1 = array(
				// 	'title' => "Welcome!",
				// 	'konten' => 'home',
				// 	'dekor' => $this->tl_b1->dekor($this->theme_id, 'home'),
				// 	'tbl_b2' => $this->tl_b2->get_b2_by_field(['tabel_b2_field7', 'tabel_b2_field6'], [$this->theme_id, $this->aliases['tabel_b2_field6_value1']]),
				// );

				// $this->load_page('', 'layouts/template', $data1);
				break;
		}
	}

	// Dashboard page
	public function dashboard()
	{
		// call declarew from Omnitags
		$this->declarew();

		// Auto-launch Flask backend if it is not already running on port 5001
		$connection = @fsockopen('127.0.0.1', 5001, $errno, $errstr, 1);
		if (!is_resource($connection)) {
			// Port is closed, launch it in the background
			$flask_path = FCPATH . '../flask-genetic-algorithm';
			$cmd = "cd " . escapeshellarg($flask_path) . " && venv/bin/python app.py > /dev/null 2>&1 &";
			pclose(popen($cmd, "r"));
		} else {
			fclose($connection);
		}

		// showing all sessions that can be loaded in this controller
		$allowed_values = [
			$this->aliases['tabel_c2_field6_value2'],
			$this->aliases['tabel_c2_field6_value3'],
			$this->aliases['tabel_c2_field6_value4']
		];
		$this->page_session_check($allowed_values);

		// setting the array for data1
		$data1 = array(
			'title' => "Dashboard",
			'konten' => 'dashboard',
			'dekor' => $this->tl_b1->dekor($this->theme_id, 'dashboard'),
			'tbl_e8' => $this->tl_e8->get_all_e8()->num_rows(),
			'tbl_e9' => $this->tl_e9->get_all_e9()->num_rows(),
			'tbl_e10' => $this->tl_e10->get_all_e10()->num_rows(),
			'tbl_e11' => $this->tl_e11->get_all_e11()->num_rows(),
			'tbl_e12' => $this->tl_e12->get_all_e12()->num_rows(),
			'tbl_e13' => $this->tl_e13->get_all_e13()->num_rows(),
		);

		// setting the flashdata
		set_flashdata($this->views['flash1'], $this->views['flash1_note1']);
		set_flashdata('toast', $this->views['flash1_func1']);

		$notif = $this->handle_2a();		
		
		$this->load_page('', 'layouts/template_admin', $data1);
	}

	// Page that will be loaded if a function is performed by a user with the wrong level
	public function invalid()
	{
		$this->declarew();

		$data1 = array(
			'title' => "Cannot perform action!",
			'dekor' => $this->tl_b1->dekor($this->theme_id, 'invalid'),
		);

		$this->load_page_error('', 'errors/invalid', $data1);
	}

	// Page that will be loaded if a page is visisted by a user with the wrong level
	public function overloaded()
	{
		$this->declarew();

		$data1 = array(
			'title' => "Website Overloaded",
			'dekor' => "",
		);

		$this->load_page_error('', 'errors/overload', $data1);
	}

	// Page that will be loaded if a page is visisted by a user with the wrong level
	public function no_level()
	{
		$this->declarew();

		$data1 = array(
			'title' => "You don't have access to this page!",
			'dekor' => $this->tl_b1->dekor($this->theme_id, 'no_level'),
		);

		$this->load_page_error('', 'errors/no_level', $data1);
	}

	// Page that will be loaded when the page is not found/404
	public function no_page()
	{
		$this->declarew();

		$data1 = array(
			'title' => "Page Not Found!",
			'dekor' => $this->tl_b1->dekor($this->theme_id, '404'),
		);

		$this->load_page_error('', 'errors/404', $data1);
	}

	// Restart Flask Backend process on port 5001
	public function restart_flask()
	{
		$this->declarew();

		if (strtoupper(substr(PHP_OS, 0, 3)) === 'WIN') {
			exec("for /f \"tokens=5\" %a in ('netstat -aon ^| findstr :5001 ^| findstr LISTENING') do taskkill /f /pid %a");
		} else {
			exec("lsof -ti:5001 | xargs kill -9 2>/dev/null");
		}

		sleep(1);

		$flask_path = FCPATH . '../flask-genetic-algorithm';
		$cmd = "cd " . escapeshellarg($flask_path) . " && venv/bin/python app.py > /dev/null 2>&1 &";
		pclose(popen($cmd, "r"));

		usleep(1500000);

		header('Content-Type: application/json');
		echo json_encode([
			'status' => 'success',
			'message' => 'Server Flask (port 5001) berhasil dijalankan ulang.'
		]);
		exit;
	}
}
 