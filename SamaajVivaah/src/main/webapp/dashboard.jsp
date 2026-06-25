<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String lang = (String) session.getAttribute("lang");
    if (lang == null) lang = "en";
%>
<fmt:setLocale value="<%= lang %>"/>
<fmt:setBundle basename="messages" var="msg"/>

<!DOCTYPE html>
<html lang="<%= lang %>">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="dashboard.title" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #7A1F3D;
            --gold: #D4AF37;
            --gold-gradient: linear-gradient(135deg, #D4AF37, #f0d060);
            --ivory: #FFFDF8;
        }
        body {
            background: var(--ivory);
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
        }
        .dashboard-wrapper {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .card-custom {
            background: #fff;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.05);
            border: 1px solid rgba(212,175,55,0.08);
            transition: all 0.4s ease;
            height: 100%;
        }
        .card-custom:hover {
            transform: translateY(-6px);
            box-shadow: 0 16px 48px rgba(0,0,0,0.08);
            border-color: rgba(212,175,55,0.2);
        }
        .profile-pic {
            width: 130px;
            height: 130px;
            border-radius: 50%;
            margin: 0 auto;
            background: var(--gold-gradient);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3.5rem;
            color: #fff;
            overflow: hidden;
            border: 4px solid var(--gold);
            box-shadow: 0 8px 25px rgba(212,175,55,0.3);
        }
        .profile-pic img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .btn-gold {
            background: var(--gold-gradient);
            color: #1a1a1a;
            border: none;
            padding: 10px 28px;
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(212,175,55,0.3);
        }
        .btn-gold:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 30px rgba(212,175,55,0.5);
        }
        .badge-status {
            font-size: 0.85rem;
            padding: 6px 16px;
            border-radius: 50px;
            font-weight: 500;
        }
        .quick-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 16px 20px;
            background: #f8f9fa;
            border-radius: 16px;
            transition: all 0.3s;
            text-decoration: none;
            color: var(--dark);
            border: 1px solid transparent;
        }
        .quick-link:hover {
            background: #fff;
            border-color: var(--gold);
            box-shadow: 0 4px 20px rgba(212,175,55,0.1);
            transform: translateY(-2px);
        }
        .quick-link i {
            font-size: 1.6rem;
            color: var(--gold);
            width: 40px;
            text-align: center;
        }
        .navbar-custom {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.04);
        }
        .nav-link-custom {
            color: #2D2D2D !important;
            font-weight: 500;
            transition: color 0.3s;
        }
        .nav-link-custom:hover {
            color: var(--gold) !important;
        }
        @media (max-width: 768px) {
            .dashboard-wrapper { margin: 20px auto; }
            .profile-pic { width: 100px; height: 100px; font-size: 2.5rem; }
        }
    </style>
</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg navbar-custom sticky-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-ring text-warning"></i> Samaj <span class="text-warning">Vivah</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center gap-2">
                <li class="nav-item"><a class="nav-link nav-link-custom" href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
                <li class="nav-item"><a class="nav-link nav-link-custom" href="profile"><i class="fas fa-user-edit"></i> Edit Profile</a></li>
                <li class="nav-item"><a class="nav-link nav-link-custom" href="${pageContext.request.contextPath}/addStory"><i class="fas fa-plus-circle"></i> Share Story</a></li>
                <!-- Admin link strictly for ADMIN role -->
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <li class="nav-item"><a class="nav-link nav-link-custom" href="admin/dashboard"><i class="fas fa-shield-alt"></i> Admin Panel</a></li>
                </c:if>
                <li class="nav-item"><a class="nav-link nav-link-custom" href="logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- ===== DASHBOARD CONTENT ===== -->
<div class="dashboard-wrapper">
    <!-- Welcome Row -->
    <div class="d-flex flex-wrap align-items-center justify-content-between mb-4">
        <div>
            <h1 class="display-6 fw-bold" style="font-family: 'Playfair Display', serif;">
                Welcome back, ${sessionScope.user.fullName}! 👋
            </h1>
            <p class="text-muted">Your matrimonial journey starts here.</p>
        </div>
        <div>
            <a href="profile" class="btn btn-gold"><i class="fas fa-edit"></i> Edit Profile</a>
        </div>
    </div>

    <!-- Profile Card + Stats -->
    <div class="row g-4">
        <!-- Profile Summary -->
        <div class="col-md-4">
            <div class="card-custom text-center">
                <div class="profile-pic">
                    <c:choose>
                        <c:when test="${sessionScope.profile != null && not empty sessionScope.profile.photo}">
                            <img src="${pageContext.request.contextPath}/${sessionScope.profile.photo}" alt="Profile Photo">
                        </c:when>
                        <c:otherwise>
                            <i class="fas fa-user-circle"></i>
                        </c:otherwise>
                    </c:choose>
                </div>
                <h5 class="mt-3">${sessionScope.user.fullName}</h5>
                <p class="text-muted">${sessionScope.user.email}</p>
                
                <c:choose>
                    <c:when test="${sessionScope.profile != null}">
                        <div class="text-start mt-3">
                            <p><strong>Age:</strong> ${sessionScope.profile.age}</p>
                            <p><strong>Education:</strong> ${sessionScope.profile.education}</p>
                            <p><strong>Occupation:</strong> ${sessionScope.profile.occupation}</p>
                            <p><strong>City:</strong> ${sessionScope.profile.city}</p>
                            <p><strong>Community:</strong> ${sessionScope.profile.community}</p>
                        </div>
                        <div class="mt-3">
                            <c:if test="${sessionScope.profile.approved}">
                                <span class="badge-status bg-success text-white">
                                    <i class="fas fa-check-circle"></i> Approved
                                </span>
                            </c:if>
                            <c:if test="${not sessionScope.profile.approved}">
                                <span class="badge-status bg-warning text-dark">
                                    <i class="fas fa-clock"></i> Pending Approval
                                </span>
                            </c:if>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info mt-3">
                            <i class="fas fa-info-circle"></i> You haven't completed your profile yet.
                            <br><a href="profile" class="btn btn-sm btn-gold mt-2">Complete Now</a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Notifications / Stats -->
        <div class="col-md-8">
            <div class="card-custom">
                <h5><i class="fas fa-bell text-warning"></i> Notifications</h5>
                <c:choose>
                    <c:when test="${not empty sessionScope.msg}">
                        <div class="alert alert-success">${sessionScope.msg}</div>
                        <% session.removeAttribute("msg"); %>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted">You have no new notifications.</p>
                    </c:otherwise>
                </c:choose>
                <hr>
                <div class="row text-center">
                    <div class="col-6">
                        <h4 class="fw-bold text-primary">0</h4>
                        <p class="text-muted">Interests Received</p>
                    </div>
                    <div class="col-6">
                        <h4 class="fw-bold text-primary">0</h4>
                        <p class="text-muted">Interests Sent</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Links (2 columns for better spacing) -->
    <div class="row g-4 mt-3">
        <div class="col-md-6">
            <a href="profile" class="quick-link">
                <i class="fas fa-user-edit"></i>
                <div>
                    <h6 class="mb-0">Edit Profile</h6>
                    <small class="text-muted">Update your personal details</small>
                </div>
                <i class="fas fa-chevron-right ms-auto text-muted"></i>
            </a>
        </div>
        <div class="col-md-6">
            <a href="${pageContext.request.contextPath}/addStory" class="quick-link">
                <i class="fas fa-plus-circle"></i>
                <div>
                    <h6 class="mb-0">Share Your Story</h6>
                    <small class="text-muted">Tell your success story</small>
                </div>
                <i class="fas fa-chevron-right ms-auto text-muted"></i>
            </a>
        </div>
        <!-- Remove Find Matches and Success Stories links as requested -->
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>