package com.samajvivah.servlet;

import com.samajvivah.dao.ProfileDAO;
import com.samajvivah.entity.Profile;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/viewProfile")
public class ViewProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long profileId = Long.parseLong(req.getParameter("profileId"));
        ProfileDAO dao = new ProfileDAO();
        Profile profile = dao.findById(profileId);
        req.setAttribute("profile", profile);
        req.getRequestDispatcher("/viewProfile.jsp").forward(req, resp);
    }
}