package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.model.Bill;
import com.oceanview.service.BillService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/AdminBills")
public class AdminBillsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Connection conn = DBConnection.getConnection();

            BillService billService = new BillService(conn);

            List<Bill> bills = billService.getAllBills();

            request.setAttribute("bills", bills);

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("admin-bills.jsp");

            dispatcher.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error", e.getMessage());

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("error.jsp");

            dispatcher.forward(request, response);
        }
    }
}