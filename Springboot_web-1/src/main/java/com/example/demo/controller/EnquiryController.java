package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.DAO.EnquiryDao;
import com.example.demo.DAO.StudentDao;
import com.example.demo.entites.Enquiry;
import com.example.demo.entites.Student;


@Controller
public class EnquiryController {
	@Autowired
	StudentDao stdDao;
	@Autowired
	EnquiryDao enqDao;
	
	
	
	
	@RequestMapping("/EnquiryFrom")
public String enquiryFrom(@RequestParam("sid") int sid , Model model) {
		Student std = stdDao.getStudentDao(sid);
		model.addAttribute("std" , std);
	return  "Student/Enquiry";
	
}
	@PostMapping("/saveEnquiryData")
	public String saveEnquiryData(Enquiry enq,
	                              @RequestParam("sid") int sid,
	                              Model model) {
	    // 1. Fetch the Student object using sid
	    Student std = stdDao.getStudentDao(sid);

	    // 2. Attach the Student object to Enquiry (sets the 'sid' foreign key)
	    enq.setStudent(std);

	    // 3. Save the enquiry
	    enqDao.saveEnquiryDataDao(enq);

	    // 4. Pass 'std' back so ${std.sid} stays populated on Enquiry.jsp
	    model.addAttribute("std", std);
	    model.addAttribute("msg", "Enquiry saved successfully.");

	    return "Student/Enquiry";}
	@RequestMapping("/MyEnquiry")
	public String myEnquiry(@RequestParam("sid") int sid, Model model) {
		List<Enquiry> enq_list = enqDao.myEnquiryDao(sid);
		
		model.addAttribute("enq_list", enq_list);
		return"Student/MyEnquiry";
	}

	
	//Student+ enquiry
	@RequestMapping("/ViewAllEnquiry")
	public String viewAllEnquiry(Model model) {
		List<Enquiry> enqlist = enqDao.AllEnqiryDao();
		model.addAttribute("enqlist",enqlist);
		return"Admin/ViewAllEnquiry";
		
	}
	
	@RequestMapping("/SetRemark")
	public String setRemark(@RequestParam("eid")int eid ,Model model) {
		Enquiry enq = enqDao.getEnquiry(eid);
		model .addAttribute("enq",enq);
		
		return"Admin/SetRemark";
	}
	
	@PostMapping("/setRemarkSucsses")
	public String setRemarkSucsses(@RequestParam("eid")int eid , Enquiry enq , Model model) {
	Enquiry result=	enqDao.setREmarkSuccsessDao(eid, enq);
	//model.addAttribute(null, result)
	
	return "Admin/setRemark";
	
	}
		
}

