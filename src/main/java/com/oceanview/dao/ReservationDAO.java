package com.oceanview.dao;

import com.oceanview.model.Reservation;
import com.oceanview.model.ReservationStatus;
import com.oceanview.model.PaymentStatus;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class ReservationDAO {

    private Connection connection;

    public ReservationDAO(Connection connection) {
        this.connection = connection;
    }

    // =========================================
    // Insert Reservation and return generated ID
    // =========================================
    public int insertReservation(Reservation reservation) {
        String sql = "INSERT INTO reservations " +
                "(user_id, room_id, check_in, check_out, guests, total_amount, status, payment_status, special_requests) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, reservation.getUserId());
            stmt.setInt(2, reservation.getRoomId());
            stmt.setDate(3, Date.valueOf(reservation.getCheckIn()));
            stmt.setDate(4, Date.valueOf(reservation.getCheckOut()));
            stmt.setInt(5, reservation.getGuests());
            stmt.setBigDecimal(6, reservation.getTotalAmount());
            stmt.setString(7, reservation.getStatus().name());
            stmt.setString(8, reservation.getPaymentStatus().name());
            stmt.setString(9, reservation.getSpecialRequests());

            int rows = stmt.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1; // failed
    }

    // =========================================
    // Get Room Price by roomId
    // =========================================
    public BigDecimal getRoomPrice(int roomId) {
        String sql = "SELECT price FROM room WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, roomId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getBigDecimal("price");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    // =========================================
    // Get all reservations (for admin view)
    // =========================================

    // Fetch all reservations with core fields
    public List<Reservation> getAllReservations() {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT id, user_id, room_id, check_in, check_out, guests, total_amount, status, payment_status, special_requests " +
                "FROM reservations ORDER BY check_in DESC";

        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Reservation res = new Reservation();
                res.setId(rs.getInt("id"));
                res.setUserId(rs.getInt("user_id"));
                res.setRoomId(rs.getInt("room_id"));
                res.setCheckIn(rs.getDate("check_in").toLocalDate());
                res.setCheckOut(rs.getDate("check_out").toLocalDate());
                res.setGuests(rs.getInt("guests"));
                res.setTotalAmount(rs.getBigDecimal("total_amount"));
                res.setStatus(ReservationStatus.valueOf(rs.getString("status")));
                res.setPaymentStatus(PaymentStatus.valueOf(rs.getString("payment_status")));
                res.setSpecialRequests(rs.getString("special_requests"));

                reservations.add(res);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return reservations;
    }

    // Delete reservation by ID
    public boolean deleteReservation(int reservationId) {
        String sql = "DELETE FROM reservations WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, reservationId);
            int rows = stmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get reservation by ID
    public Reservation getReservationById(int id) {
        String sql = "SELECT * FROM reservations WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Reservation res = new Reservation();
                    res.setId(rs.getInt("id"));
                    res.setUserId(rs.getInt("user_id"));
                    res.setRoomId(rs.getInt("room_id"));
                    res.setCheckIn(rs.getDate("check_in").toLocalDate());
                    res.setCheckOut(rs.getDate("check_out").toLocalDate());
                    res.setGuests(rs.getInt("guests"));
                    res.setTotalAmount(rs.getBigDecimal("total_amount"));
                    res.setStatus(ReservationStatus.valueOf(rs.getString("status")));
                    res.setPaymentStatus(PaymentStatus.valueOf(rs.getString("payment_status")));
                    res.setSpecialRequests(rs.getString("special_requests"));
                    return res;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Update reservation
    public boolean updateReservation(Reservation res) {
        String sql = "UPDATE reservations SET check_in=?, check_out=?, guests=?, status=?, payment_status=? WHERE id=?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(res.getCheckIn()));
            stmt.setDate(2, java.sql.Date.valueOf(res.getCheckOut()));
            stmt.setInt(3, res.getGuests());
            stmt.setString(4, res.getStatus().name());
            stmt.setString(5, res.getPaymentStatus().name());
            stmt.setInt(6, res.getId());
            int rows = stmt.executeUpdate();
            return rows > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}