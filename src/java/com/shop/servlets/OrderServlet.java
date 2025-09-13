package com.shop.servlets;

import com.shop.dao.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/order/*")
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @SuppressWarnings("unchecked")
    private Map<Integer, Integer> getCart(HttpSession session) {
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // place order
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?next=checkout");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
        Map<Integer, Integer> cart = getCart(session);
        if (cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart?empty=1");
            return;
        }

        // compute total
        BigDecimal total = BigDecimal.ZERO;
        com.shop.dao.ProductDAO pdao = new com.shop.dao.ProductDAO();
        for (Map.Entry<Integer, Integer> e : cart.entrySet()) {
            com.shop.models.Product p = pdao.getProductById(e.getKey());
            if (p != null) {
                BigDecimal line = p.getPrice().multiply(new BigDecimal(e.getValue()));
                total = total.add(line);
            }
        }

        int orderId = orderDAO.placeOrder(userId, cart, total);
        if (orderId > 0) {
            // clear cart
            session.removeAttribute("cart");
            req.setAttribute("orderId", orderId);
            req.setAttribute("total", total);
            req.getRequestDispatcher("/order_success.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Failed to place the order. Please try again.");
            req.getRequestDispatcher("/cart.jsp").forward(req, resp);
        }
    }
}
