package com.samajvivah.test;

import com.samajvivah.util.EmailUtil;

public class EmailTest {
    public static void main(String[] args) {
        // Change this to your own email address where you want to receive test email
        String recipientEmail = "mitsoni6227@gmail.com"; // <-- put your email here (could be same as FROM or different)
        String token = "test-token-123";
        String baseUrl = "http://localhost:8080/SamaajVivaah"; // your app base URL

        EmailUtil.sendVerificationEmail(recipientEmail, token, baseUrl);
        System.out.println("✅ Email test completed. Check inbox/spam of " + recipientEmail);
    }
}