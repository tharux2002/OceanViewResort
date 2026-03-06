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

@WebServlet("/AddRoomServlet")
public class AddRoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. Get parameters from JSP
        String roomNum = request.getParameter("roomNum");
        String type = request.getParameter("type");
        String climate = request.getParameter("climate");
        String priceStr = request.getParameter("price");
        String bedType = request.getParameter("bedType");
        String status = request.getParameter("status");

        double price = Double.parseDouble(priceStr);

        Connection con = null;
        PreparedStatement pst = null;

        try {
            con = DBConnection.getConnection();
            
            // 2. SQL Query (Make sure your table 'rooms' exists)
            String sql = "INSERT INTO rooms (room_number, room_type, climate, price, bed_type, status) VALUES (?, ?, ?, ?, ?, ?)";
            
            pst = con.prepareStatement(sql);
            pst.setString(1, roomNum);
            pst.setString(2, type);
            pst.setString(3, climate);
            pst.setDouble(4, price);
            pst.setString(5, bedType);
            pst.setString(6, status);

            int result = pst.executeUpdate();

            // 3. Redirect back with status
            if (result > 0) {
                response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=room_success");
            } else {
                response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=room_error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=room_error");
        } finally {
            try {
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (Exception e) { e.printStackTrace(); }
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/Views/add_room.jsp");
    }
}