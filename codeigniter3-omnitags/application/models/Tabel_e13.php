<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Tabel_e13 extends CI_Model
{
	public function get_all_e13()
	{
		$this->db->where('deleted_at', NULL);
		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e13']);
	}

	public function get_all_e13_with_relations($filter_semester = null)
	{
		$this->db->select('e13.*, e8.name as semester_name, e11.name as course_name, e15.name as course_prodi, e14.name as course_fakultas, e9.name as lecturer_name, e10.name as room_name');
		$this->db->from($this->aliases['tabel_e13'] . ' as e13');
		$this->db->join($this->aliases['tabel_e8'] . ' as e8', 'e13.id_semester = e8.id');
		$this->db->join($this->aliases['tabel_e12'] . ' as e12', 'e13.id_course_offering = e12.id');
		$this->db->join($this->aliases['tabel_e11'] . ' as e11', 'e12.id_course = e11.id');
		$this->db->join($this->aliases['tabel_e9'] . ' as e9', 'e12.id_lecturer = e9.id');
		$this->db->join($this->aliases['tabel_e10'] . ' as e10', 'e13.id_room = e10.id');
		$this->db->join($this->aliases['tabel_e15'] . ' as e15', 'e11.prodi = e15.id', 'left');
		$this->db->join($this->aliases['tabel_e14'] . ' as e14', 'e11.fakultas = e14.id', 'left');
		$this->db->where('e13.deleted_at', NULL);
		if ($filter_semester) {
			$this->db->where('e13.id_semester', $filter_semester);
		}
		return $this->db->get();
	}

	public function get_all_e13_archive()
	{
		$this->db->where('deleted_at IS NOT NULL');
		$this->db->order_by('id', 'DESC');
		return $this->db->get($this->aliases['tabel_e13']);
	}

	public function get_e13_by_field($fields, $params)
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
		return $this->db->get($this->aliases['tabel_e13']);
	}

	public function insert_e13($data)
	{
		return $this->db->insert($this->aliases['tabel_e13'], $data);
	}

	public function update_e13($data, $param1)
	{
		$this->db->where('id', $param1);
		return $this->db->update($this->aliases['tabel_e13'], $data);
	}

	public function delete_e13_by_field($fields, $params)
	{
		if (is_array($fields) && is_array($params)) {
			foreach ($fields as $key => $field) {
				$param = $params[$key];
				$this->db->where($this->aliases[$field], $param);
			}
		} else {
			$this->db->where($this->aliases[$fields], $params);
		}

		return $this->db->delete($this->aliases['tabel_e13']);
	}
}
