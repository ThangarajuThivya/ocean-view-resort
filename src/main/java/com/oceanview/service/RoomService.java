package com.oceanview.service;

import com.oceanview.dao.RoomDAO;
import com.oceanview.model.Room;

import java.sql.Connection;
import java.util.List;

public class RoomService {

    private RoomDAO roomDAO;

    // Constructor
    public RoomService(Connection connection) {
        this.roomDAO = new RoomDAO(connection);
    }

    // =========================================
    // Add Room (Auto Generate Room Number)
    // =========================================
    public boolean addRoom(String roomType,
                           double price,
                           String description,
                           String image,
                           boolean available) {

        // Basic validation
        if (roomType == null || roomType.isEmpty()) {
            System.out.println("Room type is required");
            return false;
        }

        if (price <= 0) {
            System.out.println("Price must be greater than 0");
            return false;
        }

        // ✅ Auto generate 3-digit room number
        String roomNumber = roomDAO.generateNextRoomNumber();

        // Create Room object
        Room room = new Room(roomNumber, roomType, price, description, image, available);

        // Insert into database
        return roomDAO.insertRoom(room);
    }

    // =========================================
    // Update Room
    // =========================================
    public boolean updateRoom(String roomNumber,
                              String roomType,
                              double price,
                              String description,
                              String image,
                              boolean available) {

        if (roomNumber == null || roomNumber.isEmpty()) {
            System.out.println("Room number is required");
            return false;
        }

        Room room = new Room(roomNumber, roomType, price, description, image, available);
        return roomDAO.updateRoom(room);
    }

    // =========================================
// Delete Room by Room Number
// =========================================
    public boolean deleteRoom(String roomNumber) {

        if (roomNumber == null || roomNumber.isEmpty()) {
            System.out.println("Room number is required to delete");
            return false;
        }

        return roomDAO.deleteRoom(roomNumber);
    }


    // =========================================
// Get All Rooms
// =========================================
    public List<Room> getAllRooms() {

        List<Room> rooms = roomDAO.getAllRooms();

        if (rooms == null || rooms.isEmpty()) {
            System.out.println("No rooms found in the system.");
        }

        return rooms;
    }

    public Room getRoomById(int roomId) throws Exception {
        return roomDAO.getRoomById(roomId);
    }

    public Room getRoomByNumber(String roomNumber) {
        return null;
    }


    // =========================================
// Get Available Rooms (Customer)
// =========================================
    public List<Room> getAvailableRooms() {
        return roomDAO.getAvailableRooms();
    }
}