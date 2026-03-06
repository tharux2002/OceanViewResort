package com.oceanview.controller; // ඔබේ පැකේජ් නාමය නිවැරදි බව තහවුරු කරගන්න

import com.oceanview.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String guestName = request.getParameter("guestName");
        
        if (guestName == null || guestName.trim().isEmpty()) {
            response.sendRedirect("Views/reception_dashboard.jsp?status=error");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // 1. අදාළ Guest ගේ පවතින Booking එක සහ Room ID එක සොයාගැනීම
            // මෙහිදී guest නම හරියටම ගැලපිය යුතුයි (JOIN එක පරීක්ෂා කරන්න)
            String findBooking = "SELECT b.id, b.room_id FROM bookings b " +
                                 "JOIN guests g ON b.guest_id = g.id " +
                                 "WHERE g.name = ? AND b.status = 'Checked-in' LIMIT 1";
            
            PreparedStatement ps1 = con.prepareStatement(findBooking);
            ps1.setString(1, guestName);
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                int bookingId = rs.getInt("id");
                int roomId = rs.getInt("room_id");

                // Transaction එකක් ලෙස සිදු කිරීම වඩාත් ආරක්ෂිතයි
                con.setAutoCommit(false);

                try {
                    // 2. Room එක 'Available' බවට පත් කිරීම
                    PreparedStatement ps2 = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE id = ?");
                    ps2.setInt(1, roomId);
                    ps2.executeUpdate();

                    // 3. Booking එක 'Checked-out' බවට පත් කිරීම
                    PreparedStatement ps3 = con.prepareStatement("UPDATE bookings SET status = 'Checked-out' WHERE id = ?");
                    ps3.setInt(1, bookingId);
                    ps3.executeUpdate();

                    con.commit();
                    
                    // 4. සාර්ථක නම් Bill එකට යොමු කිරීම (Path එක නිවැරදි කර ඇත)
                    response.sendRedirect("Views/generate_bill.jsp?guestName=" + java.net.URLEncoder.encode(guestName, "UTF-8"));

                } catch (Exception ex) {
                    con.rollback();
                    throw ex;
                }
            } else {
                // Guest කෙනෙක් නැතිනම් හෝ දැනටමත් Checkout වී ඇත්නම්
                response.sendRedirect("Views/reception_dashboard.jsp?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Views/reception_dashboard.jsp?status=error");
        }
    }
}