package com.example.demo.entites;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;



@Entity
public class Student {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	Integer sid;
	String name;
	String gender;
	String dob;
	String phoneNo;
	String course;
	String address;
	String email;
	String password;
	String status;
    String otp;
    java.time.LocalDateTime otpExpiry;
    boolean verified = false;
	
	public Student() {
		
	}
	
	public Student(int sid, String name, String gender, String dob, String phoneNo, String course, String address,
			String email, String password,String status ) {
		super();
		this.sid = sid;
		this.name = name;
		this.gender = gender;
		this.dob = dob;
		this.phoneNo = phoneNo;
		this.course = course;
		this.address = address;
		this.email = email;
		this.password = password;
		this.status= status;
	}

	public String getOtp() {
		return otp;
	}

	public void setOtp(String otp) {
		this.otp = otp;
	}

	public java.time.LocalDateTime getOtpExpiry() {
		return otpExpiry;
	}

	public void setOtpExpiry(java.time.LocalDateTime otpExpiry) {
		this.otpExpiry = otpExpiry;
	}

	public boolean isVerified() {
		return verified;
	}

	public void setVerified(boolean verified) {
		this.verified = verified;
	}

	public void setSid(Integer sid) {
		this.sid = sid;
	}

	public int getSid() {
		return sid;
	}

	public void setSid(int sid) {
		this.sid = sid;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public String getPhoneNo() {
		return phoneNo;
	}

	public void setPhoneNo(String phoneNo) {
		this.phoneNo = phoneNo;
	}

	public String getCourse() {
		return course;
	}

	public void setCourse(String course) {
		this.course = course;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	
	
	

}
