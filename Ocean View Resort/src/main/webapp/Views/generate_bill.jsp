<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<%
    // --- DATABASE UPDATE LOGIC ---
    String bidStr = request.getParameter("bid");
    String action = request.getParameter("action");

    if ("confirm".equals(action) && bidStr != null && !bidStr.isEmpty()) {
        try (Connection con = DBConnection.getConnection()) {
            int bookingId = Integer.parseInt(bidStr);
            String findSql = "SELECT room_id FROM bookings WHERE id = ? AND status != 'Checked-out'";
            PreparedStatement psFind = con.prepareStatement(findSql);
            psFind.setInt(1, bookingId);
            ResultSet rsFind = psFind.executeQuery();

            if (rsFind.next()) {
                int roomId = rsFind.getInt("room_id");
                PreparedStatement psRoom = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE id = ?");
                psRoom.setInt(1, roomId);
                psRoom.executeUpdate();

                PreparedStatement psBooking = con.prepareStatement("UPDATE bookings SET status = 'Checked-out' WHERE id = ?");
                psBooking.setInt(1, bookingId);
                psBooking.executeUpdate();
                
                response.sendRedirect("reception_dashboard.jsp?status=success");
                return; 
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Ocean View | Invoice</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@600&family=Montserrat:wght@300;400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { 
            font-family: 'Montserrat', sans-serif; 
            background: #0a1114; 
            color: white; 
            display: flex; 
            justify-content: center; 
            padding: 40px 0; 
            margin: 0;
            min-height: 100vh;
        }

        /* Invoice Container */
        .invoice-box { 
            width: 800px; 
            background: white; 
            color: #111; 
            padding: 60px; 
            box-shadow: 0 0 40px rgba(0,0,0,0.5); 
            position: relative;
            margin-right: 200px; /* Sidebar එකට ඉඩක් */
        }

        /* Sidebar for Action Buttons */
        .action-sidebar {
            position: fixed;
            right: 40px;
            top: 40px;
            display: flex;
            flex-direction: column;
            gap: 15px;
            width: 180px;
        }

        .header { border-bottom: 2px solid #d4af37; padding-bottom: 20px; margin-bottom: 30px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-family: 'Cormorant Garamond', serif; margin: 0; color: #0a1114; letter-spacing: 5px; text-transform: uppercase; }
        
        .details-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 25px; margin-bottom: 40px; }
        .detail-item label { font-size: 0.65rem; text-transform: uppercase; color: #888; letter-spacing: 2px; display: block; margin-bottom: 5px; }
        .detail-item p { margin: 0; font-weight: 400; font-size: 1rem; }

        .bill-table { width: 100%; border-collapse: collapse; margin-bottom: 40px; }
        .bill-table th { text-align: left; border-bottom: 1px solid #eee; padding: 15px 0; font-size: 0.75rem; text-transform: uppercase; color: #888; letter-spacing: 1px; }
        .bill-table td { padding: 18px 0; border-bottom: 1px solid #eee; font-size: 0.9rem; }
        
        .total-section { text-align: right; margin-top: 20px; }
        .total-section h2 { color: #d4af37; font-family: 'Cormorant Garamond'; font-size: 2.8rem; margin: 5px 0; }

        /* Custom Button Styles */
        .btn-custom {
            padding: 14px 20px;
            border: none;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 600;
            font-size: 0.75rem;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s ease;
        }

        .btn-dash { background: #1a2a30; color: #d4af37; border: 1px solid #d4af37; }
        .btn-print { background: #d4af37; color: #0a1114; }
        .btn-checkout { background: #dc3545; color: white; }

        .btn-custom:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(0,0,0,0.3); opacity: 0.9; }

        @media print { 
            .action-sidebar, .btn-custom { display: none !important; } 
            body { background: white; padding: 0; } 
            .invoice-box { box-shadow: none; width: 100%; margin: 0; padding: 40px; } 
        }
    </style>
</head>
<body>

    <div class="action-sidebar">
        <a href="reception_dashboard.jsp" class="btn-custom btn-dash">
            <i class="fas fa-th-large"></i> Dashboard
        </a>
        <button class="btn-custom btn-print" onclick="window.print()">
            <i class="fas fa-print"></i> Print Bill
        </button>
        <a href="generate_bill.jsp?bid=<%= bidStr %>&action=confirm" class="btn-custom btn-checkout" onclick="return confirm('Finalize checkout and release room?')">
            <i class="fas fa-check-circle"></i> Checkout
        </a>
    </div>

    <%
        if (bidStr != null) {
            try (Connection con = DBConnection.getConnection()) {
                String sql = "SELECT g.name, r.room_number, r.price, b.check_in, b.check_out, b.extra_charges " +
                             "FROM bookings b JOIN guests g ON b.guest_id = g.id " +
                             "JOIN rooms r ON b.room_id = r.id WHERE b.id = ?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(bidStr));
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    double pricePerNight = rs.getDouble("price");
                    double extraCharges = rs.getDouble("extra_charges");
                    Date cin = rs.getDate("check_in");
                    Date cout = rs.getDate("check_out");
                    
                    long diff = cout.getTime() - cin.getTime();
                    int nights = (int) (diff / (1000 * 60 * 60 * 24));
                    if (nights <= 0) nights = 1;
                    double roomTotal = nights * pricePerNight;
                    double grandTotal = roomTotal + extraCharges;
    %>

    <div class="invoice-box">
        <div class="header">
            <div>
                <h1>Ocean View</h1>
                <p style="font-size: 0.65rem; letter-spacing: 4px; color: #d4af37; margin: 5px 0 0 0;">LUXURY RESORT & SPA</p>
            </div>
            <div style="text-align: right; font-size: 0.8rem; color: #888;">
                <p style="margin:0;">Invoice #INV-<%= bidStr %></p>
                <p style="margin:0;"><%= new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm").format(new java.util.Date()) %></p>
            </div>
        </div>

        <div class="details-grid">
            <div class="detail-item"><label>Guest Name</label><p><%= rs.getString("name") %></p></div>
            <div class="detail-item"><label>Room Number</label><p>Unit <%= rs.getString("room_number") %></p></div>
            <div class="detail-item"><label>Check In</label><p><%= cin %></p></div>
            <div class="detail-item"><label>Check Out</label><p><%= cout %></p></div>
        </div>

        <table class="bill-table">
            <thead>
                <tr>
                    <th>Description</th>
                    <th>Rate/Price</th>
                    <th>Qty/Nights</th>
                    <th style="text-align: right;">Amount</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Room Accommodation</td>
                    <td>LKR <%= String.format("%,.2f", pricePerNight) %></td>
                    <td><%= nights %></td>
                    <td style="text-align: right;">LKR <%= String.format("%,.2f", roomTotal) %></td>
                </tr>
                <% if(extraCharges > 0) { %>
                <tr>
                    <td>Additional Services & Damages</td>
                    <td>LKR <%= String.format("%,.2f", extraCharges) %></td>
                    <td>1</td>
                    <td style="text-align: right;">LKR <%= String.format("%,.2f", extraCharges) %></td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <div class="total-section">
            <label style="text-transform: uppercase; font-size: 0.7rem; letter-spacing: 2px; color: #888;">Net Amount Due</label>
            <h2>LKR <%= String.format("%,.2f", grandTotal) %></h2>
            <p style="font-size: 0.75rem; color: #aaa; margin-top: 10px;">Thank you for choosing Ocean View. Have a safe journey!</p>
        </div>
    </div>
    <% 
                } else { out.println("<div class='invoice-box'><h1>No Record Found</h1></div>"); }
            } catch (Exception e) { out.println("<div class='invoice-box' style='color:red;'>Error: " + e.getMessage() + "</div>"); }
        }
    %>

</body>
</html>