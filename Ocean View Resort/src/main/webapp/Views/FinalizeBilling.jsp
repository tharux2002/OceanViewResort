<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<%
    String bidStr = request.getParameter("bid");
    String extraChargesStr = request.getParameter("extra_charges");
    String newRoomIdStr = request.getParameter("new_room_id");
    String action = request.getParameter("action");

    if (bidStr != null && !bidStr.isEmpty()) {
        try (Connection con = DBConnection.getConnection()) {
            int bid = Integer.parseInt(bidStr);
            double extra = (extraChargesStr != null && !extraChargesStr.isEmpty()) ? Double.parseDouble(extraChargesStr) : 0;
            con.setAutoCommit(false); 

            // 1. පරණ room එකේ ID එක ලබා ගැනීම
            int oldRoomId = -1;
            PreparedStatement psOld = con.prepareStatement("SELECT room_id FROM bookings WHERE id = ?");
            psOld.setInt(1, bid);
            ResultSet rsOld = psOld.executeQuery();
            if(rsOld.next()) { 
                oldRoomId = rsOld.getInt("room_id"); 
            }

            // --- 2. CANCEL ACTION (අලුතෙන් එකතු කළ කොටස) ---
            if ("cancel".equals(action)) {
                if (oldRoomId != -1) {
                    // Room එක නිදහස් කිරීම
                    PreparedStatement psFreeRoom = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE id = ?");
                    psFreeRoom.setInt(1, oldRoomId);
                    psFreeRoom.executeUpdate();
                }

                // Booking එක Delete කිරීම
                PreparedStatement psDelBook = con.prepareStatement("DELETE FROM bookings WHERE id = ?");
                psDelBook.setInt(1, bid);
                psDelBook.executeUpdate();

                con.commit();
                response.sendRedirect("reception_dashboard.jsp?status=success");
                return; // ඊළඟ logic වලට යන්නේ නැතුව මෙතනින් නවත්තනවා
            }

            // --- 3. UPDATE/SWAP LOGIC ---
            if (newRoomIdStr != null && !newRoomIdStr.isEmpty()) {
                int newRoomId = Integer.parseInt(newRoomIdStr);
                
                // Booking record එකේ room_id update කිරීම
                PreparedStatement psUp = con.prepareStatement("UPDATE bookings SET extra_charges = ?, room_id = ? WHERE id = ?");
                psUp.setDouble(1, extra);
                psUp.setInt(2, newRoomId);
                psUp.setInt(3, bid);
                psUp.executeUpdate();

                // පැරණි Room එක නිදහස් කිරීම
                PreparedStatement psR1 = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE id = ?");
                psR1.setInt(1, oldRoomId);
                psR1.executeUpdate();

                // නව Room එක Occupied කිරීම
                PreparedStatement psR2 = con.prepareStatement("UPDATE rooms SET status = 'Occupied' WHERE id = ?");
                psR2.setInt(1, newRoomId);
                psR2.executeUpdate();
                
                oldRoomId = newRoomId; 
            } else {
                // Extra charges පමණක් update කිරීම
                PreparedStatement psEx = con.prepareStatement("UPDATE bookings SET extra_charges = ? WHERE id = ?");
                psEx.setDouble(1, extra);
                psEx.setInt(2, bid);
                psEx.executeUpdate();
            }

            // --- 4. CHECKOUT LOGIC ---
            if ("checkout".equals(action)) {
                PreparedStatement psFinRoom = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE id = ?");
                psFinRoom.setInt(1, oldRoomId);
                psFinRoom.executeUpdate();

                PreparedStatement psFinBook = con.prepareStatement("UPDATE bookings SET status = 'Checked-out' WHERE id = ?");
                psFinBook.setInt(1, bid);
                psFinBook.executeUpdate();
            }

            con.commit(); 

            if ("checkout".equals(action)) {
                response.sendRedirect("generate_bill.jsp?bid=" + bid);
            } else {
                response.sendRedirect("reception_dashboard.jsp?status=success");
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>