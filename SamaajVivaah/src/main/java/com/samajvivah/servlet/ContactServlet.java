package com.samajvivah.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Get form data
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String message = req.getParameter("message");
        
        // Log to console (later you can save to DB)
        System.out.println("📧 New Contact Form Submission:");
        System.out.println("   Name: " + name);
        System.out.println("   Phone: " + phone);
        System.out.println("   Email: " + email);
        System.out.println("   Message: " + message);
        
        // Set response type
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        
        // Success page HTML
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
        out.println("<title>Thank You - Samaj Vivah</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<link rel='stylesheet' href='https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css'>");
        out.println("<style>");
        out.println("body { background: linear-gradient(135deg, #7A1F3D 0%, #4d1327 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; font-family: 'Inter', sans-serif; }");
        out.println(".success-card { max-width: 500px; width: 100%; padding: 40px; background: rgba(255,255,255,0.95); border-radius: 20px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); text-align: center; }");
        out.println(".success-card .icon { font-size: 4rem; color: #28a745; }");
        out.println(".success-card h2 { font-family: 'Playfair Display', serif; color: #7A1F3D; }");
        out.println(".btn-home { background: linear-gradient(135deg, #D4AF37, #f0d060); color: #1a1a1a; padding: 12px 30px; border-radius: 50px; text-decoration: none; font-weight: 600; display: inline-block; margin-top: 15px; }");
        out.println(".btn-home:hover { transform: translateY(-2px); box-shadow: 0 8px 30px rgba(212,175,55,0.4); }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='success-card'>");
        out.println("    <div class='icon'><i class='fas fa-check-circle'></i></div>");
        out.println("    <h2>Thank You, " + name + "!</h2>");
        out.println("    <p class='text-muted'>We've received your message. Our team will get back to you within <strong>24 hours</strong>.</p>");
        out.println("    <hr>");
        out.println("    <div class='text-start small text-muted'>");
        out.println("        <p><strong>Email:</strong> " + email + "</p>");
        out.println("        <p><strong>Phone:</strong> " + phone + "</p>");
        out.println("        <p><strong>Message:</strong> " + message + "</p>");
        out.println("    </div>");
        out.println("    <a href='index.jsp' class='btn-home'><i class='fas fa-home'></i> Back to Home</a>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
    }
}