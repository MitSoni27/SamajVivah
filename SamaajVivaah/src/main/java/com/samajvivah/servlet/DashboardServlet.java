package com.samajvivah.servlet;

import com.samajvivah.dao.ProfileDAO;
import com.samajvivah.entity.Profile;
import com.samajvivah.entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // User ka profile fetch karo
        ProfileDAO pDao = new ProfileDAO();
        Profile profile = pDao.findByUserId(user.getId());

        req.setAttribute("user", user);
        req.setAttribute("profile", profile);
        
        // Dashboard.jsp forward karo
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}