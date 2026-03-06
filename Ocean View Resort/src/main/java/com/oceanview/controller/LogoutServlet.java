package com.oceanview.controller; // මම මේක controller කියලා වෙනස් කළා ඔයාගේ folder එකේ හැටියට

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/logout") 
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Session එක ලබාගෙන එය සම්පූර්ණයෙන්ම clear කරන්න
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); 
        }
        
        
        response.sendRedirect(request.getContextPath() + "/Views/login.jsp");
    } 

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}