<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    String lang = request.getParameter("lang");
    if (lang != null) session.setAttribute("lang", lang);
    String currentLang = (String) session.getAttribute("lang");
    if (currentLang == null) currentLang = "en";
%>
<fmt:setLocale value="<%= currentLang %>"/>
<fmt:setBundle basename="messages" var="msg"/>

<!DOCTYPE html>
<html lang="<%= currentLang %>">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="site.title" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ===== YOUR EXISTING THEME ===== */
        :root {
            --primary: #7A1F3D;
            --primary-dark: #5c162d;
            --gold: #D4AF37;
            --gold-light: #e8c84a;
            --gold-gradient: linear-gradient(135deg, #D4AF37, #f0d060);
            --saffron: #F4A261;
            --ivory: #FFFDF8;
            --white: #ffffff;
            --dark: #2D2D2D;
            --dark-light: #4a4a4a;
            --shadow-sm: 0 4px 20px rgba(0,0,0,0.06);
            --shadow-md: 0 12px 40px rgba(0,0,0,0.08);
            --radius: 20px;
        }
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background: var(--ivory);
            color: var(--dark);
            overflow-x: hidden;
        }
        .container { max-width:1200px; margin:0 auto; padding:0 24px; }
        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.6rem;
            font-weight:700;
            line-height:1.2;
            margin-bottom:16px;
        }
        .section-title span { color: var(--gold); }
        .section-sub { font-size:1.05rem; color: var(--dark-light); max-width:580px; margin:0 auto 40px; line-height:1.7; }
        .btn-primary-custom {
            background: var(--gold-gradient);
            color: #1a1a1a;
            padding:14px 34px;
            border-radius:60px;
            font-weight:600;
            border:none;
            transition:all 0.3s;
            box-shadow:0 8px 30px rgba(212,175,55,0.35);
        }
        .btn-primary-custom:hover {
            transform:translateY(-3px) scale(1.02);
            box-shadow:0 14px 40px rgba(212,175,55,0.5);
        }
        .btn-outline-light {
            background:transparent;
            color:#fff;
            border:2px solid rgba(255,255,255,0.5);
            padding:14px 34px;
            border-radius:60px;
            font-weight:600;
            transition:all 0.3s;
        }
        .btn-outline-light:hover { background:#fff; color:var(--primary); border-color:#fff; transform:translateY(-3px); }
        /* Navbar */
        .navbar-custom {
            position:fixed; top:0; left:0; width:100%; z-index:1000;
            padding:16px 0;
            transition:all 0.4s;
            background: transparent;
        }
        .navbar-custom.scrolled {
            background: rgba(255,253,248,0.92);
            backdrop-filter: blur(16px);
            box-shadow: 0 4px 30px rgba(0,0,0,0.06);
            padding:10px 0;
            border-bottom:1px solid rgba(212,175,55,0.15);
        }
        .navbar-brand {
            font-family: 'Playfair Display', serif;
            font-size:1.5rem;
            font-weight:700;
            color:var(--dark);
        }
        .navbar-brand i { color:var(--gold); }
        .navbar-brand span { color:var(--gold); }
        .nav-link { color:var(--dark) !important; font-weight:500; transition:color 0.3s; }
        .nav-link:hover { color:var(--gold) !important; }
        /* Hero */
        .hero {
            min-height:100vh;
            display:flex;
            align-items:center;
            background: linear-gradient(160deg, #7A1F3D 0%, #4d1327 40%, #2d0a17 100%);
            padding:120px 0 80px;
            position:relative;
            overflow:hidden;
        }
        .hero .container { position:relative; z-index:2; }
        .hero h1 {
            font-family: 'Playfair Display', serif;
            font-size:4rem;
            font-weight:700;
            color:#fff;
            line-height:1.1;
        }
        .hero h1 span { background: var(--gold-gradient); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; }
        .hero p { font-size:1.2rem; color:rgba(255,255,255,0.8); margin-bottom:32px; }
        .hero-stats .stat-number { font-family:'Playfair Display', serif; font-size:1.8rem; font-weight:700; color:var(--gold); }
        .hero-stats .stat-label { font-size:0.8rem; color:rgba(255,255,255,0.6); }
        /* Profile Cards */
        .profile-card {
            background: var(--white);
            border-radius: var(--radius);
            padding:24px 20px;
            box-shadow: var(--shadow-sm);
            transition: all 0.4s;
            border:1px solid rgba(212,175,55,0.06);
            text-align: center;
            position: relative;
        }
        .profile-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-md);
            border-color:rgba(212,175,55,0.15);
        }
        .profile-card .photo {
            width:120px;
            height:120px;
            border-radius:50%;
            margin:0 auto 12px;
            background:linear-gradient(135deg, rgba(212,175,55,0.1), rgba(122,31,61,0.1));
            border:3px solid var(--gold);
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:3.4rem;
            color:var(--gold);
            overflow:hidden;
            position:relative;
        }
        .profile-card .photo img {
            width:100%;
            height:100%;
            object-fit:cover;
            border-radius:50%;
        }
        /* Other styles remain same */
        .footer { background:var(--primary); color:rgba(255,255,255,0.8); padding:60px 0 30px; }
        .footer a { color:rgba(255,255,255,0.7); transition:0.3s; text-decoration:none; }
        .footer a:hover { color:var(--gold); }
        .footer .social-icon { width:40px; height:40px; border-radius:50%; background:rgba(255,255,255,0.06); display:inline-flex; align-items:center; justify-content:center; transition:0.3s; color:#fff; }
        .footer .social-icon:hover { background:var(--gold); color:#1a1a1a; transform:translateY(-3px); }
        /* Success Story Card */
        .story-card {
            background: var(--white);
            border-radius: var(--radius);
            padding:24px;
            box-shadow: var(--shadow-sm);
            transition: all 0.4s;
            border:1px solid rgba(212,175,55,0.06);
            text-align: center;
        }
        .story-card:hover {
            transform: translateY(-6px);
            box-shadow: var(--shadow-md);
        }
        /* Responsive */
        @media (max-width:768px) {
            .hero h1 { font-size:2.6rem; }
            .section-title { font-size:2rem; }
        }
    </style>
</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg navbar-custom" id="navbar">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="fas fa-ring"></i> Samaj <span>Vivah</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center gap-3">
                <li class="nav-item"><a class="nav-link" href="#features"><fmt:message key="nav.features" bundle="${msg}"/></a></li>
                <li class="nav-item"><a class="nav-link" href="#profiles"><fmt:message key="nav.profiles" bundle="${msg}"/></a></li>
                <li class="nav-item"><a class="nav-link" href="#stories"><fmt:message key="nav.stories" bundle="${msg}"/></a></li>
                <li class="nav-item"><a class="nav-link" href="#contact"><fmt:message key="nav.contact" bundle="${msg}"/></a></li>
                <!-- Language Switcher -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="langDropdown" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-globe"></i> <span><%= currentLang.toUpperCase() %></span>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="?lang=en">English</a></li>
                        <li><a class="dropdown-item" href="?lang=hi">हिन्दी</a></li>
                        <li><a class="dropdown-item" href="?lang=gu">ગુજરાતી</a></li>
                    </ul>
                </li>
                <c:choose>
    <c:when test="${sessionScope.user != null}">
    <li class="nav-item">
        <a class="nav-link" href="dashboard">
            <i class="fas fa-user-circle"></i> My Dashboard
        </a>
    </li>
    <li class="nav-item">
        <a class="nav-link" href="profile">
            <i class="fas fa-user-edit"></i> Edit Profile
        </a>
    </li>
    <c:if test="${sessionScope.user.role == 'ADMIN'}">
        <li class="nav-item">
            <a class="nav-link" href="admin/dashboard">
                <i class="fas fa-user-cog"></i> Admin Panel
            </a>
        </li>
    </c:if>
    <li class="nav-item">
        <a class="nav-link" href="logout">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </li>
    <!-- Navbar mein profile photo -->
    <li class="nav-item">
        <c:choose>
            <c:when test="${not empty sessionScope.profile.photo}">
                <img src="${pageContext.request.contextPath}/${sessionScope.profile.photo}" 
                     width="40" height="40" class="rounded-circle" alt="Profile">
            </c:when>
            <c:otherwise>
                <i class="fas fa-user-circle fa-2x" style="color:#D4AF37;"></i>
            </c:otherwise>
        </c:choose>
    </li>
</c:when>
<c:otherwise>
    <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
    <li class="nav-item"><a class="btn btn-primary-custom" href="register.jsp">Register</a></li>
</c:otherwise>
</c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- ===== HERO ===== -->
<section class="hero" id="home">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 text-white">
                <h1><fmt:message key="hero.title" bundle="${msg}"/></h1>
                <p><fmt:message key="hero.subtitle" bundle="${msg}"/></p>
                <div class="d-flex flex-wrap gap-3 mb-4">
                    <a href="register.jsp" class="btn btn-primary-custom"><i class="fas fa-heart"></i> <fmt:message key="hero.register" bundle="${msg}"/></a>
                    <a href="#profiles" class="btn btn-outline-light"><i class="fas fa-search"></i> <fmt:message key="hero.browse" bundle="${msg}"/></a>
                </div>
                <div class="hero-stats row row-cols-2 row-cols-sm-4 g-3">
                    <div class="col"><span class="stat-number counter" data-target="500">0</span><span class="stat-label"> <fmt:message key="stat.members" bundle="${msg}"/></span></div>
                    <div class="col"><span class="stat-number counter" data-target="100">0</span><span class="stat-label"> <fmt:message key="stat.families" bundle="${msg}"/></span></div>
                    <div class="col"><span class="stat-number">100%</span><span class="stat-label"> <fmt:message key="stat.privacy" bundle="${msg}"/></span></div>
                    <div class="col"><span class="stat-number">₹<span class="counter" data-target="100">0</span></span><span class="stat-label"> <fmt:message key="stat.lifetime" bundle="${msg}"/></span></div>
                </div>
            </div>
            <div class="col-lg-6 text-center d-none d-lg-block">
                <div class="bg-white bg-opacity-10 rounded-circle p-5 d-inline-block border border-gold border-opacity-25" style="width:400px;height:400px;display:flex;align-items:center;justify-content:center;">
                    <i class="fas fa-rings" style="font-size:8rem;color:rgba(212,175,55,0.3);"></i>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== FEATURES ===== -->
<section id="features" class="py-5">
    <div class="container">
        <div class="text-center">
            <span class="badge bg-warning bg-opacity-10 text-warning px-3 py-2 rounded-pill"><fmt:message key="features.tag" bundle="${msg}"/></span>
            <h2 class="section-title"><fmt:message key="features.title" bundle="${msg}"/></h2>
            <p class="section-sub"><fmt:message key="features.sub" bundle="${msg}"/></p>
        </div>
        <div class="row g-4">
            <div class="col-md-4"><div class="profile-card"><div class="icon" style="font-size:2.6rem;color:var(--gold);"><i class="fas fa-user-check"></i></div><h5><fmt:message key="feature.verified" bundle="${msg}"/></h5><p><fmt:message key="feature.verified.desc" bundle="${msg}"/></p></div></div>
            <div class="col-md-4"><div class="profile-card"><div class="icon" style="font-size:2.6rem;color:var(--gold);"><i class="fas fa-shield-alt"></i></div><h5><fmt:message key="feature.privacy" bundle="${msg}"/></h5><p><fmt:message key="feature.privacy.desc" bundle="${msg}"/></p></div></div>
            <div class="col-md-4"><div class="profile-card"><div class="icon" style="font-size:2.6rem;color:var(--gold);"><i class="fas fa-users"></i></div><h5><fmt:message key="feature.family" bundle="${msg}"/></h5><p><fmt:message key="feature.family.desc" bundle="${msg}"/></p></div></div>
            <div class="col-md-4"><div class="profile-card"><div class="icon" style="font-size:2.6rem;color:var(--gold);"><i class="fas fa-sliders-h"></i></div><h5><fmt:message key="feature.search" bundle="${msg}"/></h5><p><fmt:message key="feature.search.desc" bundle="${msg}"/></p></div></div>
            <div class="col-md-4"><div class="profile-card"><div class="icon" style="font-size:2.6rem;color:var(--gold);"><i class="fas fa-handshake"></i></div><h5><fmt:message key="feature.connect" bundle="${msg}"/></h5><p><fmt:message key="feature.connect.desc" bundle="${msg}"/></p></div></div>
            <div class="col-md-4"><div class="profile-card"><div class="icon" style="font-size:2.6rem;color:var(--gold);"><i class="fas fa-star"></i></div><h5><fmt:message key="feature.trust" bundle="${msg}"/></h5><p><fmt:message key="feature.trust.desc" bundle="${msg}"/></p></div></div>
        </div>
    </div>
</section>

<!-- ===== FEATURED PROFILES ===== -->
<section id="profiles" class="py-5">
    <div class="container">
        <div class="text-center">
            <span class="badge bg-warning bg-opacity-10 text-warning px-3 py-2 rounded-pill"><fmt:message key="profiles.tag" bundle="${msg}"/></span>
            <h2 class="section-title"><fmt:message key="profiles.title" bundle="${msg}"/></h2>
            <p class="section-sub"><fmt:message key="profiles.sub" bundle="${msg}"/></p>
        </div>
        <div class="row g-4">
            <c:choose>
                <c:when test="${not empty profiles}">
                    <c:forEach items="${profiles}" var="p" varStatus="status">
                        <c:if test="${status.index < 8}">
                            <div class="col-lg-3 col-md-4 col-sm-6">
                                <div class="profile-card text-center">
                                    <div class="photo mx-auto position-relative">
                                        <c:choose>
                                            <c:when test="${not empty p.photo}">
                                                <img src="${pageContext.request.contextPath}/${p.photo}" width="120" height="120" class="rounded-circle">
                                            </c:when>
                                            <c:otherwise>
                                                <i class="fas fa-user-circle fa-5x" style="font-size:3.4rem;color:var(--gold);"></i>
                                            </c:otherwise>
                                        </c:choose>
                                        <c:if test="${p.verifiedBadge}">
                                            <span class="badge bg-success position-absolute bottom-0 end-0 m-1">
                                                <i class="fas fa-check-circle"></i> Verified
                                            </span>
                                        </c:if>
                                    </div>
                                    <h5>${p.user.fullName}</h5>
                                    <p class="small text-muted">${p.occupation} • ${p.age}</p>
                                    <p class="small text-muted"><i class="fas fa-map-marker-alt"></i> ${p.city}</p>
                                    <div class="d-flex justify-content-center gap-2">
                                        <a href="viewProfile?userId=${p.user.id}" class="btn btn-sm btn-primary-custom">View</a>
                                        <a href="interest?receiverId=${p.user.id}" class="btn btn-sm btn-outline-secondary">Interest</a>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12 text-center text-muted">
                        <p>No profiles available yet. Be the first to register!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<!-- ===== SUCCESS STORIES ===== -->
<section id="stories" class="py-5">
    <div class="container">
        <div class="text-center">
            <span class="badge bg-warning bg-opacity-10 text-warning px-3 py-2 rounded-pill"><fmt:message key="stories.tag" bundle="${msg}"/></span>
            <h2 class="section-title"><fmt:message key="stories.title" bundle="${msg}"/></h2>
            <p class="section-sub"><fmt:message key="stories.sub" bundle="${msg}"/></p>
        </div>
        <div class="row g-4">
            <c:choose>
                <c:when test="${not empty stories}">
                    <c:forEach items="${stories}" var="story">
                        <div class="col-md-4">
                            <div class="story-card text-center">
                                <div class="rounded-circle bg-gold bg-opacity-10 p-3 d-inline-block mb-3">
                                    <c:choose>
                                        <c:when test="${not empty story.image}">
                                            <img src="${pageContext.request.contextPath}/${story.image}" width="60" height="60" class="rounded-circle">
                                        </c:when>
                                        <c:otherwise>
                                            <i class="fas fa-heart" style="font-size:2rem;color:var(--gold);"></i>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <blockquote class="fst-italic">"${story.description}"</blockquote>
                                <div class="fw-bold">— ${story.user.fullName} <small class="text-muted">${story.title}</small></div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12 text-center text-muted">
                        <p>No success stories yet. Be the first to share your story!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>
<!-- ===== CONTACT ===== -->
<section id="contact" class="py-5 bg-light">
    <div class="container">
        <div class="text-center">
            <h2 class="section-title"><fmt:message key="contact.title" bundle="${msg}"/></h2>
            <p class="section-sub"><fmt:message key="contact.sub" bundle="${msg}"/></p>
        </div>
        <div class="row g-4">
            <div class="col-md-6">
                <div class="card p-4 shadow-sm">
                    <form action="contact" method="post">
                        <div class="mb-3"><label class="form-label"><fmt:message key="contact.name" bundle="${msg}"/></label><input type="text" class="form-control" name="name" required></div>
                        <div class="mb-3"><label class="form-label"><fmt:message key="contact.phone" bundle="${msg}"/></label><input type="tel" class="form-control" name="phone"></div>
                        <div class="mb-3"><label class="form-label"><fmt:message key="contact.email" bundle="${msg}"/></label><input type="email" class="form-control" name="email" required></div>
                        <div class="mb-3"><label class="form-label"><fmt:message key="contact.message" bundle="${msg}"/></label><textarea class="form-control" name="message" rows="4" required></textarea></div>
                        <button type="submit" class="btn btn-primary-custom w-100"><i class="fas fa-paper-plane"></i> <fmt:message key="contact.send" bundle="${msg}"/></button>
                    </form>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card p-4 shadow-sm h-100 d-flex align-items-center justify-content-center" style="min-height:300px;background:#f1f3f5;">
                    <i class="fas fa-map-marked-alt" style="font-size:4rem;color:var(--gold);opacity:0.4;"></i>
                    <p class="mt-3"><fmt:message key="contact.map" bundle="${msg}"/></p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== FOOTER ===== -->
<footer class="footer">
    <div class="container">
        <div class="row g-4">
            <div class="col-md-4">
                <h5 class="text-white"><i class="fas fa-ring text-warning"></i> Samaj <span class="text-warning">Vivah</span></h5>
                <p class="small"><fmt:message key="footer.about" bundle="${msg}"/></p>
                <div class="d-flex gap-3">
                    <a href="#" class="social-icon"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="social-icon"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="social-icon"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="social-icon"><i class="fab fa-youtube"></i></a>
                </div>
            </div>
            <div class="col-md-2"><h6 class="text-white"><fmt:message key="footer.quick" bundle="${msg}"/></h6><ul class="list-unstyled small"><li><a href="#">About</a></li><li><a href="#">Find Match</a></li><li><a href="#">Membership</a></li></ul></div>
            <div class="col-md-2"><h6 class="text-white"><fmt:message key="footer.privacy" bundle="${msg}"/></h6><ul class="list-unstyled small"><li><a href="#">Privacy Policy</a></li><li><a href="#">Terms</a></li><li><a href="#">Cookies</a></li></ul></div>
            <div class="col-md-4"><h6 class="text-white"><fmt:message key="footer.contact" bundle="${msg}"/></h6><ul class="list-unstyled small"><li><i class="fas fa-envelope me-2"></i> hello@samajvivah.com</li><li><i class="fas fa-phone me-2"></i> +91 98765 43210</li><li><i class="fas fa-map-marker-alt me-2"></i> Mumbai, India</li></ul></div>
        </div>
        <hr class="border-light opacity-25">
        <div class="d-flex justify-content-between small flex-wrap">
            <span>&copy; 2026 Meet Soni. <fmt:message key="footer.rights" bundle="${msg}"/></span>
            <span><fmt:message key="footer.love" bundle="${msg}"/></span>
        </div>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Navbar scroll effect
    window.addEventListener('scroll', function() {
        const nav = document.getElementById('navbar');
        if (window.scrollY > 60) nav.classList.add('scrolled');
        else nav.classList.remove('scrolled');
    });

    // Counter animation
    const counters = document.querySelectorAll('.counter');
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const el = entry.target;
                const target = parseInt(el.getAttribute('data-target'));
                let current = 0;
                const increment = Math.ceil(target / 60);
                const timer = setInterval(() => {
                    current += increment;
                    if (current >= target) { current = target; clearInterval(timer); }
                    el.textContent = current;
                }, 20);
                observer.unobserve(el);
            }
        });
    }, {threshold:0.5});
    counters.forEach(c => observer.observe(c));
</script>
</body>
</html>