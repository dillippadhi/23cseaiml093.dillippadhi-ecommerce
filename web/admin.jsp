<%@ page import="java.util.List" %>
<%@ page import="com.shop.models.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body{font-family:Arial;background:#f6f6f6}
        .container{max-width:1000px;margin:20px auto;padding:16px}
        table{width:100%;background:white;border-collapse:collapse}
        th,td{padding:10px;border-bottom:1px solid #eee}
    </style>
</head>
<body>
<div class="container">
    <h2>Admin - Products</h2>
    <table>
        <thead><tr><th>ID</th><th>Name</th><th>Price</th><th>Stock</th></tr></thead>
        <tbody>
        <% for (Product p : products) { %>
            <tr>
                <td><%=p.getId()%></td>
                <td><%=p.getName()%></td>
                <td>? <%=p.getPrice()%></td>
                <td><%=p.getStock()%></td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <p>Note: This admin panel is minimal; extend with CRUD as needed.</p>
</div>
</body>
</html>
