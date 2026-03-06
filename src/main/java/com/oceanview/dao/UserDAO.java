package com.oceanview.dao;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Role;
import com.oceanview.model.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class  UserDAO {

    private static final String INSERT_USER =
            "INSERT INTO users (full_name, email, password, phone, role) VALUES (?, ?, ?, ?, ?)";

    private static final String FIND_BY_EMAIL =
            "SELECT * FROM users WHERE email = ?";

    // ✅ Create User
    public boolean createUser(User user) {

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(INSERT_USER);

            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getRole().name());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }


    // ✅ Find User By Email (For Login)
    // =========================
    public User findByEmail(String email) {

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(FIND_BY_EMAIL);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                int id = rs.getInt("id");
                String fullName = rs.getString("full_name");
                String password = rs.getString("password");
                String phone = rs.getString("phone");
                Role role = Role.valueOf(rs.getString("role"));

                Timestamp timestamp = rs.getTimestamp("created_at");
                LocalDateTime createdAt = null;
                if (timestamp != null) {
                    createdAt = timestamp.toLocalDateTime();
                }

                return new User(id, fullName, email, password, phone, role, createdAt);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // =========================
    // ✅ Login Method
    // =========================
    public User login(String email, String password) {

        User user = findByEmail(email);

        if (user != null && user.getPassword().equals(password)) {
            return user;
        }

        return null;
    }

    // In UserDAO.java
    private static final String DELETE_USER_BY_ID = "DELETE FROM users WHERE id = ?";

    public boolean deleteUser(int userId) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(DELETE_USER_BY_ID);
            ps.setInt(1, userId);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }


    // In UserDAO.java
    private static final String SELECT_ALL_USERS = "SELECT * FROM users ORDER BY id";

    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(SELECT_ALL_USERS);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String fullName = rs.getString("full_name");
                String email = rs.getString("email");
                String password = rs.getString("password");
                String phone = rs.getString("phone");
                Role role = Role.valueOf(rs.getString("role"));

                Timestamp timestamp = rs.getTimestamp("created_at");
                LocalDateTime createdAt = null;
                if (timestamp != null) {
                    createdAt = timestamp.toLocalDateTime();
                }

                users.add(new User(id, fullName, email, password, phone, role, createdAt));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }
}