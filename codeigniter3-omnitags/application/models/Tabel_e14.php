<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e14 extends CI_Model
{
    public function get_all_e14()
    {
        $this->db->where('deleted_at', NULL);
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e14']);
    }

    public function get_all_e14_archive()
    {
        $this->db->where('deleted_at IS NOT NULL');
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e14']);
    }

    public function get_e14_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e14']);
    }

    public function get_e14_by_field_archive($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        $this->db->where('deleted_at IS NOT NULL');
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e14']);
    }

    public function insert_e14($data)
    {
        return $this->db->insert($this->aliases['tabel_e14'], $data);
    }

    public function update_e14($data, $param1)
    {
        $this->db->where('id', $param1);
        return $this->db->update($this->aliases['tabel_e14'], $data);
    }

    public function delete_e14_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        return $this->db->delete($this->aliases['tabel_e14']);
    }
}
