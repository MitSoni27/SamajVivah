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
    <title><fmt:message key="profile.title" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background:#f8f9fa; font-family:'Inter', sans-serif; padding:40px 0; }
        .profile-card { max-width:750px; margin:0 auto; background:#fff; border-radius:20px; padding:40px; box-shadow:0 15px 50px rgba(0,0,0,0.05); border:1px solid rgba(212,175,55,0.1); }
        .profile-card h2 { font-family:'Playfair Display', serif; color:#7A1F3D; }
        .btn-save { background:linear-gradient(135deg, #D4AF37, #f0d060); color:#1a1a1a; font-weight:600; border:none; padding:12px 30px; border-radius:50px; transition:0.3s; }
        .btn-save:hover { transform:translateY(-2px); box-shadow:0 8px 30px rgba(212,175,55,0.3); }
        .form-control, .form-select { border-radius:12px; border:1px solid #ddd; }
        .form-control:focus, .form-select:focus { border-color:#D4AF37; box-shadow:0 0 0 0.2rem rgba(212,175,55,0.2); }
    </style>
</head>
<body>
    <div class="profile-card">
        <div class="text-center">
            <i class="fas fa-user-edit" style="font-size:2.5rem;color:#D4AF37;"></i>
            <h2 class="mt-2"><fmt:message key="profile.heading" bundle="${msg}"/></h2>
            <p class="text-muted"><fmt:message key="profile.sub" bundle="${msg}"/></p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="profile" method="post" enctype="multipart/form-data">
            <div class="row g-3">
               <div class="col-12">
    <label class="form-label"><fmt:message key="profile.photo" bundle="${msg}"/></label>
    <input type="file" name="photo" class="form-control" accept="image/*">
    <c:if test="${sessionScope.profile != null && not empty sessionScope.profile.photo}">
        <div class="mt-2">
            <img src="${pageContext.request.contextPath}/${sessionScope.profile.photo}" width="100" height="100" class="rounded-circle" alt="Current Photo">
            <p class="text-muted small">Current Photo</p>
        </div>
    </c:if>
</div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.age" bundle="${msg}"/></label>
                    <input type="number" name="age" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.age : ''}" placeholder="<fmt:message key='profile.age.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.height" bundle="${msg}"/></label>
                    <input type="number" name="height" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.height : ''}" placeholder="<fmt:message key='profile.height.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.education" bundle="${msg}"/></label>
                    <input type="text" name="education" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.education : ''}" placeholder="<fmt:message key='profile.education.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.occupation" bundle="${msg}"/></label>
                    <input type="text" name="occupation" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.occupation : ''}" placeholder="<fmt:message key='profile.occupation.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.salary" bundle="${msg}"/></label>
                    <input type="number" name="salary" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.salary : ''}" placeholder="<fmt:message key='profile.salary.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.city" bundle="${msg}"/></label>
                    <input type="text" name="city" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.city : ''}" placeholder="<fmt:message key='profile.city.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.native" bundle="${msg}"/></label>
                    <input type="text" name="nativePlace" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.nativePlace : ''}" placeholder="<fmt:message key='profile.native.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="profile.community" bundle="${msg}"/></label>
                    <input type="text" name="community" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.community : ''}" placeholder="<fmt:message key='profile.community.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="profile.family" bundle="${msg}"/></label>
                    <textarea name="familyDetails" class="form-control" rows="3" placeholder="<fmt:message key='profile.family.placeholder' bundle='${msg}'/>">${sessionScope.profile != null ? sessionScope.profile.familyDetails : ''}</textarea>
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="profile.horoscope" bundle="${msg}"/></label>
                    <input type="text" name="horoscope" class="form-control" value="${sessionScope.profile != null ? sessionScope.profile.horoscope : ''}" placeholder="<fmt:message key='profile.horoscope.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="profile.partner" bundle="${msg}"/></label>
                    <textarea name="partnerPreferences" class="form-control" rows="3" placeholder="<fmt:message key='profile.partner.placeholder' bundle='${msg}'/>">${sessionScope.profile != null ? sessionScope.profile.partnerPreferences : ''}</textarea>
                </div>
            </div>

            <div class="mt-4 d-flex gap-3">
                <button type="submit" class="btn btn-save"><i class="fas fa-save"></i> <fmt:message key="profile.save" bundle="${msg}"/></button>
                <a href="dashboard" class="btn btn-outline-secondary"><i class="fas fa-arrow-left"></i> <fmt:message key="profile.cancel" bundle="${msg}"/></a>
            </div>
        </form>
    </div>
</body>
</html>