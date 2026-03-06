package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Room;
import com.oceanview.service.RoomService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.util.List;

@WebServlet({"/RoomController", "/CustomerRooms"})
@MultipartConfig
public class RoomController extends HttpServlet {

    private static final String UPLOAD_DIR = "images/rooms";

    // =========================
    // HANDLE GET REQUESTS
    // =========================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String servletPath = request.getServletPath();
        String action = request.getParameter("action");

        try (Connection conn = DBConnection.getConnection()) {

            RoomService roomService = new RoomService(conn);

            // ========================================
            // CUSTOMER VIEW (ONLY AVAILABLE ROOMS)
            // ========================================
            if ("/CustomerRooms".equalsIgnoreCase(servletPath)) {

                List<Room> availableRooms = roomService.getAvailableRooms();

                if (availableRooms == null) {
                    availableRooms = java.util.Collections.emptyList();
                }

                request.setAttribute("roomList", availableRooms);
                request.getRequestDispatcher("customer-rooms.jsp")
                        .forward(request, response);
                return;
            }

            // ========================================
            // ADMIN VIEW
            // ========================================
            if ("view".equalsIgnoreCase(action)) {

                List<Room> roomList = roomService.getAllRooms();

                if (roomList == null) {
                    roomList = java.util.Collections.emptyList();
                }

                request.setAttribute("roomList", roomList);
                request.getRequestDispatcher("room-list.jsp")
                        .forward(request, response);
            } else {
                request.getRequestDispatcher("add-room.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to load rooms: " + e.getMessage());
            request.getRequestDispatcher("customer-rooms.jsp")
                    .forward(request, response);
        }
    }

    // =========================
    // HANDLE POST REQUESTS (ADMIN)
    // =========================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try (Connection conn = DBConnection.getConnection()) {

            RoomService roomService = new RoomService(conn);

            if ("update".equalsIgnoreCase(action)) {
                handleUpdate(request, response, roomService);
            } else if ("delete".equalsIgnoreCase(action)) {
                handleDelete(request, response, roomService);
            } else {
                handleAdd(request, response, roomService);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to process request: " + e.getMessage());
            request.getRequestDispatcher("room-list.jsp").forward(request, response);
        }
    }

    // =========================
    // ADD ROOM
    // =========================
    private void handleAdd(HttpServletRequest request, HttpServletResponse response, RoomService roomService)
            throws ServletException, IOException {

        try {
            String roomType = request.getParameter("roomType");
            double price = Double.parseDouble(request.getParameter("price"));
            String description = request.getParameter("description");
            boolean available = request.getParameter("available") != null;

            Part filePart = request.getPart("imageFile");
            String imagePath = "";

            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                filePart.write(uploadPath + File.separator + fileName);
                imagePath = UPLOAD_DIR + "/" + fileName;
            }

            boolean success = roomService.addRoom(roomType, price, description, imagePath, available);

            if (success) {
                response.sendRedirect("RoomController?action=view");
            } else {
                request.setAttribute("error", "Failed to add room.");
                request.getRequestDispatcher("add-room.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error adding room: " + e.getMessage());
            request.getRequestDispatcher("add-room.jsp").forward(request, response);
        }
    }

    // =========================
    // UPDATE ROOM
    // =========================
    private void handleUpdate(HttpServletRequest request, HttpServletResponse response, RoomService roomService)
            throws ServletException, IOException {

        try {
            String roomNumber = request.getParameter("roomNumber");
            String roomType = request.getParameter("roomType");
            double price = Double.parseDouble(request.getParameter("price"));
            String description = request.getParameter("description");
            boolean available = request.getParameter("available") != null;

            String imagePath = request.getParameter("existingImage");

            Part filePart = request.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                filePart.write(uploadPath + File.separator + fileName);
                imagePath = UPLOAD_DIR + "/" + fileName;
            }

            boolean success = roomService.updateRoom(roomNumber, roomType, price, description, imagePath, available);

            if (success) {
                response.sendRedirect("RoomController?action=view");
            } else {
                request.setAttribute("error", "Failed to update room.");
                request.getRequestDispatcher("edit-room.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating room: " + e.getMessage());
            request.getRequestDispatcher("edit-room.jsp").forward(request, response);
        }
    }

    // =========================
    // DELETE ROOM
    // =========================
    private void handleDelete(HttpServletRequest request, HttpServletResponse response, RoomService roomService)
            throws ServletException, IOException {

        try {
            String roomNumber = request.getParameter("roomNumber");

            boolean success = roomService.deleteRoom(roomNumber);

            response.sendRedirect("RoomController?action=view");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error deleting room: " + e.getMessage());
            request.getRequestDispatcher("room-list.jsp").forward(request, response);
        }
    }
}