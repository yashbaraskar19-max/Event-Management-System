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

@WebServlet("/UpdateMeetingServlet")
public class UpdateMeetingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        String title = req.getParameter("title");
        String date = req.getParameter("date");
        String time = req.getParameter("time");
        String location = req.getParameter("location");
        String type = req.getParameter("type");

        try {

            HttpSession session = req.getSession();
            Integer userId = (Integer) session.getAttribute("userId");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE meetings SET title=?, date=?, time=?, location=?, type=? WHERE id=? AND user_id=?"
            );

            ps.setString(1, title);
            ps.setString(2, date);
            ps.setString(3, time);
            ps.setString(4, location);
            ps.setString(5, type);

            ps.setInt(6, id);
            ps.setInt(7, userId);

            ps.executeUpdate();

            res.sendRedirect("meetings-list.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}