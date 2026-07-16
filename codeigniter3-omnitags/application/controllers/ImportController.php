<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

class ImportController extends OmnitagsController
{
    public function __construct()
    {
        parent::__construct();
        $this->load->library('Spreadsheet_lib');
    }

    public function dosen()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e9']);
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            // Skip header (row 1)
            for ($i = 2; $i <= count($data); $i++) {
                $nidn = $data[$i]['A'];
                $name = $data[$i]['B'];
                $email = $data[$i]['C'];
                $max_allocations = $data[$i]['D'];

                if (empty($nidn) || empty($name)) continue;

                $id = $this->add_code('tabel_e9', 'id', 5, '09');
                $insert_data = array(
                    'id' => $id,
                    $this->aliases['tabel_e9_field2'] => $nidn,
                    $this->aliases['tabel_e9_field3'] => $name,
                    $this->aliases['tabel_e9_field4'] => $email,
                    $this->aliases['tabel_e9_field5'] => $max_allocations,
                    'created_at' => date("Y-m-d\TH:i:s"),
                    'updated_at' => date("Y-m-d\TH:i:s"),
                    'updated_by' => userdata('id')
                );
                $this->tl_e9->insert_e9($insert_data);
            }
            $this->session->set_flashdata('pesan', 'Bulk import Dosen berhasil!');
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    public function matkul()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e11']);
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            for ($i = 2; $i <= count($data); $i++) {
                $code = $data[$i]['A'];
                $name = $data[$i]['B'];
                $id_prodi = $data[$i]['C']; // Update to use Prodi ID instead of string
                $id_jurusan = $data[$i]['D']; // Update to use Jurusan ID instead of string
                $sks = $data[$i]['E'];
                $lab = $data[$i]['F'];

                if (empty($code) || empty($name)) continue;

                $id = $this->add_code('tabel_e11', 'id', 5, '11');
                $insert_data = array(
                    'id' => $id,
                    $this->aliases['tabel_e11_field2'] => $code,
                    $this->aliases['tabel_e11_field3'] => $name,
                    $this->aliases['tabel_e11_field6'] => $id_prodi,
                    $this->aliases['tabel_e11_field7'] => $id_jurusan,
                    $this->aliases['tabel_e11_field4'] => $sks,
                    $this->aliases['tabel_e11_field5'] => $lab,
                    'created_at' => date("Y-m-d\TH:i:s"),
                    'updated_at' => date("Y-m-d\TH:i:s"),
                    'updated_by' => userdata('id')
                );
                $this->tl_e11->insert_e11($insert_data);
            }
            $this->session->set_flashdata('pesan', 'Bulk import Mata Kuliah berhasil!');
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    public function jurusan()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e14']);
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            for ($i = 2; $i <= count($data); $i++) {
                $name = $data[$i]['A'];

                if (empty($name)) continue;

                $id = $this->add_code('tabel_e14', 'id', 5, '14');
                $insert_data = array(
                    'id' => $id,
                    $this->aliases['tabel_e14_field2'] => $name,
                    'created_at' => date("Y-m-d\TH:i:s"),
                    'updated_at' => date("Y-m-d\TH:i:s"),
                    'updated_by' => userdata('id')
                );
                $this->tl_e14->insert_e14($insert_data);
            }
            $this->session->set_flashdata('pesan', 'Bulk import Jurusan berhasil!');
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    public function prodi()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e15']);
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            for ($i = 2; $i <= count($data); $i++) {
                $id_jurusan = $data[$i]['A'];
                $name = $data[$i]['B'];

                if (empty($id_jurusan) || empty($name)) continue;

                $id = $this->add_code('tabel_e15', 'id', 5, '15');
                $insert_data = array(
                    'id' => $id,
                    $this->aliases['tabel_e15_field2'] => $id_jurusan,
                    $this->aliases['tabel_e15_field3'] => $name,
                    'created_at' => date("Y-m-d\TH:i:s"),
                    'updated_at' => date("Y-m-d\TH:i:s"),
                    'updated_by' => userdata('id')
                );
                $this->tl_e15->insert_e15($insert_data);
            }
            $this->session->set_flashdata('pesan', 'Bulk import Prodi berhasil!');
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    public function ruangan()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e10']);
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            for ($i = 2; $i <= count($data); $i++) {
                $code = $data[$i]['A'];
                $name = $data[$i]['B'];
                $capacity = $data[$i]['C'];
                $type = $data[$i]['D'];

                if (empty($code) || empty($name)) continue;

                $id = $this->add_code('tabel_e10', 'id', 5, '10');
                $insert_data = array(
                    'id' => $id,
                    $this->aliases['tabel_e10_field2'] => $code,
                    $this->aliases['tabel_e10_field3'] => $name,
                    $this->aliases['tabel_e10_field5'] => $capacity,
                    $this->aliases['tabel_e10_field6'] => $type,
                    'created_at' => date("Y-m-d\TH:i:s"),
                    'updated_at' => date("Y-m-d\TH:i:s"),
                    'updated_by' => userdata('id')
                );
                $this->tl_e10->insert_e10($insert_data);
            }
            $this->session->set_flashdata('pesan', 'Bulk import Ruangan berhasil!');
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    // --- IMPORT FORM P3 ---
    public function form_p3()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e12']);
                // Note: We don't empty E9 and E11 because they might contain other data,
                // but for a true replace we might clear them or just let them build up.
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            // Fetch the first active semester
            $semester = $this->db->order_by('id', 'DESC')->get($this->aliases['tabel_e8'])->row();
            $id_semester = $semester ? $semester->id : '08001';

            // Form P3 header is at row 5, data starts at row 6.
            // In $data, if 1-indexed, data might start at index 6.
            for ($i = 6; $i <= count($data); $i++) {
                if (!isset($data[$i])) continue;
                
                $kode_mk = trim($data[$i]['B'] ?? '');
                $nama_mk = trim($data[$i]['C'] ?? '');
                $sks = (int)($data[$i]['D'] ?? 0);
                $kelas_paralel = trim($data[$i]['E'] ?? '');
                $dosen = trim($data[$i]['F'] ?? '');

                if (empty($kode_mk) || empty($nama_mk)) continue;

                // 1. Check or Create Course (Tabel E11)
                $course_id = '';
                $course_q = $this->db->where($this->aliases['tabel_e11_field2'], $kode_mk)->get($this->aliases['tabel_e11']);
                if ($course_q->num_rows() > 0) {
                    $course_id = $course_q->row()->id;
                } else {
                    $course_id = $this->add_code('tabel_e11', 'id', 5, '11');
                    $is_lab = (stripos($nama_mk, 'Praktikum') !== false || stripos($nama_mk, 'Pemrograman') !== false || stripos($nama_mk, 'Komputer') !== false) ? 1 : 0;
                    $this->tl_e11->insert_e11([
                        'id' => $course_id,
                        $this->aliases['tabel_e11_field2'] => $kode_mk,
                        $this->aliases['tabel_e11_field3'] => $nama_mk,
                        $this->aliases['tabel_e11_field6'] => '15001', // Default Prodi
                        $this->aliases['tabel_e11_field7'] => '14001', // Default Jurusan
                        $this->aliases['tabel_e11_field4'] => $sks,
                        $this->aliases['tabel_e11_field5'] => $is_lab,
                        'created_at' => date("Y-m-d H:i:s"),
                        'updated_at' => date("Y-m-d H:i:s"),
                        'updated_by' => userdata('id')
                    ]);
                }

                // 2. Check or Create Lecturer (Tabel E9)
                        $lecturer_id = '';
                        if (!empty($dosen)) {
                            $lect_q = $this->db->where($this->aliases['tabel_e9_field3'], $dosen)->get($this->aliases['tabel_e9']);
                            if ($lect_q->num_rows() > 0) {
                                $lecturer_id = $lect_q->row()->id;
                            } else {
                                $lecturer_id = $this->add_code($this->aliases['tabel_e9'], 'id', 5, '09');
                                $dummy_nidn = 'NEW-' . time() . rand(100, 999);
                                $this->db->insert($this->aliases['tabel_e9'], [
                                    'id' => $lecturer_id,
                                    $this->aliases['tabel_e9_field2'] => $dummy_nidn,
                            $this->aliases['tabel_e9_field3'] => $dosen,
                            $this->aliases['tabel_e9_field4'] => strtolower(str_replace(' ', '', $dosen)) . '@uvers.ac.id',
                            $this->aliases['tabel_e9_field5'] => 40, // Default max allocations
                            'created_at' => date("Y-m-d H:i:s"),
                            'updated_at' => date("Y-m-d H:i:s"),
                            'updated_by' => userdata('id')
                        ]);
                    }
                }

                // 3. Create Course Offering (Tabel E12)
                if (!empty($course_id) && !empty($lecturer_id)) {
                    // Split sections if comma separated
                            $sections = array_map('trim', explode(',', $kelas_paralel));
                            foreach ($sections as $sec) {
                                if (empty($sec)) continue;
                                $sec = mb_substr($sec, 0, 10);
                                
                                $e12_id = $this->add_code($this->aliases['tabel_e12'], 'id', 5, '12');
                        $this->db->insert($this->aliases['tabel_e12'], [
                            'id' => $e12_id,
                            $this->aliases['tabel_e12_field2'] => $id_semester,
                            $this->aliases['tabel_e12_field3'] => $course_id,
                            $this->aliases['tabel_e12_field4'] => $lecturer_id,
                            $this->aliases['tabel_e12_field5'] => $sec,
                            $this->aliases['tabel_e12_field6'] => 40, // Default enrolled students
                            'created_at' => date("Y-m-d H:i:s"),
                            'updated_at' => date("Y-m-d H:i:s"),
                            'updated_by' => userdata('id')
                        ]);
                    }
                }
            }
            $this->session->set_flashdata('pesan', 'Form P3 berhasil di-import dan diterjemahkan!');
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    /**
     * Import Form P3 Excel as RAW data into e14_form_p3_raw.
     * No foreign key splitting — stores the Excel rows as-is.
     */
    public function form_p3_raw()
    {
        $this->declarew();
        $this->session_3();

        if (isset($_FILES['excel_file']['name'])) {
            $mode = $this->input->post('import_mode');
            if ($mode === 'replace') {
                $this->db->empty_table($this->aliases['tabel_e16']);
            }

            $path = $_FILES['excel_file']['tmp_name'];
            $data = $this->spreadsheet_lib->readExcel($path);

            // Auto-detect header row (scan first 10 rows for 'Kode MK')
            $header_row = null;
            $col_map = [];  // column letter => field name

            $known_headers = [
                'semester' => 'semester',
                'kode mk' => 'kode_mk',
                'mata kuliah' => 'mata_kuliah',
                'sks' => 'sks',
                'kelas paralel' => 'kelas_paralel',
                'dosen pengampu' => 'dosen_pengampu',
                'rps' => 'rps',
                'bahan ajar' => 'bahan_ajar',
                'buku referensi' => 'buku_referensi',
                'sarana prasarana' => 'sarana_prasarana',
                'keterangan tambahan' => 'keterangan_tambahan',
            ];

            for ($i = 1; $i <= min(10, count($data)); $i++) {
                if (!isset($data[$i])) continue;
                $matched = 0;
                $temp_map = [];

                foreach ($data[$i] as $col_letter => $cell_val) {
                    if (empty($cell_val)) continue;
                    // Normalize: lowercase, remove parenthesized content, trim
                    $norm = strtolower(trim(preg_replace('/\(.*?\)/', '', $cell_val)));
                    $norm = preg_replace('/\s+/', ' ', $norm);

                    foreach ($known_headers as $key => $field) {
                        if ($norm === $key || strpos($norm, $key) !== false || strpos($key, $norm) !== false) {
                            $temp_map[$col_letter] = $field;
                            $matched++;
                            break;
                        }
                    }
                }

                if ($matched >= 3) {
                    $header_row = $i;
                    $col_map = $temp_map;
                    break;
                }
            }

            if ($header_row === null) {
                $this->session->set_flashdata('pesan', 'Header Form P3 tidak ditemukan di Excel! Pastikan ada kolom Semester, Kode MK, Mata Kuliah, sks, dll.');
                redirect($_SERVER['HTTP_REFERER']);
                return;
            }

            // Generate batch ID
            $batch_id = 'p3_' . date('Ymd_His') . '_' . rand(100, 999);
            $count = 0;

            for ($i = $header_row + 1; $i <= count($data); $i++) {
                if (!isset($data[$i])) continue;

                $has_data = false;
                $row_data = [];

                foreach ($col_map as $col_letter => $field_name) {
                    $val = isset($data[$i][$col_letter]) ? trim($data[$i][$col_letter]) : '';
                    if (!empty($val)) $has_data = true;
                    $row_data[$field_name] = $val;
                }

                if (!$has_data) continue;

                $id = $this->add_code('tabel_e16', 'id', 5, '16');

                $insert_data = array(
                    'id'         => $id,
                    'batch_id'   => $batch_id,
                    'semester'   => $row_data['semester'] ?? '',
                    'kode_mk'    => $row_data['kode_mk'] ?? '',
                    'mata_kuliah' => $row_data['mata_kuliah'] ?? '',
                    'sks'        => $row_data['sks'] ?? '',
                    'kelas_paralel' => $row_data['kelas_paralel'] ?? '',
                    'dosen_pengampu' => $row_data['dosen_pengampu'] ?? '',
                    'rps'        => $row_data['rps'] ?? '',
                    'bahan_ajar' => $row_data['bahan_ajar'] ?? '',
                    'buku_referensi' => $row_data['buku_referensi'] ?? '',
                    'sarana_prasarana' => $row_data['sarana_prasarana'] ?? '',
                    'keterangan_tambahan' => $row_data['keterangan_tambahan'] ?? '',
                    'created_at' => date("Y-m-d H:i:s"),
                    'updated_at' => date("Y-m-d H:i:s"),
                    'updated_by' => userdata('id'),
                );

                $this->tl_e16->insert_e16($insert_data);
                $count++;
            }

            $this->session->set_flashdata('pesan', "Form P3 Raw berhasil di-import! ($count baris, Batch: $batch_id)");
        }
        redirect($_SERVER['HTTP_REFERER']);
    }

    // --- TEMPLATES ---
    public function template_dosen()
    {
        $headers = array('NIDN', 'Nama', 'Email', 'Max Allocations');
        $this->spreadsheet_lib->exportTemplateToBrowser($headers, 'Template_Dosen.xlsx');
    }

    public function template_matkul()
    {
        $headers = array('Code', 'Nama', 'ID Prodi', 'ID Jurusan', 'SKS', 'Lab (1/0)');
        $this->spreadsheet_lib->exportTemplateToBrowser($headers, 'Template_Matkul.xlsx');
    }

    public function template_jurusan()
    {
        $headers = array('Nama Jurusan');
        $this->spreadsheet_lib->exportTemplateToBrowser($headers, 'Template_Jurusan.xlsx');
    }

    public function template_prodi()
    {
        $headers = array('ID Jurusan', 'Nama Prodi');
        $this->spreadsheet_lib->exportTemplateToBrowser($headers, 'Template_Prodi.xlsx');
    }

    public function template_ruangan()
    {
        $headers = array('Kode Ruangan', 'Nama Ruangan', 'Kapasitas', 'Tipe Ruangan');
        $this->spreadsheet_lib->exportTemplateToBrowser($headers, 'Template_Ruangan.xlsx');
    }

    // --- EXPORTS ---
    public function export_dosen()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e9->get_all_e9();
        $fields = array($this->aliases['tabel_e9_field2'], $this->aliases['tabel_e9_field3'], $this->aliases['tabel_e9_field4'], $this->aliases['tabel_e9_field5']);
        $headers = array('NIDN', 'Nama', 'Email', 'Max Allocations');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Dosen.xlsx', $fields, $headers);
    }

    public function export_matkul()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e11->get_all_e11();
        $fields = array($this->aliases['tabel_e11_field2'], $this->aliases['tabel_e11_field3'], $this->aliases['tabel_e11_field6'], $this->aliases['tabel_e11_field7'], $this->aliases['tabel_e11_field4'], $this->aliases['tabel_e11_field5']);
        $headers = array('Code', 'Nama', 'ID Prodi', 'ID Jurusan', 'SKS', 'Lab');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Matkul.xlsx', $fields, $headers);
    }

    public function export_jurusan()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e14->get_all_e14();
        $fields = array($this->aliases['tabel_e14_field2']);
        $headers = array('Nama Jurusan');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Jurusan.xlsx', $fields, $headers);
    }

    public function export_prodi()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e15->get_all_e15();
        $fields = array($this->aliases['tabel_e15_field2'], $this->aliases['tabel_e15_field3']);
        $headers = array('ID Jurusan', 'Nama Prodi');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Prodi.xlsx', $fields, $headers);
    }

    public function export_ruangan()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e10->get_all_e10();
        $fields = array($this->aliases['tabel_e10_field2'], $this->aliases['tabel_e10_field3'], $this->aliases['tabel_e10_field5'], $this->aliases['tabel_e10_field6']);
        $headers = array('Kode Ruangan', 'Nama Ruangan', 'Kapasitas', 'Tipe Ruangan');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Ruangan.xlsx', $fields, $headers);
    }

    public function export_e12()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e12->get_all_e12_with_relations();
        $fields = array('semester_name', 'course_name', 'lecturer_name', $this->aliases['tabel_e12_field5'], $this->aliases['tabel_e12_field6']);
        $headers = array('Semester', 'Course', 'Lecturer', 'Section', 'Capacity');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Course_Offerings.xlsx', $fields, $headers);
    }

    public function export_e13()
    {
        $this->declarew();
        $this->session_all();
        $data = $this->tl_e13->get_all_e13_with_relations();
        $fields = array(
            'semester_name', 
            'course_name', 
            'lecturer_name', 
            'room_name', 
            $this->aliases['tabel_e13_field5'],
            $this->aliases['tabel_e13_field6']
        );
        $headers = array('Semester', 'Course', 'Lecturer', 'Room', 'Day of Week', 'Start Allocation');
        $this->spreadsheet_lib->exportToBrowser($data, 'Data_Schedule.xlsx', $fields, $headers);
    }
}
