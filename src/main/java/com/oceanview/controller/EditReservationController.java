package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Reservation;
import com.oceanview.model.ReservationStatus;
import com.oceanview.model.PaymentStatus;
import com.oceanview.service.ReservationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.time.LocalDate;

@WebServlet("/EditReservation")
public class EditReservationController extends HttpServlet {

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
            Reservation res = reservationService.getReservationById(reservationId);

            if (res != null) {
                request.setAttribute("reservation", res);
                request.getRequestDispatcher("edit-reservation.jsp").forward(request, response);
            } else {
                response.sendRedirect("AdminReservations");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminReservations");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conn = DBConnection.getConnection()) {

            int reservationId = Integer.parseInt(request.getParameter("id"));
            LocalDate checkIn = LocalDate.parse(request.getParameter("checkIn"));
            LocalDate checkOut = LocalDate.parse(request.getParameter("checkOut"));
            int guests = Integer.parseInt(request.getParameter("guests"));
            String status = request.getParameter("status");
            String paymentStatus = request.getParameter("paymentStatus");

            ReservationService reservationService = new ReservationService(conn);
            Reservation res = reservationService.getReservationById(reservationId);

            if (res != null) {
                res.setCheckIn(checkIn);
                res.setCheckOut(checkOut);
                res.setGuests(guests);
                res.setStatus(ReservationStatus.valueOf(status));
                res.setPaymentStatus(PaymentStatus.valueOf(paymentStatus));

                reservationService.updateReservation(res);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("AdminReservations");
    }
}