package com.example.servlets;

import com.example.beans.User;
import com.example.beans.CartItem;
import com.example.beans.Product;
import com.example.dao.CartDAO;
import com.example.dao.CartDAOImpl;
import com.example.dao.ProductDAO;
import com.example.dao.ProductDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/cart/*")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAOImpl();
    private final ProductDAO productDAO = new ProductDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getPathInfo();
        if (action == null)
            action = "";

        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        switch (action) {
            case "/add":
                addToCart(req, resp, user);
                break;
            case "/remove":
                removeFromCart(req, resp, user);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getPathInfo();
        if (action == null)
            action = "";

        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        switch (action) {
            case "":
                viewCart(req, resp, user);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void addToCart(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        String productIdParam = req.getParameter("productId");
        String quantityParam = req.getParameter("quantity");

        int productId, quantity;
        try {
            productId = Integer.parseInt(productIdParam);
            quantity = Integer.parseInt(quantityParam);
            if (quantity < 1)
                quantity = 1;
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/catalog");
            return;
        }

        Product product = productDAO.getById(productId);
        if (product == null) {
            resp.sendRedirect(req.getContextPath() + "/catalog");
            return;
        }

        // Проверка остатка товара на складе
        CartItem existing = cartDAO.getByUserAndProduct(user.getId(), productId);
        int existingQty = existing != null ? existing.getQuantity() : 0;
        if (existingQty + quantity > product.getStockQuantity()) {
            quantity = product.getStockQuantity() - existingQty;
        }

        if (quantity > 0) {
            if (cartDAO.addOrUpdate(user.getId(), productId, quantity)) {
                resp.sendRedirect(req.getContextPath() + "/cart");
            } else {
                resp.sendRedirect(req.getContextPath() + "/catalog?error=1");
            }
        }
    }

    private void removeFromCart(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        String productIdParam = req.getParameter("productId");
        try {
            int productId = Integer.parseInt(productIdParam);
            if (cartDAO.removeFromCart(user.getId(), productId)) {
                resp.sendRedirect(req.getContextPath() + "/cart");
            } else {
                resp.sendRedirect(req.getContextPath() + "/cart?error=1");
            }
        } catch (NumberFormatException e) {
            return;
        }
    }

    private void viewCart(HttpServletRequest req, HttpServletResponse resp, User user)
            throws ServletException, IOException {
        List<CartItem> cartItems = cartDAO.getByUserId(user.getId());
        Double total = cartItems.stream().map(CartItem::getSubtotal).reduce(0.0, Double::sum);
        req.setAttribute("cartItems", cartItems);
        req.setAttribute("total", total);
        req.getRequestDispatcher("/cart.jsp").forward(req, resp);
    }
}
