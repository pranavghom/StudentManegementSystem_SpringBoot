package com.example.demo.entites;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

@Entity
public class Enquiry {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	int eid;
	
	
	String message;
	String remark;
	String edate;
@ManyToOne
@JoinColumn(name="sid")
private Student student;

	
	
	
	public Student getStudent() {
	return student;
}


public void setStudent(Student student) {
	this.student = student;
}


	public Enquiry(int eid, String message, String remark, String edate) {
		super();
		this.eid = eid;
		
		this.message = message;
		this.remark = remark;
		this.edate = edate;
		
		
	}


	public String getRemark() {
		return remark;
	}


	public void setRemark(String remark) {
		this.remark = remark;
	}


	public Enquiry() {
		super();
		// TODO Auto-generated constructor stub
	}


	public int getEid() {
		return eid;
	}


	public void setEid(int eid) {
		this.eid = eid;
	}


	




	public String getMessage() {
		return message;
	}


	public void setMessage(String message) {
		this.message = message;
	}


	public String getEdate() {
		return edate;
	}


	public void setEdate(String edate) {
		this.edate = edate;
	}
	
	

}
