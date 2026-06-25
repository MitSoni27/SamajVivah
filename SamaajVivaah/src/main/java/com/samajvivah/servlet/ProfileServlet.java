package com.samajvivah.servlet;

import com.samajvivah.dao.ProfileDAO;
import com.samajvivah.entity.Profile;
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
import java.time.LocalDateTime;

@WebServlet("/profile")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5, maxRequestSize = 1024 * 1024 * 10)
public class ProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        req.getRequestDispatcher("/profile.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // 🔥 Get form fields
        String ageStr = req.getParameter("age");
        String heightStr = req.getParameter("height");
        String education = req.getParameter("education");
        String occupation = req.getParameter("occupation");
        String salaryStr = req.getParameter("salary");
        String city = req.getParameter("city");
        String nativePlace = req.getParameter("nativePlace");
        String community = req.getParameter("community");
        String familyDetails = req.getParameter("familyDetails");
        String horoscope = req.getParameter("horoscope");
        String partnerPreferences = req.getParameter("partnerPreferences");

        ProfileDAO dao = new ProfileDAO();
        Profile profile = dao.findByUserId(user.getId());
        if (profile == null) {
            profile = new Profile();
            profile.setUser(user);
        }

     // Update fields
        if (ageStr != null && !ageStr.isEmpty()) profile.setAge(Integer.parseInt(ageStr));
        if (heightStr != null && !heightStr.isEmpty()) profile.setHeight(Integer.parseInt(heightStr));
        profile.setEducation(education);
        profile.setOccupation(occupation);
        if (salaryStr != null && !salaryStr.isEmpty()) profile.setSalary(Long.parseLong(salaryStr));
        profile.setCity(city);
        profile.setNativePlace(nativePlace);
        profile.setCommunity(community);
        profile.setFamilyDetails(familyDetails);
        profile.setHoroscope(horoscope);
        profile.setPartnerPreferences(partnerPreferences);

        // Handle Photo Upload
        try {
            Part photoPart = req.getPart("photo");
            if (photoPart != null && photoPart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();

                String ext = "";
                String name = photoPart.getSubmittedFileName();
                int dotIndex = name.lastIndexOf(".");
                if (dotIndex > 0) ext = name.substring(dotIndex);

                String fileName = "profile_" + user.getId() + "_" + System.currentTimeMillis() + ext;
                String filePath = uploadPath + File.separator + fileName;
                photoPart.write(filePath);
                profile.setPhoto("uploads/" + fileName);
            }
        } catch (Exception e) {
            System.err.println("Photo upload failed: " + e.getMessage());
        }

        profile.setUpdatedAt(LocalDateTime.now());

        if (profile.getId() == null) {
            dao.save(profile);
        } else {
            dao.update(profile);
        }

        session.setAttribute("profile", profile);
        resp.sendRedirect("dashboard");
    }
}