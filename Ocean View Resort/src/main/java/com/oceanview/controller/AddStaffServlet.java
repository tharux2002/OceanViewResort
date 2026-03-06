package com.oceanview.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.oceanview.util.DBConnection;
import com.oceanview.model.Staff;

@WebServlet("/AddStaffServlet")
public class AddStaffServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String pass = request.getParameter("password");
        String role = request.getParameter("role");

        Connection con = null;
        PreparedStatement pst = null;

        try {
            con = DBConnection.getConnection();
            
            // Validate connection
            if (con == null) {
                System.out.println("ERROR: Database connection is NULL. Check XAMPP/MySQL.");
                response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=error");
                return;
            }

            // Verify table name matches your DB exactly
            String sql = "INSERT INTO staff (username, password, role) VALUES (?, ?, ?)";
            
            pst = con.prepareStatement(sql);
            pst.setString(1, username);
            pst.setString(2, pass);
            pst.setString(3, role);

            int rowCount = pst.executeUpdate();

            if (rowCount > 0) {
                System.out.println("Success: Data stored for user: " + username);
                response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=success");
            } else {
                System.out.println("Failure: No rows affected.");
                response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=error");
            }

        } catch (SQLException e) {
            System.out.println("SQL Error: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=error");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp?status=error");
        } finally {
            try {
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/Views/add_staff.jsp");
    }
}