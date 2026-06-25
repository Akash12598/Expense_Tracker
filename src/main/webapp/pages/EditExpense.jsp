<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.demo.Entity.Users" %>
<%
    Users loggedUser = (Users) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("/");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Expense</title>
</head>
<body>

<div class="container">
    <div class="expense-box">
        <h1>Update Expense</h1>

        <form action="/updateExpense" method="post">
            <input type="hidden" name="id" value="${expense.id}">

            <label>Expense Name:</label>
            <input type="text" name="expenseName" value="${expense.expenseName}" required>

            <label>Amount:</label>
            <input type="number" step="0.01" name="amount" value="${expense.amount}" required>

            <label>Date:</label>
            <input type="date" name="date" value="${expense.date}" required>

            <label>Description:</label>
            <textarea name="description" rows="5">${expense.description}</textarea>

            <button type="submit">Update Expense</button>
        </form>

        <div style="text-align:center; margin-top:15px;">
            <a href="/expenseList">Back to List</a>
        </div>
    </div>
</div>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }
    body { background:#f4f4f4; }
    .container { width:90%; margin:30px auto; }
    .expense-box { background:white; padding:30px; border-radius:8px; box-shadow:0 2px 10px rgba(0,0,0,0.1); }
    .expense-box h1 { text-align:center; margin-bottom:30px; color:#333; }
    label { display:block; margin-top:15px; margin-bottom:8px; color:#444; font-size:15px; }
    input, textarea { width:100%; padding:12px; border:1px solid #ccc; border-radius:4px; outline:none; }
    input:focus, textarea:focus { border-color:#f0a500; }
    button { width:100%; margin-top:20px; padding:12px; background:#f0a500; color:white; border:none; border-radius:4px; cursor:pointer; font-size:16px; }
    button:hover { background:#d4920a; }
    a { color:#337ab7; display:block; text-align:center; }
</style>

</body>
</html>