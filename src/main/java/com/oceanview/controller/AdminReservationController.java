package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Reservation;
import com.oceanview.service.ReservationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.RequestDispatcher;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/AdminReservations")
public class AdminReservationController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conn = DBConnection.getConnection()) {

            ReservationService reservationService = new ReservationService(conn);

            // Get all reservations (core info only)
            List<Reservation> reservations = reservationService.getAllReservations();

            request.setAttribute("reservations", reservations);

            RequestDispatcher dispatcher = request.getRequestDispatcher("admin-reservations.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading reservations: " + e.getMessage());
        }
    }
}