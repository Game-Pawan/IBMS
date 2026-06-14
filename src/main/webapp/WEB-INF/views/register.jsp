<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Register</title>

		<style>
			body {
				font-family: Arial, sans-serif;
				background: linear-gradient(to right, #74ebd5, #ACB6E5);
				display: flex;
				justify-content: center;
				align-items: center;
				height: 100vh;
			}

			/* Form container */
			form {
				background: white;
				padding: 30px;
				border-radius: 10px;
				box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.2);
				width: 300px;
			}

			/* Labels */
			label {
				font-weight: bold;
			}

			/* Input fields */
			input[type="text"],
			input[type="email"],
			input[type="password"] {
				width: 100%;
				padding: 8px;
				margin: 8px 0 15px 0;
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

			/* Button hover */
			input[type="submit"]:hover {
				background: #45a049;
			}

			/* Link */
			a {
				display: block;
				text-align: center;
				margin-top: 15px;
				text-decoration: none;
				color: #333;
			}

			a:hover {
				color: #000;
			}
		</style>

	</head>

	<body>

		<form action="register" method="post">
			Name:
			<input type="text" name="name" required><br>

			Email:
			<input type="email" name="email" required><br>

			Password:
			<input type="password" name="pass" required><br>

			<input type="submit" value="Create Account"><br>

			<a href="log">Already Exist</a>
		</form>



	</body>

	</html>