<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View Resort | Galle</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Montserrat:wght@200;300;400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

    <style>
        :root {
            --overlay: rgba(15, 32, 39, 0.4);
            --gold: #d4af37;
            --dark: #0f2027;
            --light-bg: #fafafa;
        }

        /* --- PRELOADER STYLES --- */
        #preloader {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background-color: var(--dark); z-index: 9999;
            display: flex; justify-content: center; align-items: center;
            transition: transform 1s cubic-bezier(0.85, 0, 0.15, 1);
        }
        .loader-text {
            font-family: 'Cormorant Garamond', serif; font-size: 2.5rem;
            color: rgba(212, 175, 55, 0.1); letter-spacing: 15px;
            text-transform: uppercase; position: relative; font-weight: 300;
        }
        .loader-text::after {
            content: "OCEAN VIEW"; position: absolute; left: 0; top: 0;
            width: 0; height: 100%; color: var(--gold); overflow: hidden;
            white-space: nowrap; border-right: 1px solid var(--gold);
            animation: fillProgress 2s forwards ease-in-out;
        }
        @keyframes fillProgress { 0% { width: 0; } 100% { width: 100%; } }
        body.loaded #preloader { transform: translateY(-100%); }

        /* --- CORE PAGE STYLES --- */
        body { 
            overflow: hidden; height: 100%; margin: 0;
            font-family: 'Montserrat', sans-serif; color: var(--dark);
            scroll-behavior: smooth;
        }
        body.loaded { overflow-y: auto; }
        h1, h2, h3, h4, .font-serif { font-family: 'Cormorant Garamond', serif; }

        /* Navigation */
        .navbar {
            position: absolute; top: 0; width: 100%; padding: 30px;
            background: transparent !important; border-bottom: 1px solid rgba(255,255,255,0.2);
            z-index: 1000;
        }
        .nav-link {
            color: white !important; text-transform: uppercase;
            letter-spacing: 2px; font-size: 0.8rem; margin: 0 15px;
        }

        /* Hero Section */
        .hero-bg {
            background: linear-gradient(var(--overlay), var(--overlay)), 
                        url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1920&q=80');
            background-size: cover; background-position: center; background-attachment: fixed;
            height: 100vh; display: flex; flex-direction: column;
            justify-content: center; align-items: center; text-align: center; color: white;
        }
        .hero-title { font-size: 5.5rem; font-weight: 300; letter-spacing: 8px; }
        .hero-subtitle { font-size: 1.2rem; letter-spacing: 10px; text-transform: uppercase; margin-bottom: 40px; }
        
        .btn-ghost {
            border: 1px solid white; color: white; padding: 12px 40px;
            text-decoration: none; transition: 0.4s; text-transform: uppercase;
            letter-spacing: 2px; background: rgba(255,255,255,0.05); backdrop-filter: blur(5px);
        }
        .btn-ghost:hover { background: white; color: #000; }

        /* Global Section Headers */
        section { padding: 60px 0; }
        .section-title { font-size: 3.5rem; text-align: center; margin-bottom: 5px; }
        .section-subtitle { 
            text-align: center; letter-spacing: 4px; text-transform: uppercase; 
            font-size: 0.8rem; color: var(--gold); display: block; margin-bottom: 10px; 
        }

        /* Facilities - Hover Animation එකක් දැම්මා */
        .facility-card {
            transition: transform 0.4s ease;
            padding: 20px;
        }
        .facility-card:hover {
            transform: translateY(-10px);
        }
        .facility-card i { color: var(--gold); margin-bottom: 20px; transition: 0.4s; }
        .facility-card:hover i { transform: scale(1.1); }

        /* Room Cards */
        .room-card { position: relative; overflow: hidden; border: none; }
        .room-img-container { height: 400px; overflow: hidden; }
        .room-img-container img {
            width: 100%; height: 100%; object-fit: cover; transition: transform 1.2s ease;
        }
        .room-card:hover .room-img-container img { transform: scale(1.1); }
        .room-overlay {
            position: absolute; bottom: 0; left: 0; right: 0;
            background: linear-gradient(transparent, rgba(0,0,0,0.8));
            color: white; padding: 30px 20px;
        }
        .price-tag {
            background: var(--gold); color: white; padding: 5px 15px;
            font-size: 0.75rem; display: inline-block; margin-top: 10px;
        }

        /* Heritage Section */
        #heritage img { filter: grayscale(30%); transition: 0.5s; }
        #heritage img:hover { filter: grayscale(0%); }

        /* Dining Section (Parallax) */
        .dining-bg {
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                        url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1920');
            background-size: cover; background-attachment: fixed; color: white;
        }

        /* Sticky Portal Tab */
        .reserve-tab {
            position: fixed; right: 0; top: 50%; transform: translateY(-50%) rotate(-90deg);
            transform-origin: right bottom; background: var(--gold); padding: 12px 35px;
            color: white; text-transform: uppercase; letter-spacing: 3px;
            font-size: 0.75rem; cursor: pointer; z-index: 100; border: none;
        }

        footer { background: #0a1114; color: rgba(255,255,255,0.6); padding: 80px 0 30px; }
    </style>
</head>
<body>

    <div id="preloader">
        <div class="loader-text">Ocean View</div>
    </div>

    <button class="reserve-tab" onclick="location.href='login.jsp'">Staff Portal</button>

    <nav class="navbar navbar-expand-lg">
        <div class="container justify-content-center">
            <div class="navbar-nav">
                <a class="nav-link" href="#home">Home</a>
                <a class="nav-link" href="#facilities">Facilities</a>
                <a class="nav-link" href="#rooms">Rooms</a>
                <a class="nav-link" href="#heritage">Heritage</a>
                <a class="nav-link" href="login.jsp">Portal</a>
            </div>
        </div>
    </nav>

    <section class="hero-bg" id="home" style="padding:0;">
        <p class="hero-subtitle">The Spirit of Galle</p>
        <h1 class="hero-title">OCEAN VIEW</h1>
        <div class="mt-4">
            <a href="#rooms" class="btn-ghost">View Sanctuaries</a>
        </div>
    </section>

    <section id="facilities">
        <div class="container text-center">
            <span class="section-subtitle" data-aos="fade-up">Exquisite Services</span>
            <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">The Experience</h2>
            <div class="row g-5 mt-4">
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="200">
                    <div class="facility-card">
                        <i class="fas fa-water fa-3x"></i>
                        <h4 class="font-serif">Infinity Pool</h4>
                        <p class="small fw-light">Where the azure sky meets the endless Indian Ocean.</p>
                    </div>
                </div>
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="400">
                    <div class="facility-card">
                        <i class="fas fa-spa fa-3x"></i>
                        <h4 class="font-serif">Wellness Spa</h4>
                        <p class="small fw-light">Ancient Ayurvedic healing meets modern luxury.</p>
                    </div>
                </div>
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="600">
                    <div class="facility-card">
                        <i class="fas fa-utensils fa-3x"></i>
                        <h4 class="font-serif">Fine Dining</h4>
                        <p class="small fw-light">A curated culinary journey of spice and sea.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="rooms" class="bg-light">
        <div class="container">
            <span class="section-subtitle" data-aos="fade-up">Accommodation</span>
            <h2 class="section-title" data-aos="fade-up">Guest Sanctuaries</h2>
            
            <div class="row g-4 mt-4">
                <div class="col-md-4" data-aos="zoom-in" data-aos-delay="100">
                    <div class="room-card">
                        <div class="room-img-container">
                            <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32?auto=format&fit=crop&w=800" alt="Standard">
                        </div>
                        <div class="room-overlay">
                            <h4 class="font-serif">Standard Haven</h4>
                            <div class="price-tag">LKR 10,000 / Night</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4" data-aos="zoom-in" data-aos-delay="300">
                    <div class="room-card">
                        <div class="room-img-container">
                            <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800" alt="Deluxe">
                        </div>
                        <div class="room-overlay">
                            <h4 class="font-serif">Deluxe Ocean</h4>
                            <div class="price-tag">LKR 15,000 / Night</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4" data-aos="zoom-in" data-aos-delay="500">
                    <div class="room-card">
                        <div class="room-img-container">
                            <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=800" alt="Royal">
                        </div>
                        <div class="room-overlay">
                            <h4 class="font-serif">Royal Suite</h4>
                            <div class="price-tag">LKR 25,000 / Night</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="heritage">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6" data-aos="fade-right">
                    <img src="https://images.unsplash.com/photo-1544148103-0773bf10d330?auto=format&fit=crop&w=800" class="img-fluid shadow-lg" alt="Heritage">
                </div>
                <div class="col-md-6 ps-md-5" data-aos="fade-left">
                    <span class="section-subtitle" style="text-align:left;">Legacy of Galle</span>
                    <h2 class="section-title" style="text-align:left; font-size: 2.8rem;">Where History Meets the Horizon</h2>
                    <p class="mt-4 fw-light text-muted" style="line-height: 2;">
                        Located on the edge of the historic southern coast, Ocean View Resort is a tribute to the colonial charm of Galle. 
                        We offer a sanctuary for those who seek the whispers of the ocean and the timeless elegance of Sri Lankan hospitality.
                    </p>
                    <a href="#" class="btn mt-3" style="color:var(--gold); border:1px solid var(--gold); border-radius:0; padding:10px 30px; letter-spacing:2px; text-transform:uppercase; font-size:0.7rem;">Our Heritage</a>
                </div>
            </div>
        </div>
    </section>

    <section id="dining" class="dining-bg">
        <div class="container text-center">
            <span class="section-subtitle" style="color:var(--gold);" data-aos="fade-up">Gourmet Selection</span>
            <h2 class="section-title text-white" data-aos="fade-up" data-aos-delay="200">Culinary Excellence</h2>
            <div class="row g-4 mt-5">
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
                    <h3 class="font-serif">The Veranda</h3>
                    <p class="small opacity-75">Breakfast with an ocean breeze.</p>
                </div>
                <div class="col-md-4 border-start border-end border-secondary" data-aos="fade-up" data-aos-delay="300">
                    <h3 class="font-serif">Spice Route</h3>
                    <p class="small opacity-75">Authentic Sri Lankan fine dining.</p>
                </div>
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="500">
                    <h3 class="font-serif">Azure Bar</h3>
                    <p class="small opacity-75">Sunset cocktails and spirits.</p>
                </div>
            </div>
        </div>
    </section>

    <section id="moments" class="pb-0">
        <div class="container text-center mb-5">
            <span class="section-subtitle" data-aos="fade-up">Visual Story</span>
            <h2 class="section-title" data-aos="fade-up">#OceanViewMoments</h2>
        </div>
        <div class="row g-0">
            <div class="col-md-3 col-6" data-aos="zoom-in"><img src="https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=600" class="img-fluid w-100" style="height:300px; object-fit:cover;"></div>
            <div class="col-md-3 col-6" data-aos="zoom-in" data-aos-delay="100"><img src="https://images.unsplash.com/photo-1445019980597-93fa8acb246c?auto=format&fit=crop&w=600" class="img-fluid w-100" style="height:300px; object-fit:cover;"></div>
            <div class="col-md-3 col-6" data-aos="zoom-in" data-aos-delay="200"><img src="https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=600" class="img-fluid w-100" style="height:300px; object-fit:cover;"></div>
            <div class="col-md-3 col-6" data-aos="zoom-in" data-aos-delay="300"><img src="https://images.unsplash.com/photo-1540518614846-7eded433c457?auto=format&fit=crop&w=600" class="img-fluid w-100" style="height:300px; object-fit:cover;"></div>
        </div>
    </section>

    <footer>
        <div class="container">
            <div class="row g-4">
                <div class="col-md-6">
                    <h3 class="text-white font-serif mb-4">OCEAN VIEW</h3>
                    <p>Experience the ultimate coastal luxury in Galle. Our resort blends colonial heritage with the warmth of modern Sri Lankan hospitality.</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <h5 class="text-white mb-3">Contact Sanctuary</h5>
                    <p>Galle Road, Galle, Sri Lanka<br>+94 91 222 3344<br>concierge@oceanview.lk</p>
                </div>
            </div>
            <div class="text-center mt-5 pt-4 border-top border-secondary">
                <p class="small">&copy; 2026 Ocean View Resort. Crafted for Excellence.</p>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>

    <script>
        // Preloader Logic
        window.addEventListener('load', function() {
            setTimeout(function() {
                document.body.classList.add('loaded');
                // AOS initialize කළේ preloader එක ඉවර වුණාට පස්සේ
                AOS.init({
                    duration: 1000,
                    once: true,
                    offset: 100
                });
            }, 2200);
        });
    </script>
</body>
</html>