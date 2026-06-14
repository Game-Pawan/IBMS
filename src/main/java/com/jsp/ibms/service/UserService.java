package com.jsp.ibms.service;

import com.jsp.ibms.entity.User;

public interface UserService {
	
void register(User user);
User login(String email,String password);
User findByEmail(String email);
}
