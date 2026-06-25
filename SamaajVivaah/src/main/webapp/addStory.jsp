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
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Share Your Success Story</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f8f9fa; font-family: 'Inter', sans-serif; }
        .story-form { max-width: 600px; margin: 50px auto; background: white; padding: 30px; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.05); border: 1px solid rgba(212,175,55,0.1); }
        .btn-gold { background: linear-gradient(135deg, #D4AF37, #f0d060); color: #1a1a1a; border: none; padding: 12px 30px; border-radius: 50px; font-weight: 600; width: 100%; }
        .btn-gold:hover { transform: translateY(-2px); box-shadow: 0 8px 25px rgba(212,175,55,0.3); }
    </style>
</head>
<body>
    <div class="container">
        <div class="story-form">
            <h2 class="text-center"><i class="fas fa-heart text-warning"></i> Share Your Success Story</h2>
            <p class="text-muted text-center">Tell us how Samaj Vivah helped you find your perfect match!</p>
            <hr>

            <form action="addStory" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label class="form-label">Title</label>
                    <input type="text" name="title" class="form-control" placeholder="e.g., Our Beautiful Journey" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Your Story</label>
                    <textarea name="description" class="form-control" rows="5" placeholder="Share your experience..." required></textarea>
                </div>
                <div class="mb-3">
                    <label class="form-label">Upload Photo (Optional)</label>
                    <input type="file" name="image" class="form-control" accept="image/*">
                </div>
                <button type="submit" class="btn btn-gold"><i class="fas fa-paper-plane"></i> Submit Story</button>
            </form>
            <div class="mt-3 text-center">
                <a href="dashboard">← Back to Dashboard</a>
            </div>
        </div>
    </div>
</body>
</html>