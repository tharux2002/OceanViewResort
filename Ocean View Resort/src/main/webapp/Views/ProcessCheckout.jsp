<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>
<%
    String bid = request.getParameter("bid");
    if (bid != null) {
        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);
            
            // 1. Get Room ID first
            int roomId = -1;
            PreparedStatement psGetRoom = con.prepareStatement("SELECT room_id FROM bookings WHERE id = ?");
            psGetRoom.setInt(1, Integer.parseInt(bid));
            ResultSet rs = psGetRoom.executeQuery();
            if(rs.next()) roomId = rs.getInt("room_id");

            // 2. Update Booking Status
            PreparedStatement ps1 = con.prepareStatement("UPDATE bookings SET status = 'Checked-out' WHERE id = ?");
            ps1.setInt(1, Integer.parseInt(bid));
            ps1.executeUpdate();

            // 3. Update Room Status to Available
            if(roomId != -1) {
                PreparedStatement ps2 = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE id = ?");
                ps2.setInt(1, roomId);
                ps2.executeUpdate();
            }

            con.commit();
            out.print("success");
        } catch (Exception e) {
            out.print("error");
        }
    }
%>