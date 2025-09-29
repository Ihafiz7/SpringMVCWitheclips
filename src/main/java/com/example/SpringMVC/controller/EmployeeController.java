package com.example.SpringMVC.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.SpringMVC.entity.Employee;
import com.example.SpringMVC.service.EmployeeService;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;


@Controller
@RequestMapping("/employees")
public class EmployeeController {
	private final EmployeeService service;

	public EmployeeController(EmployeeService service) {
		this.service = service;
	}

	 @GetMapping
	    public String list(Model model) {
		 List<Employee> employeeList = service.getAll(); 
		    model.addAttribute("employees", employeeList);
	        return "employee-list";
	    }

	    
	    @GetMapping("/new")
	    public String createForm(Model model) {
	        model.addAttribute("employee", new Employee());
	        return "employee-form";
	    }

	    @PostMapping
	    public String save(@ModelAttribute("employee") Employee emp,
	                       @RequestParam("dobStr") String dobStr) {
	    	if (dobStr != null && !dobStr.isBlank()) {
	            emp.setDob(
	                java.time.LocalDate.parse(dobStr)
	                    .atStartOfDay(java.time.ZoneId.systemDefault())
	                    .toInstant()
	            );
	        }
	        service.save(emp);
	        return "redirect:/employees";
	    }

//	    @GetMapping("/edit/{id}")
//	    public String editForm(@PathVariable Long id, Model model) {
//	        model.addAttribute("employee", service.getById(id));
//	        return "employee-form";
//	    }
	    @GetMapping("/edit/{id}")
	    public String editForm(@PathVariable Long id, Model model) {
	        Optional<Employee> optionalEmp = service.getById(id);
	        if (optionalEmp.isPresent()) {
	            model.addAttribute("employee", optionalEmp.get());
	            return "employee-form";
	        } else {
	            return "redirect:/employees"; 
	        }
	    }

	    @GetMapping("/delete/{id}")
	    public String delete(@PathVariable Long id) {
	        service.deleteById(id);
	        return "redirect:/employees";
	    }
}
