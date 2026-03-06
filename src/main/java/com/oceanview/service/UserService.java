package com.oceanview.service;

import com.oceanview.dao.UserDAO;
import com.oceanview.model.Role;
import com.oceanview.model.User;

import java.util.ArrayList;
import java.util.List;

public class UserService {

    private UserDAO userDAO = new UserDAO();

    // =========================
    // Register User
    // =========================
    public boolean registerUser(String fullName, String email,
                                String password, String phone, String roleStr) {

        // Basic validation
        if (email == null || email.isEmpty()) {
            System.out.println("Email cannot be empty");
            return false;
        }

        if (password == null || password.length() < 6) {
            System.out.println("Password must be at least 6 characters");
            return false;
        }

        try {
            // Check if user already exists
            User existingUser = userDAO.findByEmail(email);
            if (existingUser != null) {
                System.out.println("User already exists!");
                return false;
            }

            // Convert role string to enum safely
            Role role;
            try {
                role = Role.valueOf(roleStr.toUpperCase());
            } catch (IllegalArgumentException | NullPointerException e) {
                role = Role.CUSTOMER; // default role
            }

            // Create new User object
            User user = new User(fullName, email, password, phone, role);

            // Insert user into database
            boolean inserted = userDAO.createUser(user);
            if (inserted) {
                System.out.println("User registered successfully with role: " + role);
            }
            return inserted;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // =========================
// Login User
// =========================
    public User loginUser(String email, String password) {

        // Basic validation
        if (email == null || email.isEmpty()) {
            System.out.println("Email cannot be empty");
            return null;
        }

        if (password == null || password.isEmpty()) {
            System.out.println("Password cannot be empty");
            return null;
        }

        try {
            // Find user by email
            User user = userDAO.findByEmail(email);

            if (user == null) {
                System.out.println("User not found!");
                return null;
            }

            // Check password (Plain text version)
            if (user.getPassword().equals(password)) {
                System.out.println("Login successful! Role: " + user.getRole());
                return user;
            } else {
                System.out.println("Invalid password!");
                return null;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // In UserService.java
    public boolean deleteUser(int userId) {
        try {
            return userDAO.deleteUser(userId);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // In UserService.java
    public List<User> getAllUsers() {
        try {
            return userDAO.getAllUsers();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}