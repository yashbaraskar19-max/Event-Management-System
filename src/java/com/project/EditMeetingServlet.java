package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditMeetingServlet")
public class EditMeetingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        try {

            HttpSession session = req.getSession();
            Integer userId = (Integer) session.getAttribute("userId");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM meetings WHERE id=? AND user_id=?"
            );

            ps.setInt(1, id);
            ps.setInt(2, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                req.setAttribute("id", rs.getInt("id"));
                req.setAttribute("title", rs.getString("title"));
                req.setAttribute("date", rs.getString("date"));
                req.setAttribute("time", rs.getString("time"));
                req.setAttribute("location", rs.getString("location"));
                req.setAttribute("type", rs.getString("type"));

                req.getRequestDispatcher("edit-meeting.jsp")
                   .forward(req, res);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}