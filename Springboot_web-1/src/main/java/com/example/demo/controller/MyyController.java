package com.example.demo.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.demo.DAO.StudentDao;
import com.example.demo.entites.Student;
import com.example.demo.service.EmailService;

@Controller
public class MyyController {
	
	@Autowired 
	private EmailService emailService;
	
	
	
	@Autowired 
	public StudentDao stdDao;
	@RequestMapping("home")
	public String Home() {
		return "Home";
	}
	
	@RequestMapping("login")
	public String login() {
		return "login";
	}
	
	
	@RequestMapping("signup")
	public String signup(Model model ) {
		model.addAttribute("std",new Student());
		return "Signup";
	}
	
	
	@PostMapping("/saveData")
	public String saveData(Student std, Model model) {
	    // Step 1: Generate a 6-digit OTP
	    String otp = emailService.generateOtp();
	    System.out.println(otp);

	    // Step 2: Set OTP, expiry time (5 minutes), and unverified status
	    std.setOtp(otp);
	    std.setOtpExpiry(java.time.LocalDateTime.now().plusMinutes(5));
	    std.setVerified(true);

	    // Step 3: Save student data to the database
	    stdDao.saveDataDao(std);

	    // Step 4: Send verification OTP via email
	    emailService.sendOtpEmail(std.getEmail(), otp, "Account Verification - OTP");

	    // Step 5: Redirect to OTP verification page
	    model.addAttribute("email", std.getEmail());
	    model.addAttribute("msg", "A 6-digit OTP has been sent to your email address.");
	    return "verification/VerifyOtp";
	}
	
	
	@PostMapping("/verifyOtp")
	public String verifyOtp(@RequestParam("email") String email,
	                        @RequestParam("otp") String otp,
	                        Model model) {
	    Student std = stdDao.findByEmailDao(email);

	    // Validate student existence and OTP match
	    if (std != null && std.getOtp() != null && std.getOtp().equals(otp)) {
	        // Check if the OTP is still valid (not expired)
	        if (java.time.LocalDateTime.now().isBefore(std.getOtpExpiry())) {
	            std.setVerified(true);
	            std.setOtp(null);        // Clear OTP after successful verification
	            std.setOtpExpiry(null);
	            stdDao.saveDataDao(std);

	            model.addAttribute("msg", "Email verified successfully. You can now log in.");
	            return "login";
	        } else {
	            model.addAttribute("email", email);
	            model.addAttribute("error", "OTP has expired. Please try again.");
	            return "VerifyOtp";
	        }
	    } else {
	        model.addAttribute("email", email);
	        model.addAttribute("error", "Invalid OTP. Please enter the correct code.");
	        return "verification/VerifyOtp";
	    }
	}
	// Resend a new 6-digit OTP to the user's email
	@GetMapping("/resendOtp")
	public String resendOtp(@RequestParam("email") String email, Model model) {
	    Student std = stdDao.findByEmailDao(email);

	    if (std == null) {
	        model.addAttribute("error", "No account found with this email address.");
	        return "Signup";
	    }

	    // Generate a new 6-digit OTP and reset the 5-minute expiry timer
	    String newOtp = emailService.generateOtp();
	    std.setOtp(newOtp);
	    std.setOtpExpiry(java.time.LocalDateTime.now().plusMinutes(5));
	    stdDao.saveDataDao(std);

	    // Send the new OTP email
	    emailService.sendOtpEmail(std.getEmail(), newOtp, "Account Verification - New OTP");

	    // Pass email and fresh timer back to VerifyOtp.jsp
	    model.addAttribute("email", email);
	    model.addAttribute("remainingSeconds", 300);
	    model.addAttribute("msg", "A new OTP has been sent to your email address.");
	    return "VerifyOtp";
	}
	
	
	@GetMapping("checkSignIn")
	public String checkSignIn(String email, String password, Model model) {
	    Student std = stdDao.checkSignIn(email, password);
	    if (std != null) {
	        // Check if email is verified via OTP
	        if (!std.isVerified()) {
	            model.addAttribute("errorMas", "Your email is not verified. Please complete OTP verification.");
	            return "login";
	        }
	        model.addAttribute("std", std);
	        return "Student/StudentHome";
	    } else {
	        model.addAttribute("errorMas", "Invalid Email or Password.");
	        return "login";
	    }
	}
	
	// Step 1: Open Forgot Password Page
	@GetMapping("/forgotPassword")
	public String showForgotPasswordPage() {
	    return "verification/ForgotPassword";
	}

	// Step 2: Send OTP to registered Email
	@PostMapping("/sendResetOtp")
	public String sendResetOtp(@RequestParam("email") String email, Model model) {
	    Student std = stdDao.findByEmailDao(email);

	    if (std == null) {
	        model.addAttribute("error", "No account found with this email address.");
	        return "ForgotPassword";
	    }

	    // Generate 6-digit OTP and set 5-minute expiry
	    String otp = emailService.generateOtp();
	    std.setOtp(otp);
	    std.setOtpExpiry(java.time.LocalDateTime.now().plusMinutes(5));
	    stdDao.saveDataDao(std);

	    // Send OTP via email
	    emailService.sendOtpEmail(std.getEmail(), otp, "Password Reset - OTP");

	    model.addAttribute("email", email);
	    model.addAttribute("msg", "A 6-digit OTP has been sent to your registered email.");
	    return "verification/ResetPassword";
	}

	// Step 3: Verify OTP and Update Password
	@PostMapping("/resetPassword")
	public String resetPassword(@RequestParam("email") String email,
	                            @RequestParam("otp") String otp,
	                            @RequestParam("newPassword") String newPassword,
	                            Model model) {
	    Student std = stdDao.findByEmailDao(email);

	    if (std != null && std.getOtp() != null && std.getOtp().equals(otp)) {
	        if (java.time.LocalDateTime.now().isBefore(std.getOtpExpiry())) {
	            std.setPassword(newPassword); // Update password
	            std.setOtp(null);             // Clear OTP after use
	            std.setOtpExpiry(null);
	            std.setVerified(true);
	            stdDao.saveDataDao(std);

	            model.addAttribute("msg", "Password reset successfully. Please log in with your new password.");
	            return "login";
	        } else {
	            model.addAttribute("email", email);
	            model.addAttribute("error", "OTP has expired. Please request a new OTP.");
	            return "verification/ResetPassword";
	        }
	    } else {
	        model.addAttribute("email", email);
	        model.addAttribute("error", "Invalid OTP. Please enter the correct code.");
	        return "verification/ResetPassword";
	    }
	}
	@GetMapping("checkSignInAdmin")
	public String checkSignInAdmin(String email,String password,Model model)
	{
		if(email.equals("admin@gmail.com")&& password.equals("super")) {
			return "Admin/AdminHome";
		}
		
			else {
				model.addAttribute("errorMas","Invalid Email or Password");
				return"login";
				
			}
		
	}
	
	@ResponseBody
	@RequestMapping("/viewAllStudentsData")
		public List <Student> getallStudents(Model model) {
		List<Student> stud_list = stdDao.getAllStudentDao();
		model.addAttribute("stud_list",stud_list);
		return stud_list;
		
	}
	
//	@ResponseBody
	@RequestMapping("/viewAllStudentsPage")
		public String getallStudentsPage(Model model) {
		List<Student> stud_list = stdDao.getAllStudentDao();
		model.addAttribute("stud_list",stud_list);
		return "Admin/StudentList";
	}
	@ResponseBody
	@RequestMapping("/viewStudent")
	public Student getStudent(int sid  , Model model) {
		Student std =stdDao.getStudentDao(sid);
		return std;
		
	}
	@RequestMapping("/getAdminHomePage")
	public String getAdminHome() {
		return "Admin/AdminHome";
	}
	
	@RequestMapping("/adminSignin")
	public String adminLogin() {
		return "AdminLogin";
	}
	@RequestMapping("getStudentHome")
	public String getStudentHome(@RequestParam("sid") int sid, Model model) {
		
		Student std = stdDao.getStudentDao(sid);
		model.addAttribute("std", std);
		
		
		return "Student/StudentHome";
	}
	@RequestMapping("studentEdit")
	public String studentEdit(@RequestParam("sid") int sid , Model model) {
		Student std = stdDao.getStudentDao(sid);
		model.addAttribute("std" , std);
		return "Admin/signupEdit";
		
	}
	
	@RequestMapping("MyProfile")
	public String myProfile(@RequestParam("sid") int sid , Model model) {
		Student std = stdDao.getStudentDao(sid);
		model.addAttribute("std" , std);
		return "Student/MyProfile";
	}
	
	
	@PostMapping("/MyProfileEditSuccess")
	public String myProfileEditSuccess(@RequestParam("sid") int sid, Student std, Model model) {
	    Student std_edit = stdDao.studentEditDao(sid, std);
	    model.addAttribute("std", std_edit);
	    model.addAttribute("msg","Data  save sucssesfylly"); 
	    return "Student/MyProfile";
	}
	 

}
