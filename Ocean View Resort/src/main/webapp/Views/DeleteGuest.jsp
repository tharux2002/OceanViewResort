<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<%
    String id = request.getParameter("id");
    
    if (id != null) {
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            // Transaction එකක් විදිහට පටන් ගන්නවා (වැඩේ හරියටම වුණොත් විතරක් save වෙන්න)
            con.setAutoCommit(false);

            // 1. මුලින්ම බලනවා දැනට Hotel එකේ ඉන්න (Active) කෙනෙක්ද කියලා
            String checkActiveSql = "SELECT COUNT(*) FROM bookings WHERE guest_id = ? AND status != 'Checked-out' AND status != 'Cancelled'";
            PreparedStatement psCheck = con.prepareStatement(checkActiveSql);
            psCheck.setInt(1, Integer.parseInt(id));
            ResultSet rs = psCheck.executeQuery();
            
            if (rs.next() && rs.getInt(1) > 0) {
                // දැනට ඉන්න Guest කෙනෙක් නම් මකන්න දෙන්න එපා
                response.sendRedirect("reception_dashboard.jsp?status=error&msg=active_booking");
                return;
            }

            // 2. Guest ට අදාළ සියලුම පරණ Booking records මකා දමන්න (Foreign key error එක එන්නේ මෙතන නිසයි)
            String deleteBookingsSql = "DELETE FROM bookings WHERE guest_id = ?";
            PreparedStatement psDeleteBookings = con.prepareStatement(deleteBookingsSql);
            psDeleteBookings.setInt(1, Integer.parseInt(id));
            psDeleteBookings.executeUpdate();

            // 3. දැන් Guest ව මකා දමන්න
            String deleteGuestSql = "DELETE FROM guests WHERE id = ?";
            PreparedStatement psDeleteGuest = con.prepareStatement(deleteGuestSql);
            psDeleteGuest.setInt(1, Integer.parseInt(id));
            int result = psDeleteGuest.executeUpdate();
            
            if (result > 0) {
                con.commit(); // ඔක්කොම හරි නම් Database එකට Save කරන්න
                response.sendRedirect("reception_dashboard.jsp?status=success");
            } else {
                con.rollback();
                response.sendRedirect("reception_dashboard.jsp?status=error");
            }
        } catch (Exception e) {
            if (con != null) { try { con.rollback(); } catch(SQLException ex) {} }
            e.printStackTrace();
            // Error එක මොකක්ද කියලා හරියටම බලාගන්න පහත ලයින් එක පාවිච්චි කරන්න පුළුවන් (Debug වලට විතරයි)
            // out.println("Error: " + e.getMessage()); 
            response.sendRedirect("reception_dashboard.jsp?status=error");
        } finally {
            if (con != null) { try { con.close(); } catch(SQLException ex) {} }
        }
    } else {
        response.sendRedirect("reception_dashboard.jsp");
    }
%>