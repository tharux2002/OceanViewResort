<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<%
    // Form එකෙන් එන සියලුම parameters ලබාගැනීම
    String id = request.getParameter("roomId");
    String roomNo = request.getParameter("roomNumber");
    String roomType = request.getParameter("roomType");
    String climate = request.getParameter("climate");
    String bedType = request.getParameter("bedType");
    String price = request.getParameter("price");
    String status = request.getParameter("status");

    try (Connection con = DBConnection.getConnection()) {
        // SQL Query එකට අලුත් columns (room_type, climate, bed_type) ඇතුළත් කිරීම
        String sql = "UPDATE rooms SET room_number=?, room_type=?, climate=?, bed_type=?, price=?, status=? WHERE id=?";
        
        PreparedStatement ps = con.prepareStatement(sql);
        
        // පිළිවෙළට values set කිරීම
        ps.setString(1, roomNo);
        ps.setString(2, roomType);
        ps.setString(3, climate);
        ps.setString(4, bedType);
        
        // Price එක double එකක් නිසා setDouble පාවිච්චි කිරීම වඩාත් ආරක්ෂිතයි
        ps.setDouble(5, Double.parseDouble(price));
        
        ps.setString(6, status);
        
        // ID එක integer එකක් නිසා setInt පාවිච්චි කිරීම
        ps.setInt(7, Integer.parseInt(id));
        
        int i = ps.executeUpdate();
        
        if(i > 0) {
            // සාර්ථක නම් dashboard එකට redirect කිරීම
            response.sendRedirect("admin_dashboard.jsp?status=success");
        } else {
            response.sendRedirect("admin_dashboard.jsp?status=error");
        }
    } catch(Exception e) {
        // Error එකක් ආවොත් dashboard එකටම ගිහින් error එක පෙන්වන්න
        response.sendRedirect("admin_dashboard.jsp?status=error&msg=" + e.getMessage());
    }
%>