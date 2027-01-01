	package com.example.demo.DAO;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.ui.Model;

import com.example.demo.entites.Enquiry;
import com.example.demo.repo.EnquiryRepo;

@Repository	
public class EnquiryDao {
	@Autowired
	EnquiryRepo enqRepo;
	
	public void saveEnquiryDataDao(Enquiry enq) {
		enqRepo.save(enq);
		
		
		System.out.print("Enquiry Dao class"+enqRepo.save(enq));
	}

	public List<Enquiry> myEnquiryDao(int sid){
		
	//List<Enquiry> enq_list = (List<Enquiry>)enqRepo.findAll();
		List<Enquiry> enq_list =enqRepo.myEnquiryRepo(sid);
		System.out.println(enq_list);
	return enq_list;
	
		
	}
	public List<Enquiry> AllEnqiryDao(){
		List<Enquiry> enqlist = (List<Enquiry>) enqRepo.findAll();
		return enqlist;
		
		
	}
	
	public Enquiry getEnquiry(int eid) {
		Enquiry enq = enqRepo.findById(eid).get();
		
		
		
		return enq;
		
	}
	public Enquiry setREmarkSuccsessDao(int eid , Enquiry enq ) {
		Optional<Enquiry> result = enqRepo.findById(eid);
		if(result.isPresent()) {
			return enqRepo.save(enq);
		}
		
		return null;
		
		
	}
	
	
}
