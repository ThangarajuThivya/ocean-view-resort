package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.service.ReservationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;

@WebServlet("/DeleteReservation")
public class DeleteReservationController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect("AdminReservations");
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {

            int reservationId = Integer.parseInt(idStr);

            ReservationService reservationService = new ReservationService(conn);

            boolean deleted = reservationService.deleteReservation(reservationId);

            if (!deleted) {
                System.out.println("Failed to delete reservation with ID: " + reservationId);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Redirect back to reservations page
        response.sendRedirect("AdminReservations");
    }
}