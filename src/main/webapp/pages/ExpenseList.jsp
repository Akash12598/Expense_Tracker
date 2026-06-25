<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.demo.Entity.Users" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
    <title>Expense List</title>
</head>
<body>

<div class="container">
    <h1>${username}'s Expenses</h1>

    <div class="top-links">
        <a href="/addExpense">+ Add Expense</a>
        <a href="/logout" class="logout">Logout</a>
    </div>

    <table>
        <tr>
            <th>Expense Name</th>
            <th>Amount</th>
            <th>Date</th>
            <th>Description</th>
            <th>Action</th>
        </tr>

        <c:forEach items="${expenses}" var="e">
            <tr>
                <td>${e.expenseName}</td>
                <td>₹${e.amount}</td>
                <td>${e.date}</td>
                <td>${e.description}</td>
                <td>
                    <a href="/editExpense?id=${e.id}" class="edit-btn">Update</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }
    body { background:#f4f4f4; }
    .container { width:90%; margin:30px auto; }
    h1 { text-align:center; margin-bottom:15px; color:#333; }
    .top-links { text-align:right; margin-bottom:10px; }
    .top-links a { text-decoration:none; color:#5cb85c; margin-left:20px; font-size:14px; }
    .top-links .logout { color:#d9534f; }
    table { width:100%; border-collapse:collapse; background:white; }
    th { background:#4CAF50; color:white; padding:12px; }
    td { padding:12px; text-align:center; border:1px solid #ddd; }
    tr:nth-child(even) { background:#f9f9f9; }
    .edit-btn { background:#f0a500; color:white; padding:6px 14px; border-radius:4px; text-decoration:none; font-size:13px; }
    .edit-btn:hover { background:#d4920a; }
</style>

</body>
</html>