<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<%
    request.setCharacterEncoding("UTF-8");
    String id = request.getParameter("guest_id");
    String name = request.getParameter("name");
    String passport = request.getParameter("passport_id");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");

    if (id != null && name != null) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE guests SET name=?, passport_id=?, email=?, phone=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, passport);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setInt(5, Integer.parseInt(id));
            
            int result = ps.executeUpdate();
            
            if (result > 0) {
                response.sendRedirect("reception_dashboard.jsp?status=success");
            } else {
                response.sendRedirect("reception_dashboard.jsp?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("reception_dashboard.jsp?status=error");
        }
    }
%>