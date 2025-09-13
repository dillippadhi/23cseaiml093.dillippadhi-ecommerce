package com.shop.servlets;

import com.shop.dao.ProductDAO;
import com.shop.models.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/cart/*")
public class CartServlet extends HttpServlet {
    private ProductDAO pdao = new ProductDAO();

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
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null || path.equals("/")) {
            req.getRequestDispatcher("/cart.jsp").forward(req, resp);
            return;
        }
        HttpSession session = req.getSession(true);
        Map<Integer, Integer> cart = getCart(session);

        switch (path) {
            case "/add":
                int pid = Integer.parseInt(req.getParameter("id"));
                int qty = 1;
                if (req.getParameter("qty") != null) qty = Integer.parseInt(req.getParameter("qty"));
                cart.put(pid, cart.getOrDefault(pid, 0) + qty);
                resp.sendRedirect(req.getContextPath() + "/cart");
                break;
            case "/remove":
                int rid = Integer.parseInt(req.getParameter("id"));
                cart.remove(rid);
                resp.sendRedirect(req.getContextPath() + "/cart");
                break;
            case "/update":
                // expects id and qty[]
                for (String key : req.getParameterMap().keySet()) {
                    if (key.startsWith("qty_")) {
                        int id = Integer.parseInt(key.substring(4));
                        int newQty = Integer.parseInt(req.getParameter(key));
                        if (newQty <= 0) cart.remove(id);
                        else cart.put(id, newQty);
                    }
                }
                resp.sendRedirect(req.getContextPath() + "/cart");
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // checkout handling delegated to OrderServlet
}
