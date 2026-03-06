<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.oceanview.util.DBConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View | Admin Workspace</title>
    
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
            color: white; overflow-x: hidden; margin: 0;
        }

        h1, h2, h3 { font-family: 'Cormorant Garamond', serif; font-weight: 400; }

        /* --- TOAST --- */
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
            min-height: 50vh; display: flex; align-items: center; padding-left: 60px;
            background: linear-gradient(to right, var(--darker) 30%, transparent 100%),
                        url('https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=1920&q=80');
            background-size: cover; border-bottom: 1px solid rgba(212, 175, 55, 0.1);
        }
        .hero-dashboard h1 { font-size: 4rem; letter-spacing: 5px; }

        .zen-panel { 
            background: var(--glass); border: 1px solid var(--glass-border); 
            padding: 30px; transition: 0.5s; text-align: center; height: 100%;
        }
        .zen-panel:hover { border-color: var(--gold); background: rgba(212, 175, 55, 0.08); transform: translateY(-5px); }
        .stat-number { font-size: 2.8rem; font-family: 'Cormorant Garamond', serif; color: var(--gold); line-height: 1; margin-bottom: 10px; }
        .stat-label { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 2px; color: var(--text-muted); }

        /* --- TABLE --- */
        .custom-table { color: #333; width: 100%; margin-top: 20px; border-collapse: separate; border-spacing: 0 10px; }
        .custom-table thead th { border: none; color: var(--gold); font-size: 0.75rem; letter-spacing: 2px; text-transform: uppercase; padding: 15px; background: transparent; }
        .custom-table tbody tr { background: #ffffff; transition: 0.3s; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .custom-table tbody tr:hover { background: #f8f9fa; transform: scale(1.005); }
        .custom-table td { padding: 18px 15px; vertical-align: middle; font-size: 0.9rem; font-weight: 500; border: none; color: #0a1114; }

        .category-col { background: #c2c2c2 !important; color: #000 !important; font-weight: 400 !important; }
        .align-container { padding-left: 60px !important; }

        .btn-action { 
            background: #fff9e6; border: 1px solid var(--gold); color: var(--gold) !important;
            padding: 6px 15px; font-size: 0.7rem; font-weight: 700; letter-spacing: 1px;
            transition: 0.3s; display: inline-flex; align-items: center; gap: 8px;
            text-decoration: none; cursor: pointer;
        }
        .btn-action:hover { background: var(--gold); color: white !important; }
        .btn-delete { border-color: #ff6b6b; color: #ff6b6b !important; background: #fff5f5; }
        .btn-delete:hover { background: #dc3545; color: white !important; border-color: #dc3545; }

        /* --- UPDATE ROOM MODAL --- */
        .portal-modal-content { 
            background: #0f1a1e; backdrop-filter: blur(25px); 
            border: 1px solid var(--gold); border-radius: 0; 
            color: white; padding: 35px !important;
        }
        .modal-input { 
            background: rgba(255,255,255,0.05); border: 1px solid rgba(212, 175, 55, 0.3); 
            color: white; padding: 12px; border-radius: 0; 
            width: 100%; margin-bottom: 20px; font-size: 0.9rem;
        }
        .modal-input option { background-color: #1a2a30; color: white; padding: 10px; }
        .modal-input:focus { outline: none; border-color: var(--gold); background: rgba(255,255,255,0.1); color: white; }

        /* --- HELP PORTAL MODAL --- */
        .help-modal-content {
            background: rgba(10, 17, 20, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(212, 175, 55, 0.3);
            border-radius: 0; color: white;
        }
        .portal-info-side {
            background: rgba(212, 175, 55, 0.03);
            padding: 50px;
            border-right: 1px solid rgba(212, 175, 55, 0.1);
        }
        .portal-form-side { padding: 50px; }
        .help-label { display: block; font-size: 0.65rem; text-transform: uppercase; letter-spacing: 2px; color: var(--gold); margin-bottom: 8px; font-weight: 500; }
        .help-text { font-size: 0.8rem; font-weight: 300; color: rgba(255,255,255,0.6); line-height: 1.8; margin-bottom: 25px; }
        .btn-portal { width: 100%; padding: 14px; background: var(--gold); color: var(--darker); border: none; text-transform: uppercase; letter-spacing: 3px; font-size: 0.75rem; font-weight: 700; transition: 0.4s; }
        .btn-portal:hover { background: white; color: black; }
    </style>
</head>
<body>

    <div class="msg-toast" id="adminToast">
        <i id="toastIcon" class="fas fa-shield-alt" style="color: var(--gold);"></i>
        <div class="msg-content">
            <b id="toastTitle" style="color: var(--gold);">System Authorized</b>
            <p id="toastMsg">Master access granted. Welcome back!</p>
        </div>
    </div>

    <div class="side-nav">
        <a href="home.jsp"><i class="fas fa-home"></i></a>
        <a href="admin_dashboard.jsp" class="active"><i class="fas fa-columns"></i></a>
        <a href="add_room.jsp"><i class="fas fa-bed"></i></a>
        <a href="add_staff.jsp"><i class="fas fa-users-cog"></i></a>
        <a data-bs-toggle="modal" data-bs-target="#helpPortalModal"><i class="fas fa-question-circle"></i></a>
        <a href="${pageContext.request.contextPath}/logout" class="text-danger" onclick="handleLogout(event, this.href)"><i class="fas fa-power-off"></i></a>
    </div>

    <div class="main-content">
        <%
            int roomCount = 0; int staffCount = 0;
            try (Connection con = DBConnection.getConnection()) {
                Statement stStats = con.createStatement();
                ResultSet rs1 = stStats.executeQuery("SELECT COUNT(*) FROM rooms");
                if(rs1.next()) roomCount = rs1.getInt(1);
                ResultSet rs2 = stStats.executeQuery("SELECT COUNT(*) FROM staff");
                if(rs2.next()) staffCount = rs2.getInt(1);
        %>

        <section class="hero-dashboard">
            <div class="container-fluid">
                <span style="color: var(--gold); letter-spacing: 8px; font-size: 0.8rem;">ADMINISTRATIVE WORKSPACE</span>
                <h1>Master Control</h1>
                <div class="row g-4 mt-4">
                    <div class="col-md-3"><div class="zen-panel"><div class="stat-number"><%= roomCount %></div><div class="stat-label">Total Inventory</div></div></div>
                    <div class="col-md-3"><div class="zen-panel"><div class="stat-number"><%= staffCount %></div><div class="stat-label">Active Staff</div></div></div>
                </div>
            </div>
        </section>

        <div class="container-fluid py-5 align-container">

            <div class="row mb-4 align-items-center" data-aos="fade-up">
                <div class="col-md-6">
                    <h2 class="h2 mb-0" style="color: white;">Live Inventory Feed</h2>
                    <p style="letter-spacing: 2px; font-size: 0.7rem; color: var(--text-muted);">CURRENT ROOM STATUS & PRICING</p>
                </div>
                <div class="col-md-6 d-flex justify-content-end">
                    <div style="display: flex; align-items: center; gap: 15px; padding-right: 40px;">
                        <div style="width: 12px; height: 12px; background-color: var(--gold); border-radius: 50%;"></div>
                        <div style="color: var(--gold); font-size: 0.7rem; letter-spacing: 3px; font-weight: 500;">LIVE FEED</div>
                    </div>
                </div>
            </div>

            <div class="table-responsive pe-5" data-aos="fade-up">
                <table class="table custom-table">
                    <thead>
                        <tr>
                            <th>Unit No</th>
                            <th>Category</th>
                            <th>Climate</th>
                            <th>Pricing (LKR)</th>
                            <th>Current Status</th>
                            <th class="text-end" style="min-width: 200px;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            ResultSet rsList = stStats.executeQuery("SELECT * FROM rooms ORDER BY id DESC");
                            while(rsList.next()) {
                                int id = rsList.getInt("id");
                                String rNo = rsList.getString("room_number");
                                String rType = rsList.getString("room_type");
                                String climate = rsList.getString("climate");
                                String bed = rsList.getString("bed_type");
                                double price = rsList.getDouble("price");
                                String s = rsList.getString("status");
                        %>
                        <tr>
                            <td class="fw-bold"><%= rNo %></td>
                            <td class="category-col"><%= rType %></td>
                            <td style="opacity: 0.6;"><%= climate %></td>
                            <td style="color: var(--gold); font-weight: 600;">LKR <%= String.format("%.2f", price) %></td>
                            <td>
                                <span style="color: <%= s.equalsIgnoreCase("Available") ? "#28a745" : "#d4af37" %>; font-size: 0.8rem; letter-spacing: 1px; font-weight: 600;">
                                    <i class="fas fa-circle me-2" style="font-size: 0.5rem;"></i><%= s.toUpperCase() %>
                                </span>
                            </td>
                            <td class="text-end">
                                <button class="btn-action me-2" onclick="openEditModal('<%= id %>', '<%= rNo %>', '<%= rType %>', '<%= climate %>', '<%= bed %>', '<%= price %>', '<%= s %>')">
                                    <i class="fas fa-pen-to-square"></i> EDIT
                                </button>
                                <button class="btn-action btn-delete" onclick="confirmDelete('<%= id %>')">
                                    <i class="fas fa-trash-can"></i>
                                </button>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

            <div class="row mb-4 mt-5 align-items-center" data-aos="fade-up">
                <div class="col-md-6">
                    <h2 class="h2 mb-0" style="color: white;">Staff Directory</h2>
                    <p style="letter-spacing: 2px; font-size: 0.7rem; color: var(--text-muted);">SYSTEM ACCESS & MANAGEMENT</p>
                </div>
            </div>

            <div class="table-responsive pe-5" data-aos="fade-up">
                <table class="table custom-table">
                    <thead>
                        <tr>
                            <th>User ID / Username</th>
                            <th>Designation Role</th>
                            <th class="text-end">Account Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            ResultSet rsStaff = stStats.executeQuery("SELECT * FROM staff ORDER BY id DESC");
                            while(rsStaff.next()) {
                                String username = rsStaff.getString("username");
                                String role = rsStaff.getString("role");
                        %>
                        <tr>
                            <td class="fw-bold"><%= username %></td>
                            <td class="category-col" style="text-transform: uppercase; font-size: 0.75rem;"><%= role %></td>
                            <td class="text-end">
                                <span style="color: var(--success); font-size: 0.8rem; letter-spacing: 1px; font-weight: 600;">
                                    <i class="fas fa-check-shield me-2"></i>AUTHORIZED
                                </span>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

        </div>
        <% } catch(Exception e) { out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>"); } %>
    </div>

    <!-- UPDATE ROOM MODAL -->
    <div class="modal fade" id="updateRoomModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content portal-modal-content">
                <h3 style="color: var(--gold); margin-bottom: 25px; text-align: center;">Update Sanctuary</h3>
                <form action="update_room_process.jsp" method="POST">
                    <input type="hidden" name="roomId" id="editRoomId">

                    <label class="help-label">Unit Designation</label>
                    <input type="text" name="roomNumber" id="editRoomNo" class="modal-input" required>

                    <label class="help-label">Category</label>
                    <select name="roomType" id="editRoomType" class="modal-input">
                        <option value="Royal Suite">Royal Suite</option>
                        <option value="Ocean Deluxe">Ocean Deluxe</option>
                        <option value="Family Executive">Family Executive</option>
                        <option value="Panoramic Terrace">Panoramic Terrace</option>
                        <option value="Standard Haven">Standard Haven</option>
                    </select>

                    <div class="row">
                        <div class="col-6">
                            <label class="help-label">Climate</label>
                            <select name="climate" id="editClimate" class="modal-input">
                                <option value="AC">Air Conditioned</option>
                                <option value="Non-AC">Non-AC</option>
                            </select>
                        </div>
                        <div class="col-6">
                            <label class="help-label">Bed Type</label>
                            <select name="bedType" id="editBed" class="modal-input">
                                <option value="King">King Size</option>
                                <option value="Queen">Queen Size</option>
                                <option value="Double">Double Bed</option>
                                <option value="Twin">Twin Beds</option>
                            </select>
                        </div>
                    </div>

                    <label class="help-label">Rate (LKR)</label>
                    <input type="number" step="0.01" name="price" id="editPrice" class="modal-input" required>

                    <label class="help-label">Current Status</label>
                    <select name="status" id="editStatus" class="modal-input">
                        <option value="Available">Available</option>
                        <option value="Maintenance">Maintenance</option>
                        <option value="Reserved">Reserved</option>
                    </select>

                    <button type="submit" class="btn-portal mt-2">Save Changes</button>
                </form>
            </div>
        </div>
    </div>

    <!-- HELP PORTAL MODAL -->
    <div class="modal fade" id="helpPortalModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content help-modal-content">
                <div class="modal-body p-0">
                    <div class="row g-0">
                        <div class="col-md-5 d-none d-md-block portal-info-side">
                            <span class="help-label">Admin Support</span>
                            <h2 style="font-size: 2.2rem; font-weight: 300; margin-bottom: 20px;">Admin <br>Guidelines.</h2>
                            <div style="border-left: 2px solid var(--gold); padding-left: 15px; font-size: 0.8rem; color: rgba(255,255,255,0.5); font-weight: 300;">
                                "Precision in management ensures the standard of Ocean View excellence."
                            </div>
                        </div>
                        <div class="col-md-7 portal-form-side">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h5 style="font-family: 'Cormorant Garamond', serif; letter-spacing: 2px; text-transform: uppercase; color: var(--gold); margin:0;">Instructional Manual</h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" style="font-size: 0.7rem;"></button>
                            </div>
                            <div class="help-item">
                                <label class="help-label">01. Room Management</label>
                                <p class="help-text">Add new rooms via 'Add Room'. Edit existing rooms using the EDIT button on the inventory table. Update room type, pricing, climate, and availability status as needed.</p>
                            </div>
                            <div class="help-item">
                                <label class="help-label">02. Staff Management</label>
                                <p class="help-text">Register new staff accounts via 'Add Staff'. Assign roles carefully — reception staff only access the reception module, while admins have full system access.</p>
                            </div>
                            <div class="help-item">
                                <label class="help-label">03. Inventory Control</label>
                                <p class="help-text">Monitor room status in the Live Inventory Feed. Rooms marked 'Maintenance' are hidden from guest-facing reservations. Delete rooms only when permanently decommissioned.</p>
                            </div>
                            <div class="help-item">
                                <label class="help-label">04. Operational Logout</label>
                                <p class="help-text">Always logout when leaving the admin workspace. Admin credentials must never be shared with reception-level staff to maintain data security.</p>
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

        function openEditModal(id, no, type, climate, bed, price, status) {
            document.getElementById('editRoomId').value = id;
            document.getElementById('editRoomNo').value = no;
            document.getElementById('editRoomType').value = type;
            document.getElementById('editClimate').value = climate;
            document.getElementById('editBed').value = bed;
            document.getElementById('editPrice').value = price;
            document.getElementById('editStatus').value = status;
            new bootstrap.Modal(document.getElementById('updateRoomModal')).show();
        }

        function confirmDelete(id) {
            if(confirm('Delete this unit from inventory?')) {
                window.location.href = 'delete_room_process.jsp?id=' + id;
            }
        }

        function handleLogout(event, url) {
            event.preventDefault();
            if (confirm('Do you want to exit Admin Workspace?')) {
                sessionStorage.removeItem('admin_notified');
                window.location.href = url;
            }
        }

        function showToast(el) {
            if(el) {
                setTimeout(() => el.classList.add('active'), 500);
                setTimeout(() => el.classList.remove('active'), 5000);
            }
        }

        window.addEventListener('load', function() {
            const toast = document.getElementById('adminToast');
            const urlParams = new URLSearchParams(window.location.search);
            const status = urlParams.get('status');

            if (status === 'success' || status === 'room_success') {
                document.getElementById('toastTitle').innerText = "Operation Success";
                document.getElementById('toastMsg').innerText = "System records updated successfully.";
                document.getElementById('toastIcon').className = "fas fa-check-circle";
                document.getElementById('toastIcon').style.color = "var(--gold)";
                showToast(toast);
            } else if (!sessionStorage.getItem('admin_notified')) {
                showToast(toast);
                sessionStorage.setItem('admin_notified', 'true');
            }
        });
    </script>
</body>
</html>