package com.example.SpringMVC.service;

import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import com.example.SpringMVC.Repository.EmployeeRepository;
import com.example.SpringMVC.entity.Employee;

@Service
public class EmployeeService {
	
	private final EmployeeRepository eRepository;
	
	public EmployeeService (EmployeeRepository eRepository) {
		this.eRepository=eRepository;
	}
	
	public Employee save(Employee employee) {
		return this.eRepository.save(employee);
	}
	
	public Optional<Employee> getById(Long id) {
		return this.eRepository.findById(id);
	}
	
	public List<Employee> getAll(){
		return this.eRepository.findAll();	
	}
	
	public void deleteById(Long id) {
		this.eRepository.deleteById(id);
	}
	
	public Employee updateById(Long id, Employee employee) {
		Employee employee2 = eRepository.findById(id).orElseThrow(() -> new RuntimeException("Not found"));
		
		if(employee.getName() != null) {
			employee2.setName(employee.getName());
		}
		if(employee.getEmail() != null) {
			employee2.setEmail(employee.getEmail());
		}
		if(employee.getDepartment() != null) {
			employee2.setDepartment(employee.getDepartment());
		}
		
		return eRepository.save(employee2);
	}

}
