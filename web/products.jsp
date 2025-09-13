<%@ page import="java.util.List" %>
<%@ page import="com.shop.models.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    if (products == null) {
        // If loaded directly, call products servlet by forward
        request.getRequestDispatcher("/products").forward(request, response);
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products</title>
    <style>
        body{font-family:Arial;background:#fafafa}
        .container{max-width:1100px;margin:20px auto;padding:0 16px}
        .grid{display:flex;flex-wrap:wrap;gap:16px}
        .card{background:white;padding:12px;border-radius:8px;box-shadow:0 1px 4px rgba(0,0,0,0.06);width:calc(25% - 16px);box-sizing:border-box}
        .card h3{margin:6px 0}
        .card p{font-size:14px;color:#555}
        .actions{margin-top:10px}
    </style>
</head>
<body>
<div class="container">
    <h2>Products</h2>
    <div class="grid">
        <% for (Product p : products) { %>
            <div class="card">
                <h3><%= p.getName() %></h3>
                <p><%= p.getDescription() %></p>
                <p><strong>? <%= p.getPrice() %></strong></p>
                <p>Stock: <%= p.getStock() %></p>
                <div class="actions">
                    <a href="cart/add?id=<%=p.getId()%>">Add to Cart</a>
                </div>
            </div>
        <% } %>
    </div>
    <p><a href="cart">Go to Cart</a></p>
</div>
</body>
</html>
