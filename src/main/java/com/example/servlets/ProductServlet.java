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

@WebServlet("/catalog/*")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAOImpl();
    private CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null) pathInfo = "";

        switch (pathInfo) {
            case "":
                showCatalog(req, resp);
                break;
            case "/product":
                showProduct(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showCatalog(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int page = parsePage(req);
        List<Category> categories = categoryDAO.getAll();

        String categoryIdParam = req.getParameter("categoryId");
        List<Product> products;
        int totalCount;

        if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
            int categoryId;
            try {
                categoryId = Integer.parseInt(categoryIdParam);
            } catch (NumberFormatException e) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }
            products = productDAO.getByCategoryId(categoryId, page);
            totalCount = productDAO.countByCategory(categoryId);
        } else {
            products = productDAO.getAll(page);
            totalCount = productDAO.countAll();
        }

        int pageSize = productDAO.getPageSize();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);

        req.setAttribute("products", products);
        req.setAttribute("categories", categories);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.getRequestDispatcher("/catalog.jsp").forward(req, resp);
    }

    private void showProduct(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        int productId;
        try {
            productId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        Product product = productDAO.getById(productId);
        if (product == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        req.setAttribute("product", product);
        req.getRequestDispatcher("/product.jsp").forward(req, resp);
    }

    private int parsePage(HttpServletRequest req) {
        try {
            String p = req.getParameter("page");
            if (p != null) return Math.max(1, Integer.parseInt(p));
        } catch (NumberFormatException ignored) {}
        return 1;
    }
}