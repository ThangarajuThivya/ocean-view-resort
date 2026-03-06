package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Room;
import com.oceanview.service.RoomService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

import java.io.IOException;
import java.sql.Connection;

@WebServlet("/ReservationForm")
public class ReservationFormController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roomIdParam = request.getParameter("roomId");

        if (roomIdParam == null) {
            response.sendRedirect("CustomerRooms");
            return;
        }

        int roomId = Integer.parseInt(roomIdParam);

        try (Connection conn = DBConnection.getConnection()) {

            RoomService roomService = new RoomService(conn);

            // ✅ THIS LINE IS CORRECT HERE
            Room room = roomService.getRoomById(roomId);

            if (room == null) {
                response.sendRedirect("CustomerRooms");
                return;
            }

            request.setAttribute("room", room);
            request.getRequestDispatcher("reservation-form.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}