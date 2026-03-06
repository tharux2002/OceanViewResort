package com.oceanview.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.oceanview.util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        
        // --- MANUAL ADMIN LOGIN START ---
        // මෙතැනදී Database එකට යන්නේ නැතුව මුලින්ම Admin ද කියලා බලනවා
        if ("admin".equals(user) && "12345".equals(pass)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", "Administrator");
            session.setAttribute("role", "admin");
            response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp");
            return; // Admin නම් මෙතනින් ඉවරයි, පල්ලෙහා Database එකට යන්නේ නැහැ
        }
        // --- MANUAL ADMIN LOGIN END ---

        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            // ඔයාගේ පරණ SQL එක සහ logic එක ඒ විදිහටම මෙතන තියෙනවා
            String sql = "SELECT role FROM staff WHERE username=? AND password=?";
            pst = con.prepareStatement(sql);
            pst.setString(1, user);
            pst.setString(2, pass);
            
            rs = pst.executeQuery();

            if (rs.next()) {
                String role = rs.getString("role");
                
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("role", role);

                if (role.equalsIgnoreCase("admin")) {
                    response.sendRedirect(request.getContextPath() + "/Views/admin_dashboard.jsp");
                } else if (role.equalsIgnoreCase("reception")) {
                    response.sendRedirect(request.getContextPath() + "/Views/reception_dashboard.jsp");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/Views/login.jsp?error=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Views/login.jsp?error=true");
        } finally {
            try { if (rs != null) rs.close(); if (pst != null) pst.close(); if (con != null) con.close(); } 
            catch (Exception e) { e.printStackTrace(); }
        }
    }
}