package com.jsp.ibms.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jsp.ibms.entity.User;
import com.jsp.ibms.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {
	@Autowired
	private UserService userservice;

	@PostMapping("/register")
	public String registerUser(User user) {
		userservice.register(user);
		return "login";

	}

	@GetMapping("/")
	public String home() {
		return "register";
	}

	@GetMapping("/log")
	public String login() {
		return "login";
	}

	@PostMapping("/login")
	public String loginUser(@RequestParam String email, @RequestParam String pass, HttpSession session, Model model) {
		User user = userservice.login(email, pass);
		if (user != null) {

			session.setAttribute("user", user);
			return "dashbord";
		} else
			return "login";
	}

	@PostMapping("/forget")
	public String forgetPassword(@RequestParam String email, @RequestParam String password) {
		User user = userservice.findByEmail(email);
		user.setPass(password);
		userservice.register(user);

		return "login";
	}

	@GetMapping("/forg")
	public String forget() {
		return "forget";
	}

	@GetMapping("/balance")
	public String getBalance(HttpSession session) {

		User user = (User) session.getAttribute("user");

		if (user == null) {
			return "login";
		}

		user = userservice.findByEmail(user.getEmail());

		session.setAttribute("user", user);

		return "balance";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {

		if (session != null) {
			session.invalidate();
		}

		return "login";
	}

	@GetMapping("/dashboard")
	public String dashbord() {
		return "dashbord";
	}
}
