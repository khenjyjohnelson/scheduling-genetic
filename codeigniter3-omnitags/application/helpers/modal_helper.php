<?php
defined('BASEPATH') or exit('No direct script access allowed');

if (!function_exists('modal_header')) {
    /**
     * Generates a modal header with title and subtitle
     *
     * @param string $title
     * @param string $subtitle
     * @return string
     */
    function modal_header($title, $subtitle)
    {
        $title = xss_clean($title);
        $subtitle = xss_clean($subtitle);
        
        return <<<HTML
        <div class="modal-header">
            <h5 class="modal-title">{$title} {$subtitle}</h5>

            <button class="close" data-dismiss="modal">
            <span>&times;</span>
            </button>
        </div>
        HTML;
    }
}

if (!function_exists('modal_header_id')) {
    /**
     * Generates a modal header with title and subtitle including ID
     *
     * @param string $title
     * @param string $subtitle
     * @return string
     */
    function modal_header_id($title, $subtitle)
    {
        $title = xss_clean($title);
        $subtitle = xss_clean($subtitle);
        
        return <<<HTML
        <div class="modal-header">
            <h5 class="modal-title">{$title}</h5>
            <!-- <h5 class="modal-title">{$title} <span style="white-space: nowrap;">(ID = {$subtitle})</span></h5> -->

            <button class="close" data-dismiss="modal">
            <span>&times;</span>
            </button>
        </div>
        HTML;
    }
}

if (!function_exists('modal_file')) {
    /**
     * Generates a modal file input field
     *
     * @param string $tabel_class
     * @param string $field
     * @param string $value
     * @return string
     */
    function modal_file($tabel_class, $field, $value)
    {
        // Get CodeIgniter instance
        $CI =& get_instance();
        // Fetch the view variables
        $data = $CI->load->get_vars();

        $alias = $data[$field . '_alias'];
        
        return <<<HTML
        <div class="form-group">
            <label>{$alias}</label>
        </div>
        <div class="form-group">
            <img src="img/{$tabel_class}/{$value}" width="450">
        </div>
        HTML;
    }
}

if (!function_exists('modal_import')) {
    function modal_import($target_url, $title = 'Bulk Import')
    {
        $url = site_url($target_url);
        $template_url_segment = str_replace('ImportController/', 'ImportController/template_', $target_url);
        $template_url = site_url($template_url_segment);
        return <<<HTML
        <div id="import" class="modal fade">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title"><i class="fas fa-file-import mr-2"></i>{$title}</h5>
                        <button class="close" data-dismiss="modal"><span>&times;</span></button>
                    </div>
                    <form action="{$url}" method="post" enctype="multipart/form-data">
                        <div class="modal-body">
                            <div class="alert alert-info small">
                                <i class="fas fa-info-circle mr-1"></i> Pastikan file Excel (.xlsx) memiliki kolom yang sesuai dengan urutan data.
                            </div>
                            <div class="form-group">
                                <label>Pilih File Excel</label>
                                <input type="file" name="excel_file" class="form-control-file" required accept=".xlsx, .xls">
                            </div>
                            <div class="form-group mt-3">
                                <label>Mode Import</label>
                                <div class="custom-control custom-radio">
                                    <input type="radio" id="import_append" name="import_mode" class="custom-control-input" value="append" checked>
                                    <label class="custom-control-label" for="import_append">Append (Tambahkan ke data yang ada)</label>
                                </div>
                                <div class="custom-control custom-radio">
                                    <input type="radio" id="import_replace" name="import_mode" class="custom-control-input" value="replace">
                                    <label class="custom-control-label" for="import_replace">Replace (Ganti seluruh data saat ini)</label>
                                </div>
                            </div>
                            <div class="form-group mt-3">
                                <a href="{$template_url}" class="btn btn-outline-info btn-sm">
                                    <i class="fas fa-download mr-1"></i> Download Template Excel
                                </a>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="submit" class="btn btn-success">Upload & Import</button>
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        HTML;
    }
}