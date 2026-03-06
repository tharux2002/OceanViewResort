<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.oceanview.util.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Reservation | Ocean View Resort</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Montserrat:wght@200;300;400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --gold: #d4af37;
            --dark-bg: #0f2027; 
            --dark-accent: #0a1114;
            --overlay: rgba(10, 17, 20, 0.85);
        }

        body, html {
            height: 100%; margin: 0;
            font-family: 'Montserrat', sans-serif;
            background-color: var(--dark-bg);
            color: white; overflow-x: hidden;
        }

        .page-wrapper {
            position: relative; min-height: 100vh; width: 100%;
            background: linear-gradient(var(--overlay), var(--overlay)),
                        url('https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=1920&q=80');
            background-size: cover; background-position: center; background-attachment: fixed;
            display: flex; align-items: center; justify-content: center;
            padding: 40px 0;
        }

        .portal-layout {
            display: flex; width: 90%; max-width: 1100px;
            background: rgba(10, 17, 20, 0.6); backdrop-filter: blur(15px);
            border: 1px solid rgba(212, 175, 55, 0.2);
            box-shadow: 0 25px 50px rgba(0,0,0,0.6);
        }

        /* --- වම් පැත්ත (Info Side) --- */
        .info-side {
            flex: 0.8; padding: 60px; border-right: 1px solid rgba(212, 175, 55, 0.1);
            display: flex; flex-direction: column; justify-content: center;
            background: rgba(0, 0, 0, 0.2);
        }

        .info-side .brand {
            font-family: 'Cormorant Garamond', serif; font-size: 0.8rem;
            letter-spacing: 5px; color: var(--gold); text-transform: uppercase; margin-bottom: 20px;
        }

        .info-side h2 {
            font-family: 'Cormorant Garamond', serif; font-size: 2.8rem;
            font-weight: 300; line-height: 1.1; margin-bottom: 25px;
        }

        .staff-note {
            font-size: 0.85rem; line-height: 1.8; color: rgba(255, 255, 255, 0.6);
            border-left: 2px solid var(--gold); padding-left: 20px; font-weight: 300;
        }

        /* --- දකුණු පැත්ත (Form Side) --- */
        .form-side {
            flex: 1.2; padding: 60px;
            display: flex; flex-direction: column; justify-content: center;
        }

        .input-group-custom { margin-bottom: 25px; }
        .input-group-custom label {
            display: block; font-size: 0.65rem; text-transform: uppercase;
            letter-spacing: 2px; color: var(--gold); margin-bottom: 10px;
        }

        .input-group-custom input, .input-group-custom select {
            width: 100%; background: transparent; border: none;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            padding: 10px 0; color: white; outline: none; transition: 0.4s; font-weight: 300;
        }

        .input-group-custom select option { background: var(--dark-accent); color: white; }
        .input-group-custom input:focus, .input-group-custom select:focus { 
            border-bottom-color: var(--gold); 
        }

        /* Date input icon visibility fix */
        input[type="date"]::-webkit-calendar-picker-indicator {
            filter: invert(1) sepia(1) saturate(5) hue-rotate(10deg);
            cursor: pointer;
        }

        .btn-establish {
            width: 100%; padding: 15px; background: var(--gold);
            color: var(--dark-accent); border: none; text-transform: uppercase;
            letter-spacing: 3px; font-size: 0.75rem; font-weight: 600;
            margin-top: 20px; cursor: pointer; transition: 0.4s;
        }

        .btn-establish:hover { background: white; color: black; transform: translateY(-2px); }

        .back-btn {
            margin-top: 30px; display: inline-block; text-decoration: none;
            color: rgba(255, 255, 255, 0.3); font-size: 0.7rem;
            letter-spacing: 2px; text-transform: uppercase; transition: 0.3s;
        }

        .back-btn:hover { color: var(--gold); }

        @media (max-width: 992px) {
            .info-side { display: none; }
            .portal-layout { max-width: 500px; width: 95%; }
        }
    </style>
</head>
<body>

    <div class="page-wrapper">
        <div class="portal-layout">
            
            <div class="info-side">
                <span class="brand">Reservations</span>
                <h2>Secure the Sanctuary.</h2>
                <div class="staff-note">
                    "A booking is a promise of serenity. Ensure all details are captured with the precision that Ocean View guests expect."
                </div>
            </div>

            <div class="form-side">
                <form action="${pageContext.request.contextPath}/AddBookingServlet" method="POST">
                    
                    <div class="input-group-custom">
                        <label>Select Registered Guest</label>
                        <select name="guestId" required>
                            <option value="">Choose Guest</option>
                            <%
                                Connection con = null;
                                try {
                                    con = DBConnection.getConnection();
                                    if(con != null) {
                                        Statement st = con.createStatement();
                                        ResultSet rs = st.executeQuery("SELECT id, name FROM guests ORDER BY name ASC");
                                        while(rs.next()) {
                            %>
                                            <option value="<%= rs.getInt("id") %>"><%= rs.getString("name") %></option>
                            <%
                                        }
                                    }
                                } catch(Exception e) {
                                    out.println("<option disabled>Error loading guests</option>");
                                }
                            %>
                        </select>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Check-in Date</label>
                                <input type="date" name="checkIn" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Check-out Date</label>
                                <input type="date" name="checkOut" required>
                            </div>
                        </div>
                    </div>

                    <div class="input-group-custom">
                        <label>Sanctuary Unit (Available Rooms)</label>
                        <select name="roomId" required>
                            <option value="">Choose Available Room</option>
                            <%
                                try {
                                    if(con != null) {
                                        Statement stRoom = con.createStatement();
                                        ResultSet rsRoom = stRoom.executeQuery("SELECT id, room_number, room_type FROM rooms WHERE status='Available'");
                                        while(rsRoom.next()) {
                            %>
                                            <option value="<%= rsRoom.getInt("id") %>">
                                                Unit <%= rsRoom.getString("room_number") %> - <%= rsRoom.getString("room_type") %>
                                            </option>
                            <%
                                        }
                                    }
                                } catch(Exception e) {
                                    out.println("<option disabled>Error loading rooms</option>");
                                } finally {
                                    if(con != null) try { con.close(); } catch(Exception e) {}
                                }
                            %>
                        </select>
                    </div>

                    <button type="submit" class="btn-establish">
                        Confirm Sanctuary Booking
                    </button>
                </form>

                <a href="reception_dashboard.jsp" class="back-btn">
                    <i class="fas fa-arrow-left me-1"></i> Cancel and Return to Hub
                </a>
            </div>

        </div>
    </div>

    

</body>
</html>