<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <style>
        body{font-family:Arial;background:#f5f5f5}
        .box{max-width:520px;margin:60px auto;padding:24px;background:white;border-radius:8px;box-shadow:0 2px 6px rgba(0,0,0,0.08)}
        input[type=text],input[type=password],input[type=tel]{width:100%;padding:10px;margin:8px 0;border:1px solid #ccc;border-radius:4px}
        button{background:#0073e6;color:white;padding:10px;border:none;border-radius:4px;width:100%}
    </style>
</head>
<body>
<div class="box">
    <h2>Create account</h2>
    <% if (err != null) { %>
        <p style="color:red">Registration failed. Email may already exist.</p>
    <% } %>
    <form action="<%=request.getContextPath()%>/user/register" method="post">
        <label>Name</label>
        <input type="text" name="name" required />
        <label>Email</label>
        <input type="text" name="email" required />
        <label>Password</label>
        <input type="password" name="password" required />
        <label>Phone</label>
        <input type="tel" name="phone" />
        <button type="submit">Register</button>
    </form>
    <p>Have an account? <a href="login.jsp">Login</a></p>
</div>
</body>
</html>
