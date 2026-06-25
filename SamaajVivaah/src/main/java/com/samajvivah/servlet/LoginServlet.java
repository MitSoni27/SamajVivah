package com.samajvivah.servlet;

import com.samajvivah.dao.UserDAO;
import com.samajvivah.entity.User;
import com.samajvivah.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // Log for debugging
        System.out.println("Login attempt: email=" + email);

        if (email == null || email.trim().isEmpty()) {
            req.setAttribute("error", "Email is required.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        UserDAO dao = new UserDAO();
        User user = dao.findByEmail(email);

        // Check if user exists
        if (user == null) {
            System.out.println("User not found: " + email);
            req.setAttribute("error", "Invalid email or password.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // Check password
        boolean passwordMatch = PasswordUtil.checkPassword(password, user.getPasswordHash());
        if (!passwordMatch) {
            System.out.println("Password mismatch for: " + email);
            req.setAttribute("error", "Invalid email or password.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // Check verified
        if (!user.isVerified()) {
            System.out.println("User not verified: " + email);
            req.setAttribute("error", "Please verify your email first. Check your inbox.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // All good – set session
        HttpSession session = req.getSession();
        session.setAttribute("user", user);
        user.setLastLogin(LocalDateTime.now());
        dao.update(user);

        System.out.println("Login successful: " + email + ", role=" + user.getRole());

        // Redirect to index page (user/admin dashboard)
        if ("ADMIN".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        } else {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }
}