<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e12 extends CI_Model
{
	public function get_all_e12()
	{
		$this->db->where('deleted_at', NULL);
		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e12']);
	}

	public function get_all_e12_with_relations()
	{
		$this->db->select('e12.*, e8.name as semester_name, e11.name as course_name, e9.name as lecturer_name');
		$this->db->from($this->aliases['tabel_e12'] . ' as e12');
		$this->db->join($this->aliases['tabel_e8'] . ' as e8', 'e12.id_semester = e8.id', 'left');
		$this->db->join($this->aliases['tabel_e11'] . ' as e11', 'e12.id_course = e11.id', 'left');
		$this->db->join($this->aliases['tabel_e9'] . ' as e9', 'e12.id_lecturer = e9.id', 'left');
		$this->db->where('e12.deleted_at', NULL);
		$this->db->order_by('e12.id', 'DESC');
		return $this->db->get();
	}

	public function get_all_e12_archive()
	{
		$this->db->where('deleted_at IS NOT NULL');
		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e12']);
	}

	public function get_e12_by_field($fields, $params)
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
		return $this->db->get($this->aliases['tabel_e12']);
	}

	public function insert_e12($data)
	{
		return $this->db->insert($this->aliases['tabel_e12'], $data);
	}

	public function update_e12($data, $param1)
	{
		$this->db->where('id', $param1);
		return $this->db->update($this->aliases['tabel_e12'], $data);
	}

	public function delete_e12_by_field($fields, $params)
	{
		if (is_array($fields) && is_array($params)) {
			foreach ($fields as $key => $field) {
				$param = $params[$key];
				$this->db->where($this->aliases[$field], $param);
			}
		} else {
			$this->db->where($this->aliases[$fields], $params);
		}

		return $this->db->delete($this->aliases['tabel_e12']);
	}
}
