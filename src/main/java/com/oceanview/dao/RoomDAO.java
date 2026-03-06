package com.oceanview.dao;

import com.oceanview.model.Room;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    private Connection connection;

    // Constructor
    public RoomDAO(Connection connection) {
        this.connection = connection;
    }

    // =========================================
    // Generate Next Room Number (3 Digit)
    // =========================================
    public String generateNextRoomNumber() {

        String sql = "SELECT MAX(CAST(room_number AS UNSIGNED)) AS max_number FROM rooms";

        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            if (rs.next()) {

                int maxNumber = rs.getInt("max_number");

                int nextNumber = maxNumber + 1;

                // Format to 3 digits (001, 002, 010, 100)
                return String.format("%03d", nextNumber);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return "001"; // If table is empty
    }

    // =========================================
    // Insert Room
    // =========================================
    public boolean insertRoom(Room room) {

        String sql = "INSERT INTO rooms (room_number, room_type, price, description, image, is_available) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setString(1, room.getRoomNumber());
            stmt.setString(2, room.getRoomType());
            stmt.setDouble(3, room.getPrice());
            stmt.setString(4, room.getDescription());
            stmt.setString(5, room.getImage());
            stmt.setBoolean(6, room.isAvailable());

            int rowsInserted = stmt.executeUpdate();

            return rowsInserted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // =========================================
// Update Room Details
// =========================================
    public boolean updateRoom(Room room) {

        String sql = "UPDATE rooms SET room_type = ?, price = ?, description = ?, image = ?, is_available = ? " +
                "WHERE room_number = ?";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setString(1, room.getRoomType());
            stmt.setDouble(2, room.getPrice());
            stmt.setString(3, room.getDescription());
            stmt.setString(4, room.getImage());
            stmt.setBoolean(5, room.isAvailable());
            stmt.setString(6, room.getRoomNumber());

            int rowsUpdated = stmt.executeUpdate();

            return rowsUpdated > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // =========================================
// Delete Room by Room Number
// =========================================
    public boolean deleteRoom(String roomNumber) {
        String sql = "DELETE FROM rooms WHERE room_number = ?";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, roomNumber);

            int rowsDeleted = stmt.executeUpdate();

            return rowsDeleted > 0; // Returns true if a row was deleted

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }



    public List<Room> getAllRooms() {

        List<Room> roomList = new ArrayList<>();

        String sql = "SELECT * FROM rooms ORDER BY room_number ASC";

        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                Room room = new Room(
                        rs.getString("room_number"),
                        rs.getString("room_type"),
                        rs.getDouble("price"),
                        rs.getString("description"),
                        rs.getString("image"),
                        rs.getBoolean("is_available")
                );

                roomList.add(room);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return roomList;
    }

    public Room getRoomById(int roomId) {

        String sql = "SELECT * FROM rooms WHERE id = ?";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setInt(1, roomId);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {

                    return new Room(
                            rs.getInt("id"),
                            rs.getString("room_number"),
                            rs.getString("room_type"),
                            rs.getDouble("price"),
                            rs.getString("description"),
                            rs.getString("image"),
                            rs.getBoolean("is_available")
                    );
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // =========================================
// Get Available Rooms Only (Customer)
// =========================================
    public List<Room> getAvailableRooms() {

        List<Room> roomList = new ArrayList<>();

        String sql = "SELECT * FROM rooms WHERE is_available = TRUE ORDER BY room_number ASC";

        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                Room room = new Room(
                        rs.getInt("id"),
                        rs.getString("room_number"),
                        rs.getString("room_type"),
                        rs.getDouble("price"),
                        rs.getString("description"),
                        rs.getString("image"),
                        rs.getBoolean("is_available")
                );

                roomList.add(room);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return roomList;
    }


}