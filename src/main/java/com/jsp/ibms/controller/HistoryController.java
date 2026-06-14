package com.jsp.ibms.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.jsp.ibms.entity.BankTransaction;
import com.jsp.ibms.entity.User;
import com.jsp.ibms.service.TransactionService;

import jakarta.servlet.http.HttpSession;

@Controller
public class HistoryController {
	 @Autowired
	    private TransactionService service;
	 
	 @GetMapping("/history")
	    public String history(HttpSession session, Model model) {

	        User user = (User) session.getAttribute("user");

	        if (user == null) {
	            return "login";
	        }

	        List<BankTransaction> list = service.getTransactions(user.getId());

	        model.addAttribute("txList", list);

	        return "history";
	    }

}
