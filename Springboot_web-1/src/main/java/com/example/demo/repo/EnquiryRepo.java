package com.example.demo.repo;

import java.util.List;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;

import com.example.demo.entites.Enquiry;

public interface EnquiryRepo extends CrudRepository<Enquiry, Integer> {
	
	@Query(value = "select * from Enquiry where sid =:sid", nativeQuery = true)
	List<Enquiry> myEnquiryRepo(@Param("sid")int sid );

}
