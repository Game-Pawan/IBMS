<%@page import="com.jsp.ibms.entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Balance</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Card */
.container {
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    text-align: center;
    width: 350px;
}

/* Heading */
h1 {
    font-size: 18px;
    margin: 15px 0;
}

/* Balance highlight */
.balance {
    font-size: 22px;
    font-weight: bold;
    color: #4CAF50;
}

/* Button */
button {
    margin-top: 20px;
    padding: 10px 20px;
    border: none;
    background: #333;
    color: white;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: black;
}
</style>

</head>

<body>

	<div class="container">

	<h1>User Name: <b>${user.name}</b></h1>

	<h1>Your Balance:</h1>
	<div class="balance">₹ ${user.bal}</div>

	<form action="dashboard">
	    <button type="submit">Back to Dashboard</button>
	</form>
</div>

</body>
</html>