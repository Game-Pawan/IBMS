package com.jsp.ibms.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jsp.ibms.config.PassUtil;
import com.jsp.ibms.entity.User;
import com.jsp.ibms.repository.UserRepository;

@Service
public class UserServiceImpl implements UserService {
	@Autowired
	private UserRepository userRepo;
	@Override
	public void register(User user) {
		user.setPass(PassUtil.encodePass(user.getPass()));
		user.setBal(1000);
		userRepo.save(user);
	
		
	}
	@Override
	public User login(String email, String password) {
		User user = userRepo.findByEmail(email);
		System.out.println(user);
		if(user!=null && (user.getEmail().equals(email)&& PassUtil.decodePass(user.getPass()).equals(password))) {
		return user;
		}
		return null;
	
	
	}
	@Override
	public User findByEmail(String email) {
		User user=userRepo.findByEmail(email);
		return user ;
	}


}
