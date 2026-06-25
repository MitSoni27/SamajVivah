package com.samajvivah.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.samajvivah.dao.ProfileDAO;
import com.samajvivah.dao.SuccessStoryDAO;
import com.samajvivah.dao.UserDAO;
import com.samajvivah.entity.Profile;
import com.samajvivah.entity.SuccessStory;
import com.samajvivah.entity.User;

@WebServlet({"/admin/dashboard", "/admin/approve", "/admin/reject", "/admin/story-approve", "/admin/story-reject"})
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String path = req.getServletPath(); // e.g., "/admin/dashboard"
        
        if ("/admin/dashboard".equals(path)) {
            ProfileDAO pDao = new ProfileDAO();
            SuccessStoryDAO sDao = new SuccessStoryDAO();

            List<Profile> pendingProfiles = pDao.getPendingProfiles();
            List<SuccessStory> pendingStories = sDao.getPendingStories();

            req.setAttribute("pendingProfiles", pendingProfiles);
            req.setAttribute("pendingStories", pendingStories);
            req.setAttribute("totalUsers", pDao.getTotalUsers());
            req.setAttribute("totalApproved", pDao.getApprovedCount());

            req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, resp);
            
        } else if ("/admin/approve".equals(path)) {
            Long profileId = Long.parseLong(req.getParameter("profileId"));
            ProfileDAO pDao = new ProfileDAO();
            Profile profile = pDao.findById(profileId);
            if (profile != null) {
                profile.setApproved(true);
                pDao.update(profile);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            
        } else if ("/admin/reject".equals(path)) {
            Long profileId = Long.parseLong(req.getParameter("profileId"));
            ProfileDAO pDao = new ProfileDAO();
            Profile profile = pDao.findById(profileId);
            if (profile != null) {
                profile.setApproved(false);
                pDao.update(profile);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            
        } else if ("/admin/story-approve".equals(path)) {
            Long storyId = Long.parseLong(req.getParameter("storyId"));
            SuccessStoryDAO sDao = new SuccessStoryDAO();
            SuccessStory story = sDao.findById(storyId);
            if (story != null) {
                story.setApproved(true);
                sDao.update(story);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            
        } else if ("/admin/story-reject".equals(path)) {
            Long storyId = Long.parseLong(req.getParameter("storyId"));
            SuccessStoryDAO sDao = new SuccessStoryDAO();
            SuccessStory story = sDao.findById(storyId);
            if (story != null) {
                story.setApproved(false);
                sDao.update(story);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        }
        else if ("/admin/users".equals(path)) {
            UserDAO userDao = new UserDAO();
            List<User> allUsers = userDao.getAllUsers(); // create this method
            req.setAttribute("users", allUsers);
            req.getRequestDispatcher("/admin/users.jsp").forward(req, resp);
        }
    }
}