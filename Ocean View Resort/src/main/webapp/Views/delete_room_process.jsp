<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<%
    String id = request.getParameter("id");

    if (id != null && !id.isEmpty()) {
        Connection con = null;
        PreparedStatement psDeleteBookings = null;
        PreparedStatement psDeleteRoom = null;

        try {
            con = DBConnection.getConnection();
            
            // Transaction එකක් විදිහට වැඩේ පටන් ගමු (ආරක්ෂිත වෙන්න)
            con.setAutoCommit(false);

            // 1. මුලින්ම මේ Room එකට අදාළව තියෙන පරණ සියලුම Bookings මකා දාන්න
            // එතකොට තමයි Foreign Key Constraint එක නැති වෙන්නේ
            String deleteBookingsSql = "DELETE FROM bookings WHERE room_id = ?";
            psDeleteBookings = con.prepareStatement(deleteBookingsSql);
            psDeleteBookings.setString(1, id);
            psDeleteBookings.executeUpdate();

            // 2. දැන් අදාළ Room එක මකා දාන්න
            String deleteRoomSql = "DELETE FROM rooms WHERE id = ?";
            psDeleteRoom = con.prepareStatement(deleteRoomSql);
            psDeleteRoom.setString(1, id);
            int result = psDeleteRoom.executeUpdate();

            if (result > 0) {
                con.commit(); // පියවර දෙකම සාර්ථක නම් විතරක් Save කරන්න
                response.sendRedirect("admin_dashboard.jsp?status=success");
            } else {
                con.rollback();
                response.sendRedirect("admin_dashboard.jsp?status=error");
            }

        } catch (Exception e) {
            if (con != null) {
                try { con.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?status=error");
        } finally {
            if (psDeleteBookings != null) psDeleteBookings.close();
            if (psDeleteRoom != null) psDeleteRoom.close();
            if (con != null) con.close();
        }
    } else {
        response.sendRedirect("admin_dashboard.jsp");
    }
%>