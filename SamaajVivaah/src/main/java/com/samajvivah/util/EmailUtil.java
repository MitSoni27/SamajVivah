package com.samajvivah.util;

import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import java.util.Properties;

public class EmailUtil {
    
    // 🔥 YAHAN APNA EMAIL AUR APP PASSWORD DAALO (spaces nahi)
	private static final String FROM = "meetsoni545@gmail.com";
	 private static final String PASSWORD = "bbtzddfsdnsahxys"; // Generate from Gmail


    public static void sendVerificationEmail(String to, String token, String baseUrl) {
        String subject = "Samaj Vivah - Verify Your Email";
        String link = baseUrl + "/verify?token=" + token;
        
        String html = "<html><body style='font-family: Arial, sans-serif;'>"
                + "<div style='max-width:600px;margin:0 auto;padding:20px;border:1px solid #e0e0e0;border-radius:10px;'>"
                + "<h2 style='color:#7A1F3D;text-align:center;'>💍 Samaj Vivah</h2>"
                + "<hr style='border:1px solid #D4AF37;'>"
                + "<p>Namaste 👋,</p>"
                + "<p>Thank you for registering with <strong>Samaj Vivah</strong>!</p>"
                + "<p>Please click the button below to verify your email address:</p>"
                + "<div style='text-align:center;margin:30px 0;'>"
                + "<a href='" + link + "' style='background:#D4AF37;color:#fff;padding:12px 30px;text-decoration:none;border-radius:5px;font-weight:bold;'>Verify Email</a>"
                + "</div>"
                + "<p style='color:#888;font-size:12px;'>This link will expire in 24 hours. If you didn't register, please ignore this email.</p>"
                + "<hr style='border:1px solid #eee;'>"
                + "<p style='text-align:center;color:#999;font-size:12px;'>© 2026 Samaj Vivah. Made with ❤️ for the Community.</p>"
                + "</div></body></html>";
        
        sendEmail(to, subject, html);
    }

    private static void sendEmail(String to, String subject, String htmlContent) {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com"); // 🔥 Yeh line add karo!

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM, PASSWORD);
            }
        });

        try {
            MimeMessage msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(FROM));
            msg.setRecipient(Message.RecipientType.TO, new InternetAddress(to));
            msg.setSubject(subject);
            msg.setContent(htmlContent, "text/html; charset=UTF-8");
            Transport.send(msg);
            System.out.println("✅ Email sent successfully to: " + to);
        } catch (MessagingException e) {
            System.err.println("❌ Failed to send email: " + e.getMessage());
            e.printStackTrace();
        }
    }
}