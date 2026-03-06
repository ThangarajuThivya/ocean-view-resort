package com.oceanview.dao;

import com.oceanview.model.Bill;

import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class BillDAO {

    private Connection connection;

    public BillDAO(Connection connection) {
        this.connection = connection;
    }

    // Create a new bill and return its ID
    public int insertBill(Bill bill) {
        String sql = "INSERT INTO bills (reservation_id, amount, created_at) VALUES (?, ?, ?)";

        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, bill.getReservationId());
            stmt.setBigDecimal(2, bill.getAmount());
            stmt.setTimestamp(3, Timestamp.valueOf(bill.getCreatedAt()));

            int rows = stmt.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return -1;
    }

    // Get bill by reservationId
    public Bill getBillByReservationId(int reservationId) {
        String sql = "SELECT * FROM bills WHERE reservation_id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, reservationId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Bill bill = new Bill();
                    bill.setId(rs.getInt("id"));
                    bill.setReservationId(rs.getInt("reservation_id"));
                    bill.setAmount(rs.getBigDecimal("amount"));
                    bill.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                    return bill;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // =============================
    // GET ALL BILLS
    public List<Bill> getAllBills() {

        List<Bill> bills = new ArrayList<>();

        String sql = "SELECT * FROM bills";

        try {

            PreparedStatement stmt =
                    connection.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                Bill bill = new Bill();

                bill.setId(rs.getInt("id"));
                bill.setReservationId(rs.getInt("reservation_id"));
                bill.setAmount(rs.getBigDecimal("amount"));

                bills.add(bill);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bills;
    }

    public boolean deleteBill(int billId) {

        String sql = "DELETE FROM bills WHERE id = ?";

        try {

            PreparedStatement stmt = connection.prepareStatement(sql);

            stmt.setInt(1, billId);

            int rows = stmt.executeUpdate();

            return rows > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }
}