<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forget Password</title>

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
    border-radius: 12px;
    box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    width: 320px;
    text-align: center;
}

/* Heading */
h2 {
    margin-bottom: 20px;
}

/* Inputs */
input[type="email"],
input[type="password"] {
    width: 100%;
    padding: 8px;
    margin: 10px 0 15px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

/* Button */
input[type="submit"] {
    width: 100%;
    padding: 10px;
    background: #f39c12;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 6px;
    cursor: pointer;
}

input[type="submit"]:hover {
    background: #d68910;
}

/* Back link */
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

<h2>Reset Password</h2>

<form action="forget" method="post">

Email:
<input type="email" name="email" required><br>

New Password:
<input type="password" name="pass" required><br>

<input type="submit" value="Reset Password">

</form>

<a href="log">Back to Login</a>

</div>

</body>
</html>