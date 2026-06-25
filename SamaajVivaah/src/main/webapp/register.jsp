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
    <title><fmt:message key="register.title" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); font-family:'Inter', sans-serif; padding:40px 0; }
        .register-card { max-width:700px; margin:0 auto; background:rgba(255,255,255,0.95); border-radius:20px; padding:40px; box-shadow:0 20px 60px rgba(0,0,0,0.1); border:1px solid rgba(212,175,55,0.15); }
        .register-card h2 { font-family:'Playfair Display', serif; color:#7A1F3D; }
        .btn-register { background:linear-gradient(135deg, #D4AF37, #f0d060); color:#1a1a1a; font-weight:600; border:none; padding:14px; border-radius:50px; transition:0.3s; width:100%; }
        .btn-register:hover { transform:translateY(-2px); box-shadow:0 8px 30px rgba(212,175,55,0.4); }
        .form-control, .form-select { border-radius:12px; border:1px solid #ddd; padding:10px 16px; }
        .form-control:focus, .form-select:focus { border-color:#D4AF37; box-shadow:0 0 0 0.2rem rgba(212,175,55,0.2); }
        .lang-switch a { color:#7A1F3D; text-decoration:none; font-weight:500; }
        .lang-switch a:hover { color:#D4AF37; }
    </style>
</head>
<body>
    <div class="register-card">
        <div class="text-center">
            <i class="fas fa-ring" style="font-size:2.5rem;color:#D4AF37;"></i>
            <h2 class="mt-2"><fmt:message key="register.heading" bundle="${msg}"/></h2>
            <p class="text-muted"><fmt:message key="register.sub" bundle="${msg}"/></p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="register" method="post" enctype="multipart/form-data">
            <!-- ===== BASIC INFORMATION ===== -->
            <div class="row g-3">
                <div class="col-12">
                    <label class="form-label"><fmt:message key="register.fullname" bundle="${msg}"/></label>
                    <input type="text" name="fullName" class="form-control" placeholder="<fmt:message key='register.fullname.placeholder' bundle='${msg}'/>" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.email" bundle="${msg}"/></label>
                    <input type="email" name="email" class="form-control" placeholder="<fmt:message key='register.email.placeholder' bundle='${msg}'/>" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.password" bundle="${msg}"/></label>
                    <input type="password" name="password" class="form-control" placeholder="<fmt:message key='register.password.placeholder' bundle='${msg}'/>" required>
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="register.photo" bundle="${msg}"/></label>
                    <input type="file" name="photo" class="form-control" accept="image/*">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.age" bundle="${msg}"/></label>
                    <input type="number" name="age" class="form-control" placeholder="<fmt:message key='register.age.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.height" bundle="${msg}"/></label>
                    <input type="number" name="height" class="form-control" placeholder="<fmt:message key='register.height.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.education" bundle="${msg}"/></label>
                    <input type="text" name="education" class="form-control" placeholder="<fmt:message key='register.education.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.occupation" bundle="${msg}"/></label>
                    <input type="text" name="occupation" class="form-control" placeholder="<fmt:message key='register.occupation.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.salary" bundle="${msg}"/></label>
                    <input type="number" name="salary" class="form-control" placeholder="<fmt:message key='register.salary.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.city" bundle="${msg}"/></label>
                    <input type="text" name="city" class="form-control" placeholder="<fmt:message key='register.city.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.native" bundle="${msg}"/></label>
                    <input type="text" name="nativePlace" class="form-control" placeholder="<fmt:message key='register.native.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-md-6">
                    <label class="form-label"><fmt:message key="register.community" bundle="${msg}"/></label>
                    <input type="text" name="community" class="form-control" placeholder="<fmt:message key='register.community.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="register.family" bundle="${msg}"/></label>
                    <textarea name="familyDetails" class="form-control" rows="3" placeholder="<fmt:message key='register.family.placeholder' bundle='${msg}'/>"></textarea>
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="register.horoscope" bundle="${msg}"/></label>
                    <input type="text" name="horoscope" class="form-control" placeholder="<fmt:message key='register.horoscope.placeholder' bundle='${msg}'/>">
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="register.partner" bundle="${msg}"/></label>
                    <textarea name="partnerPreferences" class="form-control" rows="3" placeholder="<fmt:message key='register.partner.placeholder' bundle='${msg}'/>"></textarea>
                </div>
                <div class="col-12">
                    <label class="form-label"><fmt:message key="register.lang" bundle="${msg}"/></label>
                    <select name="lang" class="form-select">
                        <option value="en">English</option>
                        <option value="hi">हिन्दी</option>
                        <option value="gu">ગુજરાતી</option>
                    </select>
                </div>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn btn-register"><i class="fas fa-user-plus"></i> <fmt:message key="register.button" bundle="${msg}"/></button>
            </div>
        </form>

        <div class="mt-4 text-center">
            <p><fmt:message key="register.haveaccount" bundle="${msg}"/> <a href="login.jsp"><fmt:message key="register.login" bundle="${msg}"/></a></p>
            <div class="lang-switch mt-2">
                <a href="?lang=en">English</a> | <a href="?lang=hi">हिन्दी</a> | <a href="?lang=gu">ગુજરાતી</a>
            </div>
        </div>
    </div>
</body>
</html>