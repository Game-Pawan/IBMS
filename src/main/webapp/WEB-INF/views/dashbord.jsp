<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    margin: 0;
    padding: 0;
}

/* Container */
.container {
    max-width: 500px;
    margin: 80px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    text-align: center;
}

/* Heading */
h1 {
    margin-bottom: 25px;
}

/* Menu links */
.menu a {
    display: block;
    padding: 12px;
    margin: 10px 0;
    text-decoration: none;
    background: #4CAF50;
    color: white;
    border-radius: 6px;
    font-size: 16px;
    transition: 0.3s;
}

/* Hover effect */
.menu a:hover {
    background: #45a049;
}

/* Logout button different color */
.logout {
    background: #e74c3c !important;
}

.logout:hover {
    background: #c0392b !important;
}
</style>

</head>
<body>

<div class="container">

<h1>Welcome, ${name}</h1>

<div class="menu">
    <a href="balance">💰 View Balance</a>
    <a href="transfer">💸 Send Money</a>
    <a href="transaction">Do Transaction</a>
    <a href="history">📄 View Statement</a>
    <a href="logout" class="logout">🚪 Logout</a>
</div>

</div>

</body>
</html>