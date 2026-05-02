package com.example.servlets;

import com.example.beans.Product;
import com.example.beans.Category;
import com.example.dao.ProductDAO;
import com.example.dao.ProductDAOImpl;
import com.example.dao.CategoryDAO;
import com.example.dao.CategoryDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/products/*")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAOImpl();
    private CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getPathInfo();
        if (action == null)
            action = "";

        int page = 1;
        try {
            String p = req.getParameter("page");
            if (p != null)
                page = Math.max(1, Integer.parseInt(p));
        } catch (NumberFormatException e) {
            page = 1;
        }

        switch (action) {
            case "":
                listProducts(req, resp, page);
                break;
            case "/category":
                listProductsByCategory(req, resp, page);
                break;
            case "/details":
                showProductDetails(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listProducts(HttpServletRequest req, HttpServletResponse resp, int page)
            throws ServletException, IOException {
        List<Product> products = productDAO.getAll(page);
        List<Category> categories = categoryDAO.getAll();
        req.setAttribute("products", products);
        req.setAttribute("categories", categories);
        req.getRequestDispatcher("/catalog.jsp").forward(req, resp);
    }

    private void listProductsByCategory(HttpServletRequest req, HttpServletResponse resp, int page)
            throws ServletException, IOException {
        int categoryId = Integer.parseInt(req.getParameter("categoryId"));
        List<Product> products = productDAO.getByCategoryId(categoryId, page);
        List<Category> categories = categoryDAO.getAll();
        req.setAttribute("products", products);
        req.setAttribute("categories", categories);
        req.getRequestDispatcher("/catalog.jsp").forward(req, resp);
    }

    private void showProductDetails(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int productId = Integer.parseInt(req.getParameter("id"));
        Product product = productDAO.getById(productId);
        req.setAttribute("product", product);
        req.getRequestDispatcher("/product-details.jsp").forward(req, resp);
    }
}
