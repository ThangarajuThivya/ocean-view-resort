package com.oceanview.service;

import com.oceanview.dao.BillDAO;
import com.oceanview.model.Bill;

import java.sql.Connection;
import java.util.List;

public class BillService {

    private BillDAO billDAO;

    public BillService(Connection connection) {
        this.billDAO = new BillDAO(connection);
    }

    public int createBill(Bill bill) {
        return billDAO.insertBill(bill);
    }

    public Bill getBillByReservationId(int reservationId) {
        return billDAO.getBillByReservationId(reservationId);
    }
    public List<Bill> getAllBills() {
        return billDAO.getAllBills();
    }

    // ✅ ADD THIS METHOD
    public boolean deleteBill(int billId) {
        return billDAO.deleteBill(billId);
    }

}