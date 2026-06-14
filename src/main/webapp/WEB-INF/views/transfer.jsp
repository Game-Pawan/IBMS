<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"  isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Send Money</title>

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
input[type="number"] {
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
    background: #3498db;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 6px;
    cursor: pointer;
}

input[type="submit"]:hover {
    background: #2980b9;
}

/* Messages */
.error {
    color: red;
    margin-top: 10px;
}

.success {
    color: green;
    margin-top: 10px;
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

<h2>Send Money</h2>

<form action="transfer" method="post">

Receiver Email:
<input type="email" name="email" required><br>

Amount:
<input type="number" name="amount" required><br>

<input type="submit" value="Send Money">

</form>

<p class="error">${error}</p>
<p class="success">${success}</p>

<a href="dashboard">Back to Dashboard</a>

</div>

</body>
</html>