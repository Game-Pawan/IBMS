package com.jsp.ibms.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.jsp.ibms.entity.BankTransaction;

public interface TransactionRepository extends JpaRepository<BankTransaction, Integer> {
	List<BankTransaction> findBySenderIdOrReceiverIdOrderByTransactionTimeDesc(int senderId, int receiverId);

}