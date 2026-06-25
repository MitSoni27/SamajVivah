package com.samajvivah.servlet;

import com.samajvivah.dao.ProfileDAO;
import java.net.InetAddress;
import com.samajvivah.dao.UserDAO;
import com.samajvivah.entity.Profile;
import com.samajvivah.entity.User;
import com.samajvivah.util.EmailUtil;
import com.samajvivah.util.PasswordUtil;
import com.samajvivah.util.TokenUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import java.io.File;
import java.io.IOException;

@WebServlet("/register")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5, maxRequestSize = 1024 * 1024 * 10)
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 🔥 User fields
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String fullName = req.getParameter("fullName");
        String lang = req.getParameter("lang");

        // 🔥 Profile fields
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

        // Validation
        if (email == null || email.trim().isEmpty()) {
            req.setAttribute("error", "Email is required.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        UserDAO dao = new UserDAO();
        if (dao.findByEmail(email) != null) {
            req.setAttribute("error", "Email already registered.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // 🔥 Save User
        String hashed = PasswordUtil.hashPassword(password);
        String token = TokenUtil.generateToken();

        User user = new User();
        user.setEmail(email);
        user.setPasswordHash(hashed);
        user.setFullName(fullName);
        user.setVerificationToken(token);
        if (lang != null && !lang.isEmpty()) {
            user.setPreferredLang(lang);
        }
        dao.save(user);
        
        // Handle Profile Photo Upload
        String photoPath = null;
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
                photoPath = "uploads/" + fileName;
            }
        } catch (Exception e) {
            System.err.println("Photo upload failed: " + e.getMessage());
        }

        // 🔥 Save Profile (if any fields provided)
        if (ageStr != null || heightStr != null || education != null || occupation != null || city != null) {
            Profile profile = new Profile();
            profile.setUser(user);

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
            profile.setApproved(false); // pending approval

            ProfileDAO pDao = new ProfileDAO();
            pDao.save(profile);
        }

        // 🔥 Send email
     // 🔥 Dynamic IP detection – apne aap IP find karega
        String baseUrl="http://10.197.41.228:8080/SamaajVivaah";


        // Or use IP: "http://192.168.1.100:8080/SamaajVivaah"
        EmailUtil.sendVerificationEmail(email, token, baseUrl);

        req.setAttribute("message", "Registration successful! Please check your email for verification.");
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}