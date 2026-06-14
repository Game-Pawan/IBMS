package com.jsp.ibms.service;

import java.util.List;

import com.jsp.ibms.entity.BankTransaction;
import com.jsp.ibms.entity.User;

public interface TransactionService {
	 public String performTransaction(User user, double amount, String type);
	 public List<BankTransaction> getTransactions(int userId);
	 public String transferMoney(int senderId, String receiverEmail, double amount);
}
