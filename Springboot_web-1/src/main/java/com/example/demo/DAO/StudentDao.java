 package com.example.demo.DAO;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.example.demo.entites.Student;
import com.example.demo.repo.StudentRepo;

import ch.qos.logback.core.model.Model;

@Repository
public class StudentDao {
	
   @Autowired
	public StudentRepo repo;
  public void saveDataDao( Student std) {
	  repo.save(std);
   }
  public Student checkSignIn(String email, String password) {
	 return repo.findByEmailAndPassword(email,password);
  }
	public List <Student> getAllStudentDao() {
		List <Student> stud_list = (List<Student>) repo.findAll();
		
				return stud_list;
	}
	
	public Student getStudentDao(int sid) {
		 Student std = repo.findById(sid).get();
		 return std; 
		 
	}
	public Student studentEditDao(int sid, Student std) {
		Optional<Student> result =  repo.findById(sid);
		if(result.isPresent()) {
			return repo.save(std);
		}
	    // Make sure the student object has the correct ID so JPA updates instead of inserting
	   
	    return null;
	}
	public Student findByEmailDao(String email) {
	    return repo.findByEmail(email); 
	}
}
