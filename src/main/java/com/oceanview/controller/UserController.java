package com.oceanview.controller;

import com.oceanview.model.Role;
import com.oceanview.model.User;
import com.oceanview.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet({"/register", "/login", "/delete-user", "/users"})
public class UserController extends HttpServlet {

    private UserService userService = new UserService();

    // =========================
    // Handle GET Requests
    // =========================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/register":
                request.getRequestDispatcher("register.jsp").forward(request, response);
                break;

            case "/login":
                request.getRequestDispatcher("login.jsp").forward(request, response);
                break;

            case "/users":
                handleViewAllUsers(request, response);
                break;

            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // =========================
    // Handle POST Requests
    // =========================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/register":
                handleRegister(request, response);
                break;

            case "/login":
                handleLogin(request, response);
                break;

            case "/delete-user":
                handleDeleteUser(request, response);
                break;

            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // =========================
    // REGISTER HANDLER
    // =========================
    private void handleRegister(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String roleStr = request.getParameter("role");

        boolean success = userService.registerUser(fullName, email, password, phone, roleStr);

        if (success) {
            request.setAttribute("message", "User registered successfully!");
        } else {
            request.setAttribute("error", "Registration failed! User may already exist.");
        }

        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    // =========================
    // LOGIN HANDLER
    // =========================
    private void handleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = userService.loginUser(email, password);

        if (user != null) {
            request.getSession().setAttribute("loggedUser", user);

            if (user.getRole() == Role.ADMIN) {
                response.sendRedirect("admin-dashboard.jsp");
            } else {
                response.sendRedirect("reservation.jsp");
            }
        } else {
            request.setAttribute("error", "Invalid email or password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    // =========================
    // DELETE USER HANDLER
    // =========================
    private void handleDeleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Only allow admin
        User loggedUser = (User) request.getSession().getAttribute("loggedUser");
        if (loggedUser == null || loggedUser.getRole() != Role.ADMIN) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return;
        }

        try {
            int userId = Integer.parseInt(request.getParameter("userId"));

            boolean deleted = userService.deleteUser(userId);

            if (deleted) {
                request.getSession().setAttribute("message", "User deleted successfully!");
            } else {
                request.getSession().setAttribute("error", "Failed to delete user!");
            }

            // Redirect back to users list
            response.sendRedirect("users");

        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "Invalid user ID!");
            response.sendRedirect("users");
        }
    }

    // =========================
    // VIEW ALL USERS HANDLER
    // =========================
    private void handleViewAllUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Only allow admin
        User loggedUser = (User) request.getSession().getAttribute("loggedUser");
        if (loggedUser == null || loggedUser.getRole() != Role.ADMIN) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return;
        }

        List<User> users = userService.getAllUsers();
        request.setAttribute("userList", users);
        request.getRequestDispatcher("user-list.jsp").forward(request, response);
    }
}