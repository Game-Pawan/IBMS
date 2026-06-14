package com.jsp.ibms.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jsp.ibms.entity.BankTransaction;
import com.jsp.ibms.entity.User;
import com.jsp.ibms.repository.TransactionRepository;
import com.jsp.ibms.repository.UserRepository;
@Service
public class TransactionServiceImpl  implements  TransactionService {
	 @Autowired
	    private UserRepository userRepo;
	 @Autowired
	    private TransactionRepository txRepo;

	@Override
	public String performTransaction(User user, double amount, String type) {
		if (amount <= 0) {
            return "Enter valid amount";
        }

        if (type.equals("deposit")) {

            user.setBal(user.getBal() + amount);

            BankTransaction tx = new BankTransaction();
            tx.setSenderId(user.getId());
            tx.setReceiverId(user.getId());
            tx.setAmount(amount);
            tx.setType("CREDIT");

            txRepo.save(tx);

            userRepo.save(user);

            return "Amount Deposited Successfully";

        } else if (type.equals("withdraw")) {

            if (user.getBal() >= amount) {

                user.setBal(user.getBal() - amount);

                BankTransaction tx = new BankTransaction();
                tx.setSenderId(user.getId());
                tx.setReceiverId(user.getId());
                tx.setAmount(amount);
                tx.setType("DEBIT");

                txRepo.save(tx);

                userRepo.save(user);

                return "Amount Withdrawn Successfully";

            } else {
                return "Insufficient Balance";
            }
        }

        return "Invalid Transaction Type";
	}

	@Override
	public List<BankTransaction> getTransactions(int userId) {
		
		return txRepo.findBySenderIdOrReceiverIdOrderByTransactionTimeDesc(userId, userId);
	}
	
	@Override
	public String transferMoney(int senderId, String receiverEmail, double amount) {

        User sender = userRepo.findById(senderId).orElse(null);
        User receiver = userRepo.findByEmail(receiverEmail);

        if (receiver == null) {
            return "Receiver not found";
        }

        if (sender.getEmail().equals(receiverEmail)) {
            return "Cannot transfer to same account";
        }

        if (amount <= 0) {
            return "Invalid amount";
        }

        if (sender.getBal() < amount) {
            return "Insufficient balance";
        }

        
        sender.setBal(sender.getBal() - amount);
        receiver.setBal(receiver.getBal() + amount);
        BankTransaction debit = new BankTransaction();
        debit.setSenderId(sender.getId());
        debit.setReceiverId(receiver.getId());
        debit.setAmount(amount);
        debit.setType("DEBIT");
        BankTransaction credit = new BankTransaction();
        credit.setSenderId(sender.getId());
        credit.setReceiverId(receiver.getId());
        credit.setAmount(amount);
        credit.setType("CREDIT");

        txRepo.save(debit);
        txRepo.save(credit);

        userRepo.save(sender);
        userRepo.save(receiver);

        return "Transfer Successful";
    }

}
