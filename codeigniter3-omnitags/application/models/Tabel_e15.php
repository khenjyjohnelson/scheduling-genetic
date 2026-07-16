<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e15 extends CI_Model
{
    public function get_all_e15()
    {
        $this->db->where('deleted_at', NULL);
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e15']);
    }

    public function get_all_e15_with_relations()
    {
        $this->db->select('e15.*, e14.name as jurusan_name');
        $this->db->from($this->aliases['tabel_e15'] . ' as e15');
        $this->db->join($this->aliases['tabel_e14'] . ' as e14', 'e15.id_jurusan = e14.id');
        $this->db->where('e15.deleted_at', NULL);
        $this->db->order_by('e15.id', 'DESC');
        return $this->db->get();
    }

    public function get_all_e15_archive()
    {
        $this->db->where('deleted_at IS NOT NULL');
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e15']);
    }

    public function get_e15_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        $this->db->order_by('id', 'DESC');
        return $this->db->get($this->aliases['tabel_e15']);
    }

    public function get_e15_by_field_archive($fields, $params)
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
        return $this->db->get($this->aliases['tabel_e15']);
    }

    public function insert_e15($data)
    {
        return $this->db->insert($this->aliases['tabel_e15'], $data);
    }

    public function update_e15($data, $param1)
    {
        $this->db->where('id', $param1);
        return $this->db->update($this->aliases['tabel_e15'], $data);
    }

    public function delete_e15_by_field($fields, $params)
    {
        if (is_array($fields) && is_array($params)) {
            foreach ($fields as $key => $field) {
                $this->db->where($this->aliases[$field], $params[$key]);
            }
        } else {
            $this->db->where($this->aliases[$fields], $params);
        }
        return $this->db->delete($this->aliases['tabel_e15']);
    }
}
