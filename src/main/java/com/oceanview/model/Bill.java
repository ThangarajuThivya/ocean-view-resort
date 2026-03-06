package com.oceanview.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Bill {

    private int id;
    private int reservationId;
    private BigDecimal amount;
    private LocalDateTime createdAt;

    // =========================
    // Constructors
    // =========================
    public Bill() {}

    public Bill(int reservationId, BigDecimal amount) {
        this.reservationId = reservationId;
        this.amount = amount;
        this.createdAt = LocalDateTime.now();
    }

    // =========================
    // Getters & Setters
    // =========================
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getReservationId() { return reservationId; }
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }

    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}