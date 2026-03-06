<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.oceanview.util.DBConnection" %>
<%
    String bid = request.getParameter("bid");
    String responseJson = "{}"; 
    
    try (Connection con = DBConnection.getConnection()) {
        // මෙහිදී b.extra_charges ද Query එකට ඇතුළත් කර ඇත
        String sql = "SELECT g.name, r.room_number, r.price, b.extra_charges " +
                     "FROM bookings b JOIN guests g ON b.guest_id = g.id " +
                     "JOIN rooms r ON b.room_id = r.id " +
                     "WHERE b.id = ? AND b.status != 'Checked-out'";
        
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(bid));
        ResultSet rs = ps.executeQuery();
        
        if(rs.next()) {
            String name = rs.getString("name");
            String room = rs.getString("room_number");
            double price = rs.getDouble("price");
            double extra = rs.getDouble("extra_charges"); // Database එකේ ඇති අලුත්ම extra charge එක ලබාගැනීම
            
            // JSON එකට extra අගයද ඇතුළත් කරන්න
            responseJson = "{" +
                "\"name\": \"" + name + "\"," +
                "\"room\": \"" + room + "\"," +
                "\"price\": " + price + "," +
                "\"extra\": " + extra +
            "}";
        } else {
            responseJson = "{\"error\": \"Not Found\"}";
        }
    } catch(Exception e) {
        responseJson = "{\"error\": \"" + e.getMessage().replace("\"", "'") + "\"}";
    }
    
    out.print(responseJson);
%>