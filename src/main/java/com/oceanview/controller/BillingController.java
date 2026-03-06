package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Bill;
import com.oceanview.service.BillService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.Connection;

@WebServlet("/Billing")
public class BillingController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String reservationIdParam = request.getParameter("reservationId");
        if (reservationIdParam == null) {
            response.sendRedirect("CustomerRooms");
            return;
        }

        int reservationId = Integer.parseInt(reservationIdParam);

        try (Connection conn = DBConnection.getConnection()) {
            BillService billService = new BillService(conn);
            Bill bill = billService.getBillByReservationId(reservationId);

            if (bill == null) {
                request.setAttribute("error", "No bill found for this reservation.");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }

            request.setAttribute("bill", bill);
            request.getRequestDispatcher("bill-view.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}