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

@WebServlet("/AddGuestServlet")
public class AddGuestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Form eken ena data ganna
        String name = request.getParameter("guestName");
        String passport = request.getParameter("passport");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        Connection con = null;
        PreparedStatement pst = null;

        try {
            con = DBConnection.getConnection();
            
            // Database query eka (Guests table eka balanna)
            // SQL: INSERT INTO guests (name, passport_id, email, phone) VALUES (?, ?, ?, ?)
            String sql = "INSERT INTO guests (name, passport_id, email, phone) VALUES (?, ?, ?, ?)";
            
            pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, passport);
            pst.setString(3, email);
            pst.setString(4, phone);

            int rowCount = pst.executeUpdate();

            if (rowCount > 0) {
                // Success unoth Dashboard ekata status=success kiyala yawanna
                response.sendRedirect(request.getContextPath() + "/Views/reception_dashboard.jsp?status=success");
            } else {
                response.sendRedirect(request.getContextPath() + "/Views/reception_dashboard.jsp?status=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            // Error ekak awoth status=error kiyala yawanna
            response.sendRedirect(request.getContextPath() + "/Views/reception_dashboard.jsp?status=error");
        } finally {
            try {
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}