<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e16 extends CI_Model
{
    public function get_all_e16()
    {
        $this->db->where('deleted_at', NULL);
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e16']);
    }

    public function get_all_e16_archive()
    {
        $this->db->where('deleted_at IS NOT NULL');
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e16']);
    }

    public function get_e16_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e16']);
    }

    public function get_e16_by_batch($batch_id)
    {
        $this->db->where('batch_id', $batch_id);
        $this->db->where('deleted_at', NULL);
        $this->db->order_by('id', 'ASC');
        return $this->db->get($this->aliases['tabel_e16']);
    }

    public function get_batches()
    {
        $this->db->select('batch_id, MIN(created_at) as imported_at, COUNT(*) as row_count');
        $this->db->where('deleted_at', NULL);
        $this->db->group_by('batch_id');
        $this->db->order_by('MIN(created_at)', 'DESC');
        return $this->db->get($this->aliases['tabel_e16']);
    }

    public function insert_e16($data)
    {
        return $this->db->insert($this->aliases['tabel_e16'], $data);
    }

    public function update_e16($data, $param1)
    {
        $this->db->where('id', $param1);
        return $this->db->update($this->aliases['tabel_e16'], $data);
    }

    public function delete_e16_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        return $this->db->delete($this->aliases['tabel_e16']);
    }
}
