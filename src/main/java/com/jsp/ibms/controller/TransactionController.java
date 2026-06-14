package com.jsp.ibms.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jsp.ibms.entity.User;
import com.jsp.ibms.service.TransactionService;

import jakarta.servlet.http.HttpSession;

@Controller
public class TransactionController {

    @Autowired
    private TransactionService service;

    @PostMapping("/transaction")
    public String transaction(@RequestParam double amount,
                              @RequestParam String type,
                              HttpSession session,
                              Model model) {

        User user = (User) session.getAttribute("user");

        String message = service.performTransaction(user, amount, type);

       
        session.setAttribute("user", user);

        model.addAttribute("message", message);

        return "transaction";
    }
    @PostMapping("/transfer")
    public String transfer(@RequestParam String email,
                           @RequestParam double amount,
                           HttpSession session,
                           Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "login";
        }

        String result = service.transferMoney(user.getId(), email, amount);

       
        user.setBal(user.getBal()); 

        if (result.equals("Transfer Successful")) {
            model.addAttribute("success", result);
        } else {
            model.addAttribute("error", result);
        }

        return "transfer";
        
    }
    @GetMapping("/transfer")
    public String transfer() {
    	return "transfer";
    }
    @GetMapping("/transaction")
    public String transaction() {
    return "transaction"	;
    }
}


