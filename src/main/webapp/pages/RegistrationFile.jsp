<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration</title>
</head>
<body>

<div class="main-container">
    <div class="register-box">
        <h2>Registration</h2>

        <form action="/register" method="post">
            <label>Username:</label>
            <input type="text" name="username" required>

            <label>Password:</label>
            <input type="password" name="password" required>

            <label>Email:</label>
            <input type="email" name="email" required>

            <label>Full Name:</label>
            <input type="text" name="fullname" required>

            <button type="submit">Register</button>
        </form>

        <a href="/" class="login-link">Already have an account? Login here</a>
    </div>
</div>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }
    body { background:#ffffff; }
    .main-container { width:80%; height:500px; margin:50px auto; background:#f3f3f3; display:flex; justify-content:center; align-items:center; border-radius:4px; }
    .register-box { width:340px; background:#fff; padding:20px; border:1px solid #ddd; border-radius:4px; }
    .register-box h2 { margin-bottom:20px; font-size:18px; color:#222; }
    label { display:block; margin-bottom:6px; color:#333; }
    input { width:100%; padding:8px; margin-bottom:14px; border:1px solid #ddd; border-radius:3px; outline:none; }
    button { width:100%; padding:10px; border:none; border-radius:3px; background:#337ab7; color:white; cursor:pointer; margin-top:5px; }
    button:hover { background:#286090; }
    .login-link { display:block; text-align:center; margin-top:20px; color:blue; text-decoration:underline; }
</style>

</body>
</html>