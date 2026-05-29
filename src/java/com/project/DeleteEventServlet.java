package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DeleteEventServlet")
public class DeleteEventServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // URL se id lena
        int id = Integer.parseInt(req.getParameter("id"));

        // Session lena
        HttpSession session = req.getSession();

        // Logged in user ka id
        Integer userId = (Integer) session.getAttribute("userId");

        // Agar login nahi hai
        if (userId == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        try {

            // Database connection
            Connection con = DBConnection.getConnection();

            // Sirf apna event delete hoga
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM events WHERE id=? AND user_id=?"
            );

            ps.setInt(1, id);
            ps.setInt(2, userId);

            // Execute delete
            ps.executeUpdate();

            // Redirect
            res.sendRedirect("events-list.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}