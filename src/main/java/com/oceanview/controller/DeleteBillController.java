package com.oceanview.controller;

import com.oceanview.config.DBConnection;
import com.oceanview.service.BillService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;

@WebServlet("/DeleteBill")
public class DeleteBillController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int billId = Integer.parseInt(request.getParameter("id"));

            Connection conn = DBConnection.getConnection();

            BillService billService = new BillService(conn);

            billService.deleteBill(billId);

            response.sendRedirect("AdminBills");

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}