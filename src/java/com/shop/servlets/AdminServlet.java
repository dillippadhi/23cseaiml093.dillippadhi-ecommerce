package com.shop.servlets;

import com.shop.dao.ProductDAO;
import com.shop.models.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private ProductDAO pdao = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // simple admin view - list products
        List<Product> products = pdao.getAllProducts();
        req.setAttribute("products", products);
        req.getRequestDispatcher("/admin.jsp").forward(req, resp);
    }

    // For simplicity this example does read-only admin. You can add create/update/delete handlers.
}
