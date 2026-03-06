package com.oceanview.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.oceanview.util.DBConnection;

@WebServlet("/AddBookingServlet")
public class AddBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
       
        String guestId = request.getParameter("guestId");
        String roomId = request.getParameter("roomId");
        String checkIn = request.getParameter("checkIn");
        String checkOut = request.getParameter("checkOut");

        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); 

          
            String bookingSql = "INSERT INTO bookings (guest_id, room_id, check_in, check_out, status) VALUES (?, ?, ?, ?, 'Confirmed')";
            PreparedStatement pst1 = con.prepareStatement(bookingSql);
            pst1.setString(1, guestId);
            pst1.setString(2, roomId);
            pst1.setString(3, checkIn);
            pst1.setString(4, checkOut);
            pst1.executeUpdate();

            // 2. Room eka 'Booked' kiyala update karanna (ethakota ayeth eka form eke pennanne na)
            String roomUpdateSql = "UPDATE rooms SET status = 'Booked' WHERE id = ?";
            PreparedStatement pst2 = con.prepareStatement(roomUpdateSql);
            pst2.setString(1, roomId);
            pst2.executeUpdate();

            con.commit(); // Database ekata save karanna
            response.sendRedirect(request.getContextPath() + "/Views/reception_dashboard.jsp?status=success");

        } catch (Exception e) {
            if (con != null) try { con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Views/reception_dashboard.jsp?status=error");
        } finally {
            try { if (con != null) con.close(); } catch (Exception e) { e.printStackTrace(); }
        }
    }
}