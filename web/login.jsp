<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String err = request.getParameter("error");
    String registered = request.getParameter("registered");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        body{font-family:Arial;background:#f5f5f5}
        .box{max-width:420px;margin:80px auto;padding:24px;background:white;border-radius:8px;box-shadow:0 2px 6px rgba(0,0,0,0.08)}
        input[type=text],input[type=password]{width:100%;padding:10px;margin:8px 0;border:1px solid #ccc;border-radius:4px}
        button{background:#0073e6;color:white;padding:10px;border:none;border-radius:4px;width:100%}
    </style>
</head>
<body>
<div class="box">
    <h2>Login</h2>
    <% if (registered != null) { %>
        <p style="color:green">Registration successful. Please log in.</p>
    <% } %>
    <% if (err != null) { %>
        <p style="color:red">Invalid credentials. Try again.</p>
    <% } %>
    <form action="<%=request.getContextPath()%>/user/login" method="post">
        <label>Email</label>
        <input type="text" name="email" required />
        <label>Password</label>
        <input type="password" name="password" required />
        <button type="submit">Login</button>
    </form>
    <p>Don't have an account? <a href="register.jsp">Register</a></p>
</div>
</body>
</html>
