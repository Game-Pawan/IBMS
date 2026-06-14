package com.jsp.ibms.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jsp.ibms.entity.User;

public interface UserRepository extends JpaRepository<User, Integer >{

	User findByEmail(String email);

}
