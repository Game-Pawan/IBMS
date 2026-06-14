<%@ page isELIgnored="false" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #4facfe, #00f2fe);
    margin: 0;
    padding: 0;
}

.container {
    width: 350px;
    margin: 80px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
    text-align: center;
}

h2 {
    margin-bottom: 20px;
}

input, select {
    width: 90%;
    padding: 10px;
    margin: 10px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    width: 95%;
    padding: 10px;
    background-color: #4facfe;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background-color: #00c6ff;
}

.balance {
    margin-bottom: 15px;
    font-weight: bold;
    color: green;
}

.message {
    margin-top: 15px;
    color: red;
}
</style>

</head>
<body>

<div class="container">

    <h2>Transaction</h2>

    <div class="balance">
        Balance: ₹ ${user.bal}
    </div>

    <form action="transaction" method="post">

        <input type="number" name="amount" placeholder="Enter Amount" required>

        <select name="type">
            <option value="deposit">Deposit</option>
            <option value="withdraw">Withdraw</option>
        </select>

        <button type="submit">Submit</button>

    </form>

    <div class="message">
        ${message}
    </div>
	<a href="dashboard">Back to Dashboard</a>
</div>


</body>
</html>