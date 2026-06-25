<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="main-wrap">
    <div class="login-box">
        <h2>Login</h2>

        <% String msg = (String) request.getAttribute("msg");
           if (msg != null) { %>
            <p class="error-msg"><%= msg %></p>
        <% } %>

        <form action="/Logindata" method="post">
            <label>Username:</label>
            <input type="text" name="us" required>

            <label>Password:</label>
            <input type="password" name="ps" required>

            <button type="submit">LOGIN</button>
        </form>

        <a href="/RegistrationFile" class="reg-link">New User? Register Here</a>
    </div>
</div>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }
    body { background:#c5c9c6; }
    .main-wrap { display:flex; justify-content:center; margin-top:80px; }
    .login-box { background:white; padding:30px; width:420px; border-radius:6px; box-shadow:0 2px 10px rgba(0,0,0,0.15); }
    .login-box h2 { text-align:center; margin-bottom:20px; color:#333; }
    label { display:block; margin-bottom:6px; margin-top:14px; color:#444; }
    input { width:100%; padding:10px; border:1px solid #ccc; border-radius:4px; outline:none; }
    input:focus { border-color:#4CAF50; }
    button { width:100%; margin-top:20px; padding:11px; background:green; color:white; border:none; border-radius:4px; font-size:15px; cursor:pointer; }
    button:hover { background:#256425; }
    .reg-link { display:block; text-align:center; margin-top:16px; color:blue; text-decoration:underline; }
    .error-msg { color:red; text-align:center; margin-bottom:10px; }
</style>

</body>
</html>