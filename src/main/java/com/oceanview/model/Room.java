package com.oceanview.model;

public class Room {

    private int id;
    private String roomNumber;
    private String roomType;
    private double price;
    private String description;
    private String image;
    private boolean available;

    // =========================
    // Constructors
    // =========================

    public Room() {
    }

    public Room(String roomNumber, String roomType, double price,
                String description, String image, boolean available) {
        this.roomNumber = roomNumber;
        this.roomType = roomType;
        this.price = price;
        this.description = description;
        this.image = image;
        this.available = available;
    }

    public Room(int id, String roomNumber, String roomType, double price,
                String description, String image, boolean available) {
        this.id = id;
        this.roomNumber = roomNumber;
        this.roomType = roomType;
        this.price = price;
        this.description = description;
        this.image = image;
        this.available = available;
    }

    // =========================
    // Getters and Setters
    // =========================

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }


    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }


    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }


    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }


    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }


    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }


    public boolean isAvailable() {
        return available;
    }

    public void setAvailable(boolean available) {
        this.available = available;
    }
}