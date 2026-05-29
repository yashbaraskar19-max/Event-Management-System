package com.project;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpSession;

@WebServlet("/AddEventServlet")

public class AddEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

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
            "INSERT INTO events(title, date, time, location, type, user_id) VALUES(?,?,?,?,?,?)"
            );

            ps.setString(1, title);
            ps.setString(2, date);
            ps.setString(3, time);
            ps.setString(4, location);
            ps.setString(5, type);
            ps.setInt(6, userId);

            ps.executeUpdate();

            res.sendRedirect("events-list.jsp");

        }
        catch(Exception e) {
        e.printStackTrace();
        res.setContentType("text/html");
        PrintWriter out = res.getWriter();
        out.println("<h2>ERROR: " + e.getMessage() + "</h2>");
        }
    }
}