package com.oceanview.model;

public class Room {
    private String roomNum;
    private String type;
    private String climate;
    private double price;
    private String bedType;
    private String status;

    public Room(String roomNum, String type, String climate, double price, String bedType, String status) {
        this.roomNum = roomNum;
        this.type = type;
        this.climate = climate;
        this.price = price;
        this.bedType = bedType;
        this.status = status;
    }

    // Getters
    public String getRoomNum() { return roomNum; }
    public String getType() { return type; }
    public String getClimate() { return climate; }
    public double getPrice() { return price; }
    public String getBedType() { return bedType; }
    public String getStatus() { return status; }
}