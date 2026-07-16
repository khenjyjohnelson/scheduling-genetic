<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e11 extends CI_Model
{
	public function get_all_e11()
	{
		$this->db->where('deleted_at', NULL);
		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e11']);
	}

	public function get_all_e11_with_relations()
	{
		$this->db->select('e11.*, e15.name as prodi_name, e14.name as jurusan_name');
		$this->db->from($this->aliases['tabel_e11'] . ' as e11');
		$this->db->join($this->aliases['tabel_e15'] . ' as e15', 'e11.' . $this->aliases['tabel_e11_field6'] . ' = e15.id', 'left');
		$this->db->join($this->aliases['tabel_e14'] . ' as e14', 'e11.' . $this->aliases['tabel_e11_field7'] . ' = e14.id', 'left');
		$this->db->where('e11.deleted_at', NULL);
		$this->db->order_by('e11.id', 'DESC');
		return $this->db->get();
	}

	public function get_all_e11_archive()
	{
		$this->db->where('deleted_at IS NOT NULL');
		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e11']);
	}

	public function get_e11_by_field($fields, $params)
	{
		if (is_array($fields) && is_array($params)) {
			foreach ($fields as $key => $field) {
				$param = $params[$key];
				$this->db->where($this->aliases[$field], $param);
			}
		} else {
			$this->db->where($this->aliases[$fields], $params);
		}

		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e11']);
	}

	public function insert_e11($data)
	{
		return $this->db->insert($this->aliases['tabel_e11'], $data);
	}

	public function update_e11($data, $param1)
	{
		$this->db->where('id', $param1);
		return $this->db->update($this->aliases['tabel_e11'], $data);
	}

	public function delete_e11_by_field($fields, $params)
	{
		if (is_array($fields) && is_array($params)) {
			foreach ($fields as $key => $field) {
				$param = $params[$key];
				$this->db->where($this->aliases[$field], $param);
			}
		} else {
			$this->db->where($this->aliases[$fields], $params);
		}

		return $this->db->delete($this->aliases['tabel_e11']);
	}
}
