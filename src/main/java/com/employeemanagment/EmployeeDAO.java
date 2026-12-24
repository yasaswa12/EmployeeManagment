package com.employeemanagment;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class EmployeeDAO {
	JdbcTemplate jdbcTemplate;

	@Autowired
	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	int insertEmployee(Employee employee) {

		String sql = "INSERT INTO employee (name, email, salary, department, designation) VALUES ('"
				+ employee.getName() + "','" + employee.getEmail() + "'," + employee.getSalary() + ",'"
				+ employee.getDepartment() + "','" + employee.getDesignation() + "')";
		return jdbcTemplate.update(sql);
	}

	public List<Employee> getListOfEmployees() {
		String sql = "select * from employee";

		return jdbcTemplate.query(sql, new RowMapperImpl());
	}

	public void deleteEmployee(Integer id) {
		String sql = "delete from employee where id='" + id + "'";

		jdbcTemplate.update(sql);
	}

	public Employee getEmployeeById(Integer id) {
		String sql = "select * from employee where id='" + id + "'";

		return jdbcTemplate.queryForObject(sql, new RowMapperImpl());
	}

	public int updateEmployee(Employee emp) {

		String sql = "UPDATE employee SET name=?, email=?, salary=?, department=?, designation=? WHERE id=?";

		return jdbcTemplate.update(sql, emp.getName(), emp.getEmail(), emp.getSalary(), emp.getDepartment(),
				emp.getDesignation(), emp.getId());
	}
}
