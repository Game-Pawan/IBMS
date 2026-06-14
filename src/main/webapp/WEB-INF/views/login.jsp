<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Container */
.container {
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    width: 300px;
    text-align: center;
}

/* Heading */
h1 {
    margin-bottom: 20px;
}

/* Inputs */
input[type="email"],
input[type="password"] {
    width: 100%;
    padding: 8px;
    margin: 10px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

/* Button */
input[type="submit"] {
    width: 100%;
    padding: 10px;
    background: #4CAF50;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
}

input[type="submit"]:hover {
    background: #45a049;
}

/* Error message */
p {
    margin-top: 10px;
    font-size: 14px;
}

/* Link */
a {
    display: block;
    margin-top: 15px;
    text-decoration: none;
    color: #333;
}

a:hover {
    color: black;
}
</style>

</head>
<body>

<div class="container">

<h1>Login</h1>

<form action="login" method="post">

UserName:
<input type="email" name="email" required> <br>

Password:
<input type="password" name="pass" required> <br>

<input type="submit" value="Login">

</form>

<p style="color: red">${message}</p>

<a href="forg">Forget password?</a>

</div>

</body>
</html>