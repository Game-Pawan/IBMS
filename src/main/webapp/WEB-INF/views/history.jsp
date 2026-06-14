<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,java.time.format.DateTimeFormatter,com.jsp.ibms.entity.BankTransaction" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction History</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    padding: 20px;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 10px;
    max-width: 800px;
    margin: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #4CAF50;
    color: white;
    padding: 10px;
}

td {
    text-align: center;
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

.debit { color: red; font-weight: bold; }
.credit { color: green; font-weight: bold; }
</style>

</head>
<body>

<div class="container">

<h2>Transaction History</h2>

<%
    List<BankTransaction> list =
        (List<BankTransaction>) request.getAttribute("txList");

    DateTimeFormatter formatter =
        DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm");
%>

<table>
    <tr>
        <th>Type</th>
        <th>Amount</th>
        <th>Date & Time</th>
    </tr>

<%
if (list != null && !list.isEmpty()) {

    for (BankTransaction tx : list) {

        String type = tx.getType();
        String displayType = "DEBIT".equals(type) ? "Debit" : "Credit";

        String formattedDate = "";

        if (tx.getTransactionTime() != null) {
            formattedDate = tx.getTransactionTime().format(formatter);
        }
%>

<tr>
    <td class="<%= "DEBIT".equals(type) ? "debit" : "credit" %>">
        <%= displayType %>
    </td>

    <td>₹ <%= tx.getAmount() %></td>

    <td><%= formattedDate %></td>
</tr>

<%
    }

} else {
%>

<tr>
    <td colspan="3">No Transactions Found</td>
</tr>

<%
}
%>

</table>

<br>
<a href="dashboard">Back to Dashboard</a>

</div>

</body>
</html>