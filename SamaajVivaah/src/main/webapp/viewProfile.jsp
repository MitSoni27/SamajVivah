<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Details - Samaj Vivah</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container mt-5">
    <div class="card shadow p-4">
        <h2><i class="fas fa-user-circle text-warning"></i> Profile Details</h2>
        <hr>
        <div class="row">
            <div class="col-md-6">
                <p><strong>Full Name:</strong> ${profile.user.fullName}</p>
                <p><strong>Email:</strong> ${profile.user.email}</p>
                <p><strong>Age:</strong> ${profile.age}</p>
                <p><strong>Height:</strong> ${profile.height} cm</p>
                <p><strong>Education:</strong> ${profile.education}</p>
                <p><strong>Occupation:</strong> ${profile.occupation}</p>
                <p><strong>Salary:</strong> ₹ ${profile.salary}</p>
            </div>
            <div class="col-md-6">
                <p><strong>City:</strong> ${profile.city}</p>
                <p><strong>Native Place:</strong> ${profile.nativePlace}</p>
                <p><strong>Community:</strong> ${profile.community}</p>
                <p><strong>Family Details:</strong> ${profile.familyDetails}</p>
                <p><strong>Horoscope:</strong> ${profile.horoscope}</p>
                <p><strong>Partner Preferences:</strong> ${profile.partnerPreferences}</p>
                <p><strong>Approved:</strong> ${profile.approved ? '✅ Yes' : '❌ No'}</p>
            </div>
        </div>
        <a href="admin/dashboard" class="btn btn-secondary">Back to Dashboard</a>
    </div>
</div>
</body>
</html>