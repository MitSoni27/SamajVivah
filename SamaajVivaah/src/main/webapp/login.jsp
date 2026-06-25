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
    <title><fmt:message key="login.title" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: linear-gradient(135deg, #7A1F3D 0%, #4d1327 100%); min-height:100vh; display:flex; align-items:center; justify-content:center; font-family:'Inter', sans-serif; }
        .login-card { max-width:420px; width:100%; padding:40px 30px; background:rgba(255,255,255,0.95); border-radius:20px; box-shadow:0 20px 60px rgba(0,0,0,0.3); backdrop-filter:blur(10px); border:1px solid rgba(212,175,55,0.2); }
        .login-card h2 { font-family:'Playfair Display', serif; color:#7A1F3D; }
        .login-card .brand { font-size:2.5rem; color:#D4AF37; }
        .btn-login { background:linear-gradient(135deg, #D4AF37, #f0d060); color:#1a1a1a; font-weight:600; border:none; padding:12px; border-radius:50px; transition:0.3s; }
        .btn-login:hover { transform:translateY(-2px); box-shadow:0 8px 30px rgba(212,175,55,0.4); }
        .form-control { border-radius:12px; border:1px solid #ddd; padding:12px 16px; }
        .form-control:focus { border-color:#D4AF37; box-shadow:0 0 0 0.25rem rgba(212,175,55,0.25); }
        .lang-switch a { color:#7A1F3D; text-decoration:none; font-weight:500; }
        .lang-switch a:hover { color:#D4AF37; }
    </style>
</head>
<body>
    <div class="login-card">
        <div class="text-center">
            <i class="fas fa-ring brand"></i>
            <h2 class="mt-2"><fmt:message key="login.welcome" bundle="${msg}"/></h2>
            <p class="text-muted"><fmt:message key="login.sub" bundle="${msg}"/></p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> ${error}</div>
        </c:if>
        <c:if test="${not empty message}">
            <div class="alert alert-success"><i class="fas fa-check-circle"></i> ${message}</div>
        </c:if>

        <form action="login" method="post">
            <div class="mb-3">
                <label class="form-label"><fmt:message key="login.email" bundle="${msg}"/></label>
                <input type="email" name="email" class="form-control" placeholder="<fmt:message key='login.email.placeholder' bundle='${msg}'/>" required>
            </div>
            <div class="mb-3">
                <label class="form-label"><fmt:message key="login.password" bundle="${msg}"/></label>
                <input type="password" name="password" class="form-control" placeholder="<fmt:message key='login.password.placeholder' bundle='${msg}'/>" required>
            </div>
            <button type="submit" class="btn btn-login w-100"><i class="fas fa-sign-in-alt"></i> <fmt:message key="login.button" bundle="${msg}"/></button>
        </form>

        <div class="mt-4 text-center">
            <p><fmt:message key="login.noaccount" bundle="${msg}"/> <a href="register.jsp"><fmt:message key="login.register" bundle="${msg}"/></a></p>
            <div class="lang-switch mt-3">
                <a href="?lang=en">English</a> | <a href="?lang=hi">हिन्दी</a> | <a href="?lang=gu">ગુજરાતી</a>
            </div>
        </div>
    </div>
</body>
</html>