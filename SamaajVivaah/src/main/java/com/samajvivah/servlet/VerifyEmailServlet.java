package com.samajvivah.servlet;

import com.samajvivah.dao.UserDAO;
import com.samajvivah.entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/verify")
public class VerifyEmailServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String token = req.getParameter("token");
        UserDAO dao = new UserDAO();
        User user = dao.findByVerificationToken(token);
        if (user != null) {
            user.setVerified(true);
            user.setVerificationToken(null);
            dao.update(user);
            req.setAttribute("message", "Email verified! Please login.");
        } else {
            req.setAttribute("error", "Invalid or expired token.");
        }
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}