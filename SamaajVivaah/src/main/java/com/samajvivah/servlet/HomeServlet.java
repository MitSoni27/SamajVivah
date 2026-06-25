package com.samajvivah.servlet;

import com.samajvivah.dao.ProfileDAO;
import com.samajvivah.dao.SuccessStoryDAO;
import com.samajvivah.entity.Profile;
import com.samajvivah.entity.SuccessStory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet({"/", "/home"})
public class HomeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ProfileDAO dao = new ProfileDAO();
        List<Profile> approvedProfiles = dao.getApprovedProfiles();
        req.setAttribute("profiles", approvedProfiles);
        
        // Success stories
        SuccessStoryDAO sDao = new SuccessStoryDAO();
        List<SuccessStory> stories = sDao.getApprovedStories();
        req.setAttribute("stories", stories);
        
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }
}