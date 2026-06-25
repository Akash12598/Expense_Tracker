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
    <title>Home</title>
</head>
<body>

<div class="container">
    <div class="card">
        <h1>Welcome, <%= loggedUser.getFullname() %>!</h1>

        <div class="nav-links">
            <a href="/addExpense">Add Expense</a>
            <a href="/expenseList">Expense List</a>
            <a href="/logout" class="logout">Logout</a>
        </div>

        <p>Track and manage your expenses effectively. Use the navigation links to add new expenses or view your expense history.</p>
    </div>
</div>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, Helvetica, sans-serif; }
    body { background:#ececec; }
    .container { width:95%; margin:20px auto; }
    .card { background:#fff; border:1px solid #ddd; border-radius:4px; padding:35px 25px; }
    .card h1 { text-align:center; font-size:22px; color:#333; margin-bottom:20px; }
    .nav-links { text-align:center; margin-bottom:25px; }
    .nav-links a { text-decoration:none; color:#5cb85c; font-size:14px; margin:0 20px; }
    .nav-links a:hover { text-decoration:underline; }
    .nav-links .logout { color:#d9534f; }
    .card p { font-size:13px; color:#333; text-align:center; }
</style>

</body>
</html>