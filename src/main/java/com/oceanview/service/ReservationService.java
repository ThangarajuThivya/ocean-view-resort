package com.oceanview.service;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.Reservation;

import java.sql.Connection;
import java.util.List;

public class ReservationService {

    private ReservationDAO reservationDAO;

    public ReservationService(Connection connection) {
        this.reservationDAO = new ReservationDAO(connection);
    }

    // Create reservation only (NO BILLING)
    public int createReservation(Reservation reservation) {

        if (reservation == null) {
            return -1;
        }

        int reservationId = reservationDAO.insertReservation(reservation);

        if (reservationId <= 0) {
            return -1;
        }

        return reservationId;
    }

    // ✅ New method to fetch all reservations
    public List<Reservation> getAllReservations() {
        return reservationDAO.getAllReservations();
    }

    public boolean deleteReservation(int reservationId) {
        return reservationDAO.deleteReservation(reservationId);
    }

    public Reservation getReservationById(int id) {
        return reservationDAO.getReservationById(id);
    }

    public boolean updateReservation(Reservation reservation) {
        return reservationDAO.updateReservation(reservation);
    }
}