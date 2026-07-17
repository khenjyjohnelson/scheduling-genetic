<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Spreadsheet_lib {

    private $fastapi_url = 'http://127.0.0.1:5001/api/excel/generic';

    public function __construct() {
        // Flask Backend will handle Excel Import/Export
        // No need to load PhpSpreadsheet
    }

    public function readExcel($file_path) {
        $ch = curl_init();
        $cfile = new CURLFile($file_path, 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', basename($file_path));
        $data = array('file' => $cfile);
        
        curl_setopt($ch, CURLOPT_URL, $this->fastapi_url . '/import');
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        
        $response = curl_exec($ch);
        
        if (curl_errno($ch)) {
            $error_msg = curl_error($ch);
            $CI =& get_instance();
            $CI->load->library('session');
            $CI->load->helper('url');
            $CI->session->set_flashdata('pesan', '<div class="alert alert-danger" role="alert">Import failed: Flask backend is offline (' . $error_msg . ')</div>');
            redirect(isset($_SERVER['HTTP_REFERER']) ? $_SERVER['HTTP_REFERER'] : base_url());
            exit;
        }
        
        $result = json_decode($response, true);
        return $result;
    }

    public function exportData($data, $filename, $fields = array(), $aliases = array()) {
        $export_data = $this->prepareExportData($data, $fields, $aliases);
        $binary_excel = $this->callExportAPI($export_data);
        file_put_contents($filename, $binary_excel);
    }

    public function exportToBrowser($data, $filename, $fields = array(), $aliases = array()) {
        $export_data = $this->prepareExportData($data, $fields, $aliases);
        $binary_excel = $this->callExportAPI($export_data);
        
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment;filename="' . $filename . '"');
        header('Cache-Control: max-age=0');
        
        echo $binary_excel;
        exit;
    }

    public function exportTemplateToBrowser($headers, $filename) {
        $export_data = array($headers);
        $binary_excel = $this->callExportAPI($export_data);
        
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment;filename="' . $filename . '"');
        header('Cache-Control: max-age=0');
        
        echo $binary_excel;
        exit;
    }
    
    private function prepareExportData($data, $fields, $aliases) {
        $export_data = array();
        
        // Add headers dynamically
        $headers = array('No');
        foreach ($fields as $index => $field) {
            $headers[] = isset($aliases[$index]) ? $aliases[$index] : $field;
        }
        $export_data[] = $headers;
        
        // Add data
        $no = 1;
        foreach ($data->result() as $d) {
            $row_data = array($no++);
            foreach ($fields as $field) {
                $row_data[] = isset($d->$field) ? $d->$field : '';
            }
            $export_data[] = $row_data;
        }
        
        return $export_data;
    }
    
    private function callExportAPI($export_data) {
        $ch = curl_init();
        
        curl_setopt($ch, CURLOPT_URL, $this->fastapi_url . '/export');
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($export_data));
        curl_setopt($ch, CURLOPT_HTTPHEADER, array('Content-Type: application/json'));
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        
        $response = curl_exec($ch);
        
        if (curl_errno($ch)) {
            $error_msg = curl_error($ch);
            $CI =& get_instance();
            $CI->load->library('session');
            $CI->load->helper('url');
            $CI->session->set_flashdata('pesan', '<div class="alert alert-danger" role="alert">Export failed: Flask backend is offline (' . $error_msg . ')</div>');
            redirect(isset($_SERVER['HTTP_REFERER']) ? $_SERVER['HTTP_REFERER'] : base_url());
            exit;
        }
        
        return $response;
    }
}
