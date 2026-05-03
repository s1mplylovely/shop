package com.example.servlets;

import com.example.beans.User;
import com.example.dao.UserDAO;
import com.example.dao.UserDAOImpl;
import com.example.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/auth/*")
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getPathInfo();
        if (action == null)
            action = "";

        switch (action) {
            case "/register":
                register(req, resp);
                break;
            case "/login":
                login(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getPathInfo();
        if (action == null)
            action = "";

        switch (action) {
            case "/login":
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                break;
            case "/register":
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
                break;
            case "/logout":
                logout(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void register(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        // Валидация
        if (isEmpty(name) || isEmpty(email) || isEmpty(password) || isEmpty(confirmPassword)) {
            req.setAttribute("error", "Все поля обязательны для заполнения.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        name = name.trim();
        email = email.trim().toLowerCase();

        if (name.length() < 2 || name.length() > 100) {
            req.setAttribute("error", "Имя должно быть от 2 до 100 символов.");
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (!email.matches("^[\\w.+\\-]+@[a-zA-Z0-9.\\-]+\\.[a-zA-Z]{2,}$")) {
            req.setAttribute("error", "Некорректный email адрес.");
            req.setAttribute("name", name);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (password.length() < 6) {
            req.setAttribute("error", "Пароль должен содержать минимум 6 символов.");
            req.setAttribute("name", name);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Пароли не совпадают.");
            req.setAttribute("name", name);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (userDAO.existsByEmail(email)) {
            req.setAttribute("error", "Пользователь с таким email уже существует.");
            req.setAttribute("name", name);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // Хэшируем пароль перед сохранением
        String hashedPassword = PasswordUtil.hashPassword(password);

        if (userDAO.register(name, email, hashedPassword)) {
            resp.sendRedirect(req.getContextPath() + "/auth/login");
        } else {
            req.setAttribute("error", "Ошибка при регистрации. Попробуйте ещё раз.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }

    private void login(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // Валидация
        if (isEmpty(email) || isEmpty(password)) {
            req.setAttribute("error", "Введите email и пароль.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }
        email = email.trim().toLowerCase();

        User user = userDAO.findByEmail(email);
        // Проверяем пароль с использованием BCrypt
        if (user != null && PasswordUtil.checkPassword(password, user.getPasswordHash())) {
            req.getSession().setAttribute("user", user);
            resp.sendRedirect(req.getContextPath() + "/catalog");
        } else {
            req.setAttribute("error", "Неверный email или пароль.");
            req.setAttribute("email", email);
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }

    private void logout(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.getSession().invalidate();
        resp.sendRedirect(req.getContextPath() + "/auth/login");
    }

    private boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }
}