<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Room Registration | Ocean View Resort</title>
    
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
            position: relative; 
            min-height: 100vh; 
            width: 100%;
            background: linear-gradient(var(--overlay), var(--overlay)),
                        url('https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=1920&q=80');
            background-size: cover; 
            background-position: center; 
            background-attachment: fixed;
            display: flex; 
            align-items: center; 
            justify-content: center;
            padding: 40px 0;
        }

        .portal-layout {
            display: flex; 
            width: 90%; 
            max-width: 1100px;
            background: rgba(10, 17, 20, 0.6); 
            backdrop-filter: blur(15px);
            border: 1px solid rgba(212, 175, 55, 0.2);
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        /* --- Info Side (Left) --- */
        .info-side {
            flex: 0.7; 
            padding: 60px; 
            border-right: 1px solid rgba(212, 175, 55, 0.1);
            display: flex; 
            flex-direction: column; 
            justify-content: center;
            background: rgba(0, 0, 0, 0.2);
        }

        .info-side .brand {
            font-family: 'Cormorant Garamond', serif; 
            font-size: 0.8rem;
            letter-spacing: 5px; 
            color: var(--gold); 
            text-transform: uppercase; 
            margin-bottom: 20px;
        }

        .info-side h2 {
            font-family: 'Cormorant Garamond', serif; 
            font-size: 2.8rem;
            font-weight: 300; 
            line-height: 1.1; 
            margin-bottom: 25px;
        }

        .staff-note {
            font-size: 0.85rem; 
            line-height: 1.8; 
            color: rgba(255, 255, 255, 0.6);
            border-left: 2px solid var(--gold); 
            padding-left: 20px; 
            font-weight: 300;
        }

        /* --- Form Side (Right) --- */
        .form-side {
            flex: 1.3; 
            padding: 60px;
            display: flex; 
            flex-direction: column; 
            justify-content: center;
        }

        .input-group-custom { margin-bottom: 25px; }
        
        .input-group-custom label {
            display: block; 
            font-size: 0.65rem; 
            text-transform: uppercase;
            letter-spacing: 2px; 
            color: var(--gold); 
            margin-bottom: 8px;
        }

        .input-group-custom input, .input-group-custom select {
            width: 100%; 
            background: transparent; 
            border: none;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            padding: 10px 0; 
            color: white; 
            outline: none; 
            transition: 0.4s; 
            font-weight: 300;
        }

        .input-group-custom select option { 
            background: var(--dark-accent); 
            color: white; 
        }

        .input-group-custom input:focus, .input-group-custom select:focus {
            border-bottom-color: var(--gold);
        }

        .price-wrapper { display: flex; align-items: center; }
        .currency { color: var(--gold); margin-right: 10px; font-size: 0.8rem; font-weight: 600; }

        .btn-establish {
            width: 100%; 
            padding: 15px; 
            background: var(--gold);
            color: var(--dark-accent); 
            border: none; 
            text-transform: uppercase;
            letter-spacing: 3px; 
            font-size: 0.75rem; 
            font-weight: 600;
            margin-top: 20px; 
            cursor: pointer; 
            transition: 0.4s;
        }

        .btn-establish:hover { background: white; color: black; }

        .back-btn {
            margin-top: 30px; 
            display: inline-block; 
            text-decoration: none;
            color: rgba(255, 255, 255, 0.3); 
            font-size: 0.7rem;
            letter-spacing: 2px; 
            text-transform: uppercase; 
            transition: 0.3s;
        }

        .back-btn:hover { color: var(--gold); }

        @media (max-width: 992px) {
            .info-side { display: none; }
            .portal-layout { max-width: 500px; width: 95%; }
            .page-wrapper { padding: 20px 0; }
        }
    </style>
</head>
<body>

    <div class="page-wrapper">
        <div class="portal-layout">
            
            <div class="info-side">
                <span class="brand">Inventory Control</span>
                <h2>Define New Sanctuaries.</h2>
                <div class="staff-note">
                    "Every room at Ocean View is a curated experience. Adding a new unit ensures our capacity for excellence continues to grow."
                </div>
            </div>

            <div class="form-side">
                <form action="${pageContext.request.contextPath}/AddRoomServlet" method="POST">
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Room Designation</label>
                                <input type="text" name="roomNum" placeholder="e.g. B-302" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Sanctuary Category</label>
                                <select name="type" required>
                                    <option value="" selected disabled>Select Category</option>
                                    <option value="Royal Suite">Royal Suite</option>
                                    <option value="Ocean Deluxe">Ocean Deluxe</option>
                                    <option value="Family Executive">Family Executive</option>
                                    <option value="Panoramic Terrace">Panoramic Terrace</option>
                                    <option value="Standard Haven">Standard Haven</option>
                                    <option value="Single Voyager">Single Voyager</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Climate Specification</label>
                                <select name="climate" required>
                                    <option value="AC">Air Conditioned (A/C)</option>
                                    <option value="Non-AC">Non-Air Conditioned (Non-A/C)</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Nightly Rate</label>
                                <div class="price-wrapper">
                                    <span class="currency">LKR</span>
                                    <input type="number" name="price" placeholder="0.00" step="100" required>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Bed Configuration</label>
                                <select name="bedType">
                                    <option value="King">King Size</option>
                                    <option value="Queen">Queen Size</option>
                                    <option value="Double">Double Bed</option>
                                    <option value="Twin">Twin Beds</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-group-custom">
                                <label>Initial Status</label>
                                <select name="status">
                                    <option value="Available">Available Now</option>
                                    <option value="Maintenance">Under Maintenance</option>
                                    <option value="Reserved">Reserved</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="btn-establish">
                        Register Sanctuary
                    </button>
                </form>

                <a href="${pageContext.request.contextPath}/Views/admin_dashboard.jsp" class="back-btn">
                    <i class="fas fa-arrow-left me-1"></i> Return to Workspace
                </a>
            </div>

        </div>
    </div>

</body>
</html>