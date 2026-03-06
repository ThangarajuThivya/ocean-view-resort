package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.*;
import com.oceanview.service.ReservationService;
import com.oceanview.service.RoomService;
import com.oceanview.service.BillService;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/BookRoom")
public class ReservationController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conn = DBConnection.getConnection()) {

            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("loggedUser");

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            int userId = user.getId();
            int roomId = Integer.parseInt(request.getParameter("roomId"));

            LocalDate checkIn = LocalDate.parse(request.getParameter("checkIn"));
            LocalDate checkOut = LocalDate.parse(request.getParameter("checkOut"));

            int guests = Integer.parseInt(request.getParameter("guests"));
            String specialRequests = request.getParameter("specialRequests");

            // =========================
            // Get Room Info
            // =========================
            RoomService roomService = new RoomService(conn);
            Room room = roomService.getRoomById(roomId);

            if (room == null) {
                request.setAttribute("error", "Room not found");
                request.getRequestDispatcher("reservation-form.jsp")
                        .forward(request, response);
                return;
            }

            // Calculate total nights and amount
            long nights = ChronoUnit.DAYS.between(checkIn, checkOut);
            if (nights <= 0) nights = 1;

            BigDecimal totalAmount = BigDecimal.valueOf(room.getPrice())
                    .multiply(BigDecimal.valueOf(nights));

            // =========================
            // Create Reservation
            // =========================
            Reservation reservation = new Reservation();
            reservation.setUserId(userId);
            reservation.setRoomId(roomId);
            reservation.setCheckIn(checkIn);
            reservation.setCheckOut(checkOut);
            reservation.setGuests(guests);
            reservation.setTotalAmount(totalAmount);
            reservation.setSpecialRequests(specialRequests);
            reservation.setStatus(ReservationStatus.PENDING);
            reservation.setPaymentStatus(PaymentStatus.UNPAID);

            ReservationService reservationService = new ReservationService(conn);
            int reservationId = reservationService.createReservation(reservation);

            if (reservationId > 0) {

                // =========================
                // Auto-create Bill
                // =========================
                BillService billService = new BillService(conn);
                Bill bill = new Bill(reservationId, totalAmount);
                int billId = billService.createBill(bill);

                // Pass reservationId and billId to JSP
                request.setAttribute("reservationId", reservationId);
                request.setAttribute("billId", billId);

                request.getRequestDispatcher("booking-success.jsp")
                        .forward(request, response);

            } else {
                request.setAttribute("error", "Booking failed");
                request.getRequestDispatcher("reservation-form.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("reservation-form.jsp")
                    .forward(request, response);
        }
    }
}