<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thank You - Samaj Vivah</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background:linear-gradient(135deg, #7A1F3D 0%, #4d1327 100%); min-height:100vh; display:flex; align-items:center; justify-content:center; font-family:'Inter', sans-serif; }
        .thankyou-card { max-width:500px; background:rgba(255,255,255,0.95); border-radius:20px; padding:40px; text-align:center; box-shadow:0 20px 60px rgba(0,0,0,0.3); }
        .thankyou-card .icon { font-size:4rem; color:#28a745; }
        .btn-home { background:linear-gradient(135deg, #D4AF37, #f0d060); color:#1a1a1a; border:none; padding:12px 30px; border-radius:50px; font-weight:600; text-decoration:none; display:inline-block; transition:0.3s; }
        .btn-home:hover { transform:translateY(-3px); box-shadow:0 8px 30px rgba(212,175,55,0.4); color:#1a1a1a; }
    </style>
</head>
<body>
    <div class="thankyou-card">
        <div class="icon"><i class="fas fa-check-circle"></i></div>
        <h2 class="mt-3" style="color:#7A1F3D;">Thank You!</h2>
        <p class="text-muted">${success != null ? success : "We have received your message. Our team will get back to you within 24 hours."}</p>
        <p class="text-muted small">💍 Samaj Vivah Team</p>
        <a href="${pageContext.request.contextPath}/" class="btn-home mt-3"><i class="fas fa-home"></i> Back to Home</a>
    </div>
</body>
</html>