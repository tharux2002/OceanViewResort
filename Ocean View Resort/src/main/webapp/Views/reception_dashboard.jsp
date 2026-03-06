<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View | Reception Desk</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Montserrat:wght@200;300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

    <style>
        :root {
            --gold: #d4af37;
            --darker: #0a1114;
            --glass: rgba(255, 255, 255, 0.03);
            --glass-border: rgba(212, 175, 55, 0.15);
            --text-muted: rgba(255, 255, 255, 0.5);
            --success: #28a745;
            --error: #dc3545;
        }

        body { 
            font-family: 'Montserrat', sans-serif; 
            background-color: var(--darker); 
            color: white;
            overflow-x: hidden;
            margin: 0;
        }

        h1, h2, h3 { font-family: 'Cormorant Garamond', serif; font-weight: 400; }

        /* --- NOTIFICATION TOAST --- */
        .msg-toast {
            position: fixed; top: 30px; right: -400px; 
            z-index: 9999; width: 320px;
            background: rgba(15, 32, 39, 0.95);
            backdrop-filter: blur(15px);
            border: 1px solid var(--gold);
            padding: 20px;
            display: flex; align-items: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.8);
            transition: all 0.8s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            opacity: 0;
            pointer-events: none;
        }
        .msg-toast.active { right: 30px; opacity: 1; pointer-events: auto; }
        .msg-toast i { font-size: 1.5rem; margin-right: 15px; }
        .msg-content b { display: block; font-size: 0.7rem; letter-spacing: 2px; text-transform: uppercase; }
        .msg-content p { margin: 0; font-size: 0.85rem; opacity: 0.8; }

        /* --- SIDE NAVIGATION --- */
        .side-nav {
            position: fixed; left: 20px; top: 50%; transform: translateY(-50%); z-index: 1000;
            background: rgba(15, 32, 39, 0.8); backdrop-filter: blur(15px);
            padding: 30px 15px; border: 1px solid rgba(212, 175, 55, 0.2);
            display: flex; flex-direction: column; gap: 30px;
        }
        .side-nav a { color: white; font-size: 1.1rem; transition: 0.4s; opacity: 0.5; text-decoration: none; cursor: pointer; }
        .side-nav a:hover, .side-nav a.active { opacity: 1; color: var(--gold); transform: scale(1.1); }

        .main-content { margin-left: 80px; width: calc(100% - 80px); }

        .hero-dashboard {
            min-height: 45vh; display: flex; align-items: center; padding-left: 60px;
            background: linear-gradient(to right, var(--darker) 30%, rgba(10, 17, 20, 0.7) 100%),
                        url('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1920&q=80');
            background-size: cover; border-bottom: 1px solid rgba(212, 175, 55, 0.1);
        }
        .hero-dashboard h1 { font-size: 4rem; letter-spacing: 5px; }

        .zen-panel { background: var(--glass); border: 1px solid var(--glass-border); padding: 25px; transition: 0.5s; text-align: center; height: 100%; }
        .zen-panel:hover { border-color: var(--gold); background: rgba(212, 175, 55, 0.08); transform: translateY(-5px); }
        .icon-gold { color: var(--gold); font-size: 1.8rem; margin-bottom: 15px; display: block; }
        .action-label { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 2px; color: white; margin: 0; }

        .feed-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 25px; padding-right: 40px; }
        .activity-card { background: var(--glass); border: 1px solid var(--glass-border); padding: 20px; transition: 0.4s; overflow: hidden; }
        .activity-card:hover { border-color: var(--gold); transform: translateY(-5px); background: rgba(212, 175, 55, 0.05); }

        .custom-table { color: white; width: 100%; }
        .custom-table thead th { border: none; color: var(--gold); font-size: 0.75rem; letter-spacing: 2px; text-transform: uppercase; padding: 15px; }
        .custom-table td { padding: 15px; vertical-align: middle; font-size: 0.9rem; font-weight: 300; }
        .guest-avatar { width: 35px; height: 35px; background: var(--gold); color: black; display: flex; align-items: center; justify-content: center; font-weight: bold; border-radius: 50%; font-size: 0.8rem; }
        .status-badge-sm { border: 1px solid var(--gold); color: var(--gold); padding: 2px 10px; font-size: 0.6rem; text-transform: uppercase; letter-spacing: 1px; }
        .align-container { padding-left: 60px !important; }

        /* --- ROOM MAP STYLES --- */
        .room-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(100px, 1fr)); gap: 15px; padding-right: 40px; }
        .room-tile {
            background: var(--glass); border: 1px solid var(--glass-border);
            padding: 15px; text-align: center; transition: 0.3s;
        }
        .room-tile.available { border-top: 3px solid var(--success); }
        .room-tile.occupied { border-top: 3px solid var(--error); opacity: 0.7; }
        .room-number { font-family: 'Cormorant Garamond', serif; font-size: 1.5rem; display: block; color: var(--gold); }
        .room-status-text { font-size: 0.55rem; text-transform: uppercase; letter-spacing: 1px; }

        /* --- PORTAL STYLE MODAL --- */
        .portal-modal-content {
            background: rgba(10, 17, 20, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 0;
            color: white;
        }
        .portal-info-side {
            background: rgba(212, 175, 55, 0.03);
            padding: 50px;
            border-right: 1px solid rgba(212, 175, 55, 0.1);
        }
        .portal-form-side { padding: 50px; }
        .help-label {
            display: block; font-size: 0.6rem; text-transform: uppercase;
            letter-spacing: 2px; color: var(--gold); margin-bottom: 10px;
        }
        .help-text { font-size: 0.8rem; font-weight: 300; color: rgba(255,255,255,0.6); line-height: 1.8; margin-bottom: 25px; }
        .btn-portal {
            width: 100%; padding: 12px; background: var(--gold);
            color: var(--darker); border: none; text-transform: uppercase;
            letter-spacing: 3px; font-size: 0.7rem; font-weight: 600; transition: 0.4s;
        }
        .btn-portal:hover { background: white; color: black; }

        .btn-bill {
            background: transparent;
            border: 1px solid var(--gold);
            color: var(--gold);
            font-size: 0.6rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 4px 10px;
            transition: 0.3s;
            text-decoration: none;
            cursor: pointer;
        }
        .btn-bill:hover {
            background: var(--gold);
            color: var(--darker);
        }

        .search-input-gold {
            background: rgba(255,255,255,0.05) !important;
            border: 1px solid var(--glass-border) !important;
            color: white !important;
            border-radius: 0 !important;
            padding: 12px !important;
        }
        .search-input-gold:focus {
            border-color: var(--gold) !important;
            box-shadow: none !important;
        }

        /* --- DROPDOWN FIX FOR DARK THEME --- */
        select.search-input-gold option {
            background-color: var(--darker);
            color: white;
            padding: 10px;
        }
        select.search-input-gold:focus {
            background-color: var(--darker) !important;
            color: white !important;
        }
    </style>
</head>
<body>

    <% 
        String currentUser = (session.getAttribute("user") != null) ? session.getAttribute("user").toString() : "Receptionist";
    %>

    <div class="msg-toast" id="statusToast">
        <i id="toastIcon" class="fas fa-concierge-bell" style="color: var(--gold);"></i>
        <div class="msg-content">
            <b id="toastTitle" style="color: var(--gold);">Notification</b>
            <p id="toastMsg">Welcome back, <%= currentUser %>!</p>
        </div>
    </div>

    <div class="side-nav">
        <a href="reception_dashboard.jsp" class="active"><i class="fas fa-concierge-bell"></i></a>
        <a href="add_guest.jsp"><i class="fas fa-user-plus"></i></a>
        <a href="add_booking.jsp"><i class="fas fa-calendar-check"></i></a>
        <a data-bs-toggle="modal" data-bs-target="#helpPortalModal"><i class="fas fa-question-circle"></i></a>
        <a href="${pageContext.request.contextPath}/logout" class="text-danger" onclick="handleLogout(event, this.href)">
            <i class="fas fa-power-off"></i>
        </a>
    </div>

    <div class="main-content">
        <section class="hero-dashboard">
            <div class="container-fluid">
                <span style="color: var(--gold); letter-spacing: 8px; font-size: 0.8rem;">RECEPTION DESK</span>
                <h1>Operations Center</h1>
                <div class="row g-4 mt-4">
                    <div class="col-md-3 col-6">
                        <a href="add_guest.jsp" style="text-decoration: none;"><div class="zen-panel"><i class="fas fa-passport icon-gold"></i><p class="action-label">Register Guest</p></div></a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="add_booking.jsp" style="text-decoration: none;"><div class="zen-panel"><i class="fas fa-calendar-plus icon-gold"></i><p class="action-label">New Reservation</p></div></a>
                    </div>
                    <div class="col-md-3 col-6">
                        <div class="zen-panel" style="cursor: pointer;" data-bs-toggle="modal" data-bs-target="#quickBillModal">
                            <i class="fas fa-file-invoice-dollar icon-gold"></i>
                            <p class="action-label">Quick Billing</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <div class="container-fluid py-5 align-container">
            
            <div class="row mb-5" data-aos="fade-up">
                <div class="col-12 mb-4">
                    <h2 class="h2 mb-0">Room Status</h2>
                    <p style="letter-spacing: 2px; font-size: 0.7rem; color: var(--text-muted);">LIVE AVAILABILITY MAP</p>
                </div>
                <div class="room-grid">
                    <%
                        try (Connection con = DBConnection.getConnection()) {
                            String sqlRooms = "SELECT room_number, status FROM rooms ORDER BY room_number ASC";
                            Statement stRooms = con.createStatement();
                            ResultSet rsRooms = stRooms.executeQuery(sqlRooms);
                            while(rsRooms.next()){
                                String rNo = rsRooms.getString("room_number");
                                String rStatus = rsRooms.getString("status");
                                String statusClass = rStatus.equalsIgnoreCase("Available") ? "available" : "occupied";
                    %>
                        <div class="room-tile <%= statusClass %>">
                            <span class="room-number"><%= rNo %></span>
                            <span class="room-status-text" style="color: <%= rStatus.equalsIgnoreCase("Available") ? "var(--success)" : "var(--error)" %>">
                                <%= rStatus %>
                            </span>
                        </div>
                    <%
                            }
                            rsRooms.close(); stRooms.close();
                    %>
                </div>
            </div>

            <div class="row mb-5" data-aos="fade-up">
                <div class="col-12 d-flex justify-content-between align-items-center mb-4">
                    <div><h2 class="h2 mb-0">Arrival Log</h2><p style="letter-spacing: 2px; font-size: 0.7rem; color: var(--text-muted);">CURRENT GUEST ACTIVITY</p></div>
                    <div style="color: var(--gold); font-size: 0.7rem; letter-spacing: 2px; padding-right: 40px;"><i class="fas fa-sync fa-spin me-2"></i>LIVE FEED</div>
                </div>
                
                <div class="feed-grid">
                    <%
                            Statement st1 = con.createStatement();
                            String sqlBookings = "SELECT b.id, g.name, r.room_number, b.check_in, b.check_out, b.status FROM bookings b JOIN guests g ON b.guest_id = g.id JOIN rooms r ON b.room_id = r.id WHERE b.status != 'Checked-out' ORDER BY b.id DESC LIMIT 6";
                            ResultSet rs1 = st1.executeQuery(sqlBookings);
                            while(rs1.next()) {
                                String name = rs1.getString("name");
                                int bid = rs1.getInt("id");
                    %>
                    <div class="activity-card" id="card-<%= bid %>">
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <div class="guest-avatar"><%= name.substring(0,1).toUpperCase() %></div>
                            <div class="d-flex gap-2 align-items-center">
                                <a href="generate_bill.jsp?bid=<%= bid %>" target="_blank" class="btn-bill">
                                    <i class="fas fa-file-invoice me-1"></i> Bill
                                </a>
                            </div>
                        </div>
                        <div style="font-size: 0.6rem; color: var(--gold); letter-spacing: 1px; text-transform: uppercase;">Resident (ID: <%= bid %>)</div>
                        <h5 style="font-weight: 300; margin-bottom: 15px;"><%= name %></h5>
                        <div class="row">
                            <div class="col-6"><div style="font-size: 0.6rem; color: var(--text-muted);">UNIT</div><div style="font-size: 0.9rem; color: var(--gold);">Room <%= rs1.getString("room_number") %></div></div>
                            <div class="col-6 text-end"><div style="font-size: 0.6rem; color: var(--text-muted);">DEPARTURE</div><div style="font-size: 0.8rem;"><%= rs1.getString("check_out") %></div></div>
                        </div>
                    </div>
                    <%      } rs1.close(); st1.close(); %>
                </div>
            </div>

            <div class="row mt-5" data-aos="fade-up">
                <div class="col-12 mb-4 d-flex justify-content-between align-items-end">
                    <div>
                        <h2 class="h2 mb-0">Guest Directory</h2>
                        <p style="letter-spacing: 2px; font-size: 0.7rem; color: var(--text-muted);">RECENTLY REGISTERED</p>
                    </div>
                    <div style="width: 300px; padding-right: 40px;">
                        <div class="input-group">
                            <span class="input-group-text search-input-gold" style="border-right: none;">
                                <i class="fas fa-search opacity-50"></i>
                            </span>
                            <input type="text" id="guestSearchInput" onkeyup="filterGuestTable()" class="form-control search-input-gold" placeholder="Search name or ID..." style="border-left: none;">
                        </div>
                    </div>
                </div>
                <div class="table-responsive pe-5">
                    <table class="table custom-table" id="guestTable">
                        <thead><tr><th>Guest Details</th><th>Passport / ID</th><th>Email</th><th>Contact</th><th class="text-end">Actions</th></tr></thead>
                        <tbody>
                            <%
                                    Statement st2 = con.createStatement();
                                    String sqlGuests = "SELECT id, name, passport_id, email, phone FROM guests ORDER BY id DESC";
                                    ResultSet rs2 = st2.executeQuery(sqlGuests);
                                    while(rs2.next()) {
                                        int gId = rs2.getInt("id");
                                        String gName = rs2.getString("name");
                                        String gPass = rs2.getString("passport_id");
                                        String gMail = (rs2.getString("email") != null) ? rs2.getString("email") : "";
                                        String gPhone = (rs2.getString("phone") != null) ? rs2.getString("phone") : "";
                            %>
                            <tr>
                                <td><i class="far fa-user me-3 opacity-25"></i><%= gName %></td>
                                <td class="opacity-75"><%= gPass %></td>
                                <td class="opacity-50"><%= gMail.equals("") ? "N/A" : gMail %></td>
                                <td style="color: var(--gold);"><%= gPhone.equals("") ? "-" : gPhone %></td>
                                <td class="text-end">
                                    <button class="btn-bill me-2" onclick="openUpdateModal('<%= gId %>', '<%= gName %>', '<%= gPass %>', '<%= gMail %>', '<%= gPhone %>')">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn-bill" style="border-color: var(--error); color: var(--error);" onclick="confirmDeleteGuest('<%= gId %>')">
                                        <i class="fas fa-trash-alt"></i>
                                    </button>
                                </td>
                            </tr>
                            <%      } rs2.close(); st2.close();
                                } catch(Exception e) { out.println("Error: " + e.getMessage()); }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="quickBillModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content portal-modal-content">
                <div class="modal-header border-0 pb-0 pt-4 px-4">
                    <h5 style="font-family: 'Cormorant Garamond', serif; color: var(--gold); letter-spacing: 2px; text-transform: uppercase; margin:0;">Manage Reservation & Billing</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" style="font-size: 0.7rem;"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row mb-4">
                        <div class="col-md-8">
                            <label class="help-label">Enter Booking ID (BID)</label>
                            <input type="number" id="searchBID" class="form-control search-input-gold" placeholder="Ex: 1024">
                        </div>
                        <div class="col-md-4 d-flex align-items-end">
                            <button type="button" onclick="fetchBookingDetails()" class="btn-portal">Search Details</button>
                        </div>
                    </div>

                    <hr style="border-color: rgba(212,175,55,0.2);">

                    <div id="searchLoader" style="display:none;" class="text-center py-4">
                        <i class="fas fa-spinner fa-spin" style="color: var(--gold);"></i> <span class="ms-2">Searching...</span>
                    </div>

                    <div id="billingForm" style="display:none;">
                        <form action="FinalizeBilling.jsp" method="POST">
                            <input type="hidden" name="bid" id="res_bid">
                            <div class="row">
                                <div class="col-md-6">
                                    <label class="help-label">Guest Name</label>
                                    <p id="res_name" class="text-white">-</p>
                                    
                                    <label class="help-label">Current Room Unit</label>
                                    <p id="res_room" class="text-white">-</p>

                                    <label class="help-label">Change Room (Optional)</label>
                                    <select name="new_room_id" id="new_room_id" class="form-control search-input-gold mb-3">
                                        <option value="">Keep Current Room</option>
                                        <%
                                            try (Connection conDrop = DBConnection.getConnection()) {
                                                String sqlDrop = "SELECT id, room_number, room_type FROM rooms WHERE status = 'Available'";
                                                Statement stDrop = conDrop.createStatement();
                                                ResultSet rsDrop = stDrop.executeQuery(sqlDrop);
                                                while(rsDrop.next()){
                                        %>
                                            <option value="<%= rsDrop.getInt("id") %>">
                                                Room <%= rsDrop.getString("room_number") %> - <%= rsDrop.getString("room_type") %>
                                            </option>
                                        <%
                                                }
                                            } catch(Exception e){}
                                        %>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="help-label">Base Price (Room)</label>
                                    <p id="res_price" style="color: var(--gold); font-size: 1.2rem; font-weight: 300;">$0.00</p>
                                </div>
                            </div>

                            <div class="row mt-3">
                                <div class="col-md-6">
                                    <label class="help-label">Extra Charges (Damages/Services)</label>
                                    <input type="number" name="extra_charges" id="extra_charges" class="form-control search-input-gold" value="0" oninput="calculateTotal()">
                                </div>
                                <div class="col-md-6">
                                    <label class="help-label">Total Amount Payable</label>
                                    <h3 id="res_total" style="color: var(--gold); font-family: 'Cormorant Garamond', serif;">$0.00</h3>
                                </div>
                            </div>

                            <div class="mt-4 d-flex flex-wrap gap-2">
                                <button type="submit" name="action" value="update" class="btn btn-outline-light flex-grow-1" style="border-radius:0; font-size: 0.7rem; letter-spacing: 2px;">UPDATE DETAILS</button>
                                <button type="button" onclick="openBillOnly()" class="btn btn-outline-warning flex-grow-1" style="border-radius:0; font-size: 0.7rem; letter-spacing: 2px; color: var(--gold); border-color: var(--gold);">VIEW BILL</button>
                                <button type="submit" name="action" value="cancel" class="btn btn-outline-danger flex-grow-1" style="border-radius:0; font-size: 0.7rem; letter-spacing: 2px;" onclick="return confirm('Are you sure you want to CANCEL this reservation?')">CANCEL</button>
                                <button type="submit" name="action" value="checkout" class="btn-portal flex-grow-1">CONFIRM CHECKOUT</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="updateGuestModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content portal-modal-content">
                <div class="modal-header border-0 pb-0 pt-4 px-4">
                    <h5 style="font-family: 'Cormorant Garamond', serif; color: var(--gold); letter-spacing: 2px; text-transform: uppercase; margin:0;">Update Guest Profile</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <form action="UpdateGuest.jsp" method="POST">
                        <input type="hidden" name="guest_id" id="edit_guest_id">
                        
                        <label class="help-label">Full Name</label>
                        <input type="text" name="name" id="edit_guest_name" class="form-control search-input-gold mb-3" required>
                        
                        <label class="help-label">Passport / ID</label>
                        <input type="text" name="passport_id" id="edit_guest_pass" class="form-control search-input-gold mb-3" required>
                        
                        <label class="help-label">Email Address</label>
                        <input type="email" name="email" id="edit_guest_mail" class="form-control search-input-gold mb-3">
                        
                        <label class="help-label">Contact Number</label>
                        <input type="text" name="phone" id="edit_guest_phone" class="form-control search-input-gold mb-4">
                        
                        <button type="submit" class="btn-portal">Save Changes</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="helpPortalModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content portal-modal-content">
                <div class="modal-body p-0">
                    <div class="row g-0">
                        <div class="col-md-5 d-none d-md-block portal-info-side">
                            <span class="help-label">Internal Support</span>
                            <h2 style="font-size: 2.2rem; font-weight: 300; margin-bottom: 20px;">Staff <br>Guidelines.</h2>
                            <div style="border-left: 2px solid var(--gold); padding-left: 15px; font-size: 0.8rem; color: rgba(255,255,255,0.5); font-weight: 300;">
                                "Precision in every record ensures the standard of Ocean View excellence."
                            </div>
                        </div>
                        <div class="col-md-7 portal-form-side">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h5 style="font-family: 'Cormorant Garamond', serif; letter-spacing: 2px; text-transform: uppercase; color: var(--gold); margin:0;">Instructional Manual</h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" style="font-size: 0.7rem;"></button>
                            </div>
                            <div class="help-item">
                                <label class="help-label">01. Guest Registration</label>
                                <p class="help-text">Register every guest profile before creating a booking. Ensure Passport/ID details are verified.</p>
                            </div>
                            <div class="help-item">
                                <label class="help-label">02. Reservation Flow</label>
                                <p class="help-text">Select 'New Reservation', link it to a registered guest, and assign a room.</p>
                            </div>
                            <div class="help-item">
                                <label class="help-label">03. Billing & Invoicing</label>
                                <p class="help-text">Use 'Quick Billing' to search by ID or click the 'Bill' button on the Arrival Log cards to generate the final invoice.</p>
                            </div>
                            <div class="help-item">
                                <label class="help-label">04. Operational Logout</label>
                                <p class="help-text">Always authenticate and logout when leaving the reception desk to protect guest data integrity.</p>
                            </div>
                            <button type="button" class="btn-portal mt-3" data-bs-dismiss="modal">Acknowledge</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        AOS.init({ duration: 1000, once: true });

        let basePrice = 0;

        function fetchBookingDetails() {
            const bid = document.getElementById('searchBID').value;
            if(!bid) { alert("Please enter a valid Booking ID"); return; }

            document.getElementById('searchLoader').style.display = 'block';
            document.getElementById('billingForm').style.display = 'none';

            fetch('GetBookingData.jsp?bid=' + bid)
            .then(response => response.json())
            .then(data => {
                document.getElementById('searchLoader').style.display = 'none';
                if(data.error) {
                    alert("No active reservation found for ID: " + bid);
                } else {
                    document.getElementById('billingForm').style.display = 'block';
                    document.getElementById('res_bid').value = bid;
                    document.getElementById('res_name').innerText = data.name;
                    document.getElementById('res_room').innerText = "Room " + data.room;
                    document.getElementById('res_price').innerText = "$" + data.price;
                    document.getElementById('extra_charges').value = data.extra; 
                    basePrice = parseFloat(data.price);
                    calculateTotal(); 
                }
            })
            .catch(err => {
                document.getElementById('searchLoader').style.display = 'none';
                alert("Server error. Check database connection.");
            });
        }

        function calculateTotal() {
            const extra = parseFloat(document.getElementById('extra_charges').value) || 0;
            const total = basePrice + extra;
            document.getElementById('res_total').innerText = "$" + total.toFixed(2);
        }

        function openBillOnly() {
            const bid = document.getElementById('res_bid').value;
            if(bid) {
                window.open('generate_bill.jsp?bid=' + bid, '_blank');
            }
        }

        function filterGuestTable() {
            let input = document.getElementById("guestSearchInput");
            let filter = input.value.toUpperCase();
            let table = document.getElementById("guestTable");
            let tr = table.getElementsByTagName("tr");
            for (let i = 1; i < tr.length; i++) {
                let nameTd = tr[i].getElementsByTagName("td")[0];
                let idTd = tr[i].getElementsByTagName("td")[1];
                if (nameTd || idTd) {
                    let nameText = nameTd.textContent || nameTd.innerText;
                    let idText = idTd.textContent || idTd.innerText;
                    if (nameText.toUpperCase().indexOf(filter) > -1 || idText.toUpperCase().indexOf(filter) > -1) {
                        tr[i].style.display = "";
                    } else {
                        tr[i].style.display = "none";
                    }
                }
            }
        }

        function handleLogout(event, url) {
            event.preventDefault();
            if (confirm('Do you really want to logout from Ocean View?')) {
                sessionStorage.removeItem('dashboard_notified');
                window.location.href = url;
            }
        }

        // New Functions for Update and Delete
        function openUpdateModal(id, name, pass, mail, phone) {
            document.getElementById('edit_guest_id').value = id;
            document.getElementById('edit_guest_name').value = name;
            document.getElementById('edit_guest_pass').value = pass;
            document.getElementById('edit_guest_mail').value = mail;
            document.getElementById('edit_guest_phone').value = phone;
            
            new bootstrap.Modal(document.getElementById('updateGuestModal')).show();
        }

        function confirmDeleteGuest(id) {
            if (confirm("Are you sure you want to permanently delete this guest? This action cannot be undone.")) {
                window.location.href = "DeleteGuest.jsp?id=" + id;
            }
        }

        window.addEventListener('load', function() {
            const toast = document.getElementById('statusToast');
            const toastTitle = document.getElementById('toastTitle');
            const toastMsg = document.getElementById('toastMsg');
            const toastIcon = document.getElementById('toastIcon');
            const urlParams = new URLSearchParams(window.location.search);
            const status = urlParams.get('status');

            if (status === 'success') {
                toastTitle.innerText = "Operation Success";
                toastMsg.innerText = "The record has been updated successfully.";
                toastIcon.className = "fas fa-check-circle";
                showToast(toast);
            } else if (status === 'error') {
                toastTitle.innerText = "Action Failed";
                toastMsg.innerText = "Something went wrong. Please check your data.";
                toastIcon.className = "fas fa-exclamation-circle";
                showToast(toast);
            } else if (!sessionStorage.getItem('dashboard_notified')) {
                showToast(toast);
                sessionStorage.setItem('dashboard_notified', 'true');
            }
        });

        function showToast(el) {
            setTimeout(() => el.classList.add('active'), 500);
            setTimeout(() => el.classList.remove('active'), 5000);
        }
    </script>
</body>
</html>