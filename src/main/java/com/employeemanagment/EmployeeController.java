package com.employeemanagment;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class EmployeeController {
	@Autowired
	EmployeeDAO empDAO;

	@RequestMapping(value={"/","/index"},method=RequestMethod.GET)
	String home(Model model) {
		List<Employee> list=empDAO.getListOfEmployees();
		model.addAttribute("listOfEmployees",list);
		return "index";
	}

	@GetMapping("/addEmployeeForm")
	String employeeForm(Model model) {
		model.addAttribute("employee",new Employee());
		return "addEmployee";
	}

	@RequestMapping(value = "/addEmployee", method = RequestMethod.POST)
	String addEmployee(@ModelAttribute Employee employee) {
		
		int n = empDAO.insertEmployee(employee);

		return "redirect:/index";   
	}
	@RequestMapping("/deleteEmployee/{id}")
	String deleteEmployee(@PathVariable("id") Integer id) {
		
		 empDAO.deleteEmployee(id);

		return "redirect:/index";   
	}
	
	@GetMapping("/editEmployee/{id}")
	String editEmployeeForm(@PathVariable("id") Integer id, Model model) {

	    Employee emp = empDAO.getEmployeeById(id);

	    model.addAttribute("employee", emp);

	    return "edit-form";
	}
	
	@RequestMapping(value="/editEmployee/update",method=RequestMethod.POST)
	String updateEmployee(@ModelAttribute("employee") Employee employee) {
		empDAO.updateEmployee(employee);
		return "redirect:/index";  
	}
	
}
