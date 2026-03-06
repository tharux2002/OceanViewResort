<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guest Registration | Ocean View Resort</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Montserrat:wght@200;300;400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --gold: #d4af37;
            --dark-bg: #0f2027; 
            --dark-accent: #0a1114;
            --overlay: rgba(10, 17, 20, 0.8);
        }

        body, html {
            height: 100%; margin: 0;
            font-family: 'Montserrat', sans-serif;
            background-color: var(--dark-bg);
            color: white; overflow: hidden;
        }

        .page-wrapper {
            position: relative; height: 100vh; width: 100%;
            background: linear-gradient(var(--overlay), var(--overlay)),
                        url('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1920&q=80');
            background-size: cover; background-position: center;
            display: flex; align-items: center; justify-content: center;
        }

        .portal-layout {
            display: flex; width: 90%; max-width: 1000px;
            background: rgba(10, 17, 20, 0.6); backdrop-filter: blur(15px);
            border: 1px solid rgba(212, 175, 55, 0.2);
            box-shadow: 0 25px 50px rgba(0,0,0,0.6);
        }

        .info-side {
            flex: 1; padding: 60px; border-right: 1px solid rgba(212, 175, 55, 0.1);
            display: flex; flex-direction: column; justify-content: center;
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

        .form-side {
            flex: 0.9; padding: 60px; background: rgba(0, 0, 0, 0.2);
            display: flex; flex-direction: column; justify-content: center;
        }

        .input-group-custom { margin-bottom: 25px; position: relative; }
        .input-group-custom label {
            display: block; font-size: 0.65rem; text-transform: uppercase;
            letter-spacing: 2px; color: var(--gold); margin-bottom: 10px;
        }

        .input-group-custom i {
            position: absolute; right: 0; bottom: 12px;
            color: rgba(212, 175, 55, 0.5); font-size: 0.9rem;
        }

        .input-group-custom input {
            width: 100%; background: transparent; border: none;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            padding: 10px 25px 10px 0; color: white; outline: none; transition: 0.4s; font-weight: 300;
        }

        .input-group-custom input:focus { border-bottom-color: var(--gold); }

        .btn-authenticate {
            width: 100%; padding: 15px; background: var(--gold);
            color: var(--dark-accent); border: none; text-transform: uppercase;
            letter-spacing: 3px; font-size: 0.75rem; font-weight: 600;
            margin-top: 20px; cursor: pointer; transition: 0.4s;
        }

        .btn-authenticate:hover { background: white; color: black; transform: translateY(-2px); }

        /* නිවැරදි කළ CSS කොටස */
        .back-link {
            margin-top: 25px; 
            display: inline-flex; 
            align-items: center;
            text-decoration: none;
            color: rgba(255, 255, 255, 0.4); 
            font-size: 0.7rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            transition: 0.3s ease;
        }

        .back-link:hover {
            color: var(--gold);
            transform: translateX(-5px); /* පොඩි animation එකක් */
        }

        @media (max-width: 992px) {
            .info-side { display: none; }
            .portal-layout { max-width: 450px; }
        }
    </style>
</head>
<body>

    <div class="page-wrapper">
        <div class="portal-layout">
            
            <div class="info-side">
                <span class="brand">Guest Relations</span>
                <h2>The Art of Welcome.</h2>
                <div class="staff-note">
                    "Every guest who enters Ocean View is a VIP. Registering their identity is the first step in crafting their personalized sanctuary experience."
                </div>
            </div>

            <div class="form-side">
                <form action="../AddGuestServlet" method="POST">
                    
                    <div class="input-group-custom">
                        <label>Full Name</label>
                        <input type="text" name="guestName" placeholder="Guest Name" required>
                        <i class="fas fa-user"></i>
                    </div>

                    <div class="input-group-custom">
                        <label>Identity / Passport</label>
                        <input type="text" name="passport" placeholder="ID Number" required>
                        <i class="fas fa-id-card"></i>
                    </div>

                    <div class="input-group-custom">
                        <label>Email Address</label>
                        <input type="email" name="email" placeholder="example@mail.com">
                        <i class="fas fa-envelope"></i>
                    </div>

                    <div class="input-group-custom">
                        <label>Contact Number</label>
                        <input type="text" name="phone" placeholder="+94 ...">
                        <i class="fas fa-phone"></i>
                    </div>

                    <button type="submit" class="btn-authenticate">
                        Register Identity
                    </button>
                </form>

                <a href="reception_dashboard.jsp" class="back-link">
                    <i class="fas fa-arrow-left me-2"></i> Return to Hub
                </a>
            </div>

        </div>
    </div>

</body>
</html>