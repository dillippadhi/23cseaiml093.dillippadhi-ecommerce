<%@ page import="java.math.BigDecimal" %>
<%
    Object oid = request.getAttribute("orderId");
    BigDecimal total = (BigDecimal) request.getAttribute("total");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Success</title>
    <style>
        body{font-family:Arial;background:#f5f5f5}
        .box{max-width:600px;margin:80px auto;padding:24px;background:white;border-radius:8px;box-shadow:0 2px 6px rgba(0,0,0,0.08)}
    </style>
</head>
<body>
<div class="box">
    <h2>Order placed successfully!</h2>
    <p>Your order id: <strong><%= (oid != null ? oid.toString() : "") %></strong></p>
    <p>Total paid (mock): <strong>? <%= (total != null ? total.toString() : "0.00") %></strong></p>
    <p>Thank you for shopping with us. <a href="products.jsp">Continue shopping</a></p>
</div>
</body>
</html>
