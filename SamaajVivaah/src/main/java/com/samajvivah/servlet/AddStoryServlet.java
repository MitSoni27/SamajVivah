package com.samajvivah.servlet;

import com.samajvivah.dao.SuccessStoryDAO;
import com.samajvivah.entity.SuccessStory;
import com.samajvivah.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@WebServlet("/addStory")
@MultipartConfig(
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class AddStoryServlet extends HttpServlet {

    // 🔥 GET request handle – form dikhane ke liye
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        req.getRequestDispatcher("/addStory.jsp").forward(req, resp);
    }

    // POST request – form submit karne par
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String title = req.getParameter("title");
        String description = req.getParameter("description");

        // File upload handling
        String imagePath = null;
        Part imagePart = req.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0) {
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String ext = "";
            String fileName = imagePart.getSubmittedFileName();
            int dotIndex = fileName.lastIndexOf(".");
            if (dotIndex > 0) ext = fileName.substring(dotIndex);

            String newFileName = "story_" + System.currentTimeMillis() + ext;
            String filePath = uploadPath + File.separator + newFileName;
            imagePart.write(filePath);
            imagePath = "uploads/" + newFileName;
        }

        // Save to DB
        SuccessStory story = new SuccessStory();
        story.setUser(user);
        story.setTitle(title);
        story.setDescription(description);
        story.setImage(imagePath);
        story.setApproved(false);

        SuccessStoryDAO dao = new SuccessStoryDAO();
        dao.save(story);

        session.setAttribute("msg", "Your story has been submitted for admin approval!");
        resp.sendRedirect("dashboard");
    }
}