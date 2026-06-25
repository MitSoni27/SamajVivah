package com.samajvivah.servlet;

import com.samajvivah.dao.InterestDAO;
import com.samajvivah.dao.UserDAO;
import com.samajvivah.entity.Interest;
import com.samajvivah.entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/interest")
public class InterestServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User sender = (User) session.getAttribute("user");
        if (sender == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        Long receiverId = Long.parseLong(req.getParameter("receiverId"));
        UserDAO userDao = new UserDAO();
        User receiver = userDao.findById(receiverId);
        if (receiver == null) {
            resp.sendError(404);
            return;
        }

        InterestDAO dao = new InterestDAO();
        Interest existing = dao.findBySenderAndReceiver(sender.getId(), receiverId);
        if (existing != null) {
            // Already sent
            resp.getWriter().write("Interest already sent.");
            return;
        }

        Interest interest = new Interest();
        interest.setSender(sender);
        interest.setReceiver(receiver);
        interest.setStatus(Interest.Status.PENDING);
        dao.save(interest);

        resp.sendRedirect("dashboard?msg=Interest Sent");
    }
}