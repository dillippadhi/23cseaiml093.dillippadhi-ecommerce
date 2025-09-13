<%@ page import="java.util.Map" %>
<%@ page import="com.shop.dao.ProductDAO" %>
<%@ page import="com.shop.models.Product" %>
<%@ page import="java.math.BigDecimal" %>
<%
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if (cart == null) cart = new java.util.HashMap<>();
    ProductDAO pdao = new ProductDAO();
    BigDecimal total = BigDecimal.ZERO;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart</title>
    <style>
        body{font-family:Arial;background:#fafafa}
        .container{max-width:900px;margin:20px auto;padding:16px}
        table{width:100%;border-collapse:collapse;background:white}
        th,td{padding:12px;border-bottom:1px solid #eee;text-align:left}
        .right{text-align:right}
        .btn{padding:8px 12px;border-radius:4px;background:#0073e6;color:white;text-decoration:none}
    </style>
</head>
<body>
<div class="container">
    <h2>Your Cart</h2>
    <% if (cart.isEmpty()) { %>
        <p>Your cart is empty ? <a href="products.jsp">Shop now</a></p>
    <% } else { %>
        <form action="cart/update" method="get">
        <table>
            <thead>
            <tr><th>Product</th><th>Price</th><th>Qty</th><th class="right">Subtotal</th><th>Action</th></tr>
            </thead>
            <tbody>
            <% for (Map.Entry<Integer,Integer> e : cart.entrySet()) {
                Product p = pdao.getProductById(e.getKey());
                if (p == null) continue;
                int qty = e.getValue();
                BigDecimal sub = p.getPrice().multiply(new BigDecimal(qty));
                total = total.add(sub);
            %>
                <tr>
                    <td><%= p.getName() %></td>
                    <td>? <%= p.getPrice() %></td>
                    <td>
                        <input type="number" name="qty_<%=p.getId()%>" value="<%=qty%>" min="0" style="width:64px" />
                    </td>
                    <td class="right">? <%= sub %></td>
                    <td><a href="cart/remove?id=<%= p.getId() %>">Remove</a></td>
                </tr>
            <% } %>
            </tbody>
            <tfoot>
                <tr><td colspan="3" class="right"><strong>Total</strong></td><td class="right">? <%= total %></td><td></td></tr>
            </tfoot>
        </table>
        <p style="margin-top:12px">
            <button type="submit" class="btn">Update Cart</button>
            <a href="products.jsp" class="btn" style="background:#555">Continue Shopping</a>
            <form style="display:inline" action="<%=request.getContextPath()%>/order/place" method="post"></form>
            <form action="<%=request.getContextPath()%>/order/place" method="post" style="display:inline">
                <button class="btn" type="submit">Place Order (Mock Payment)</button>
            </form>
        </p>
        </form>
    <% } %>
</div>
</body>
</html>
