<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Samaj Vivah</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f8f9fa; font-family: 'Inter', sans-serif; }
        .admin-header { background: #7A1F3D; color: white; padding: 20px 0; }
        .pending-card { background: white; border-radius: 12px; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); border-left: 4px solid #D4AF37; }
        .btn-approve { background: #28a745; color: white; border: none; padding: 5px 15px; border-radius: 5px; }
        .btn-reject { background: #dc3545; color: white; border: none; padding: 5px 15px; border-radius: 5px; }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg admin-header">
        <div class="container">
            <a class="navbar-brand text-white" href="#">
                <i class="fas fa-ring"></i> Samaj Vivah <small class="text-warning">Admin</small>
            </a>
            <div class="ms-auto">
                <span class="text-white me-3">Welcome, ${sessionScope.user.fullName}</span>
                <a href="../logout" class="btn btn-outline-light btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <h2><i class="fas fa-users-cog"></i> Admin Dashboard</h2>
        <p class="text-muted">Manage profiles, users, and content</p>

        <!-- Stats -->
        <div class="row g-3 mb-4">
            <div class="col-md-3">
                <div class="card text-center p-3">
                    <h3>${pendingProfiles.size()}</h3>
                    <p class="text-muted">Pending Approval</p>
                </div>
            </div>
            <a href="${pageContext.request.contextPath}/admin/users" class="text-decoration-none text-dark">
    <div class="card text-center p-3">
        <h3>${totalUsers}</h3>
        <p class="text-muted">Total Users</p>
    </div>
</a>
            <div class="col-md-3">
                <div class="card text-center p-3">
                    <h3>${totalInterests}</h3>
                    <p class="text-muted">Interests Sent</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center p-3">
                    <h3>${totalSuccessStories}</h3>
                    <p class="text-muted">Success Stories</p>
                </div>
            </div>
        </div>

        <!-- Pending Profiles -->
        <h4><i class="fas fa-clock text-warning"></i> Pending Profiles</h4>
        <c:choose>
            <c:when test="${not empty pendingProfiles}">
                <c:forEach items="${pendingProfiles}" var="p">
                    <div class="pending-card">
                        <div class="row align-items-center">
                            <div class="col-md-2">
                                <c:choose>
                                    <c:when test="${not empty p.photo}">
                                        <img src="${pageContext.request.contextPath}/${p.photo}" width="60" height="60" class="rounded-circle">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-user-circle fa-3x text-muted"></i>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="col-md-3">
                                <h6 class="mb-0">${p.user.fullName}</h6>
                                <small class="text-muted">${p.user.email}</small>
                            </div>
                            <div class="col-md-3">
                                <small class="text-muted">${p.city} • ${p.occupation}</small><br>
                                <small class="text-muted">Age: ${p.age} • ${p.community}</small>
                            </div>
                            <div class="col-md-4 text-end">
                                <a href="${pageContext.request.contextPath}/admin/approve?profileId=${p.id}" class="btn btn-approve btn-sm">
                                    <i class="fas fa-check"></i> Approve
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/reject?profileId=${p.id}" class="btn btn-reject btn-sm">
                                    <i class="fas fa-times"></i> Reject
                                </a>
                                <a href="${pageContext.request.contextPath}/viewProfile?profileId=${p.id}" class="btn btn-info btn-sm">
    <i class="fas fa-eye"></i> View
</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i> No pending profiles! All profiles are approved.
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    <hr class="my-4">
<h4><i class="fas fa-star text-info"></i> Pending Success Stories</h4>
<c:choose>
    <c:when test="${not empty pendingStories}">
        <c:forEach items="${pendingStories}" var="s">
            <div class="pending-card" style="border-left-color: #17a2b8;">
                <div class="row align-items-center">
                    <div class="col-md-2">
                        <c:choose>
                            <c:when test="${not empty s.image}">
                                <img src="${pageContext.request.contextPath}/${s.image}" width="60" height="60" class="rounded-circle">
                            </c:when>
                            <c:otherwise>
                                <i class="fas fa-heart fa-2x text-muted"></i>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="col-md-4">
                        <h6 class="mb-0">${s.user.fullName}</h6>
                        <small class="text-muted">${s.title}</small>
                    </div>
                    <div class="col-md-3">
                        <small>${s.description}</small>
                    </div>
                    <div class="col-md-3 text-end">
                        <a href="${pageContext.request.contextPath}/admin/story-approve?storyId=${s.id}" class="btn btn-success btn-sm"><i class="fas fa-check"></i> Approve</a>
                        <a href="${pageContext.request.contextPath}/admin/story-reject?storyId=${s.id}" class="btn btn-danger btn-sm"><i class="fas fa-times"></i> Reject</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </c:when>
    <c:otherwise>
        <div class="alert alert-info">No pending stories.</div>
    </c:otherwise>
</c:choose>
</body>
</html>