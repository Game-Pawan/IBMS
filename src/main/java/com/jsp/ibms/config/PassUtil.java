package com.jsp.ibms.config;

import java.util.Base64;

public class PassUtil {

	public static String encodePass(String pass) {
		return Base64.getEncoder().encodeToString(pass.getBytes());
	}
	
	public static String decodePass(String encPass) {
		return new String(Base64.getDecoder().decode(encPass)) ;
	}
	
}
