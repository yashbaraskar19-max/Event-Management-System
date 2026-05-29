package com.project;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/UpdateEventServlet")
public class UpdateEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        // 1. Form se data lena
        int id = Integer.parseInt(req.getParameter("id"));
        String title = req.getParameter("title");
        String date = req.getParameter("date");
        String time = req.getParameter("time");
        String location = req.getParameter("location");
        String type = req.getParameter("type");

        try {
            // 2. DB connection
            Connection con = DBConnection.getConnection();

            // 3. SQL UPDATE query
            PreparedStatement ps = con.prepareStatement(
                "UPDATE events SET title=?, date=?, time=?, location=?, type=? WHERE id=?"
            );

            // 4. Values set karna
            ps.setString(1, title);
            ps.setString(2, date);
            ps.setString(3, time);
            ps.setString(4, location);
            ps.setString(5, type);
            ps.setInt(6, id);

            // 5. Execute update
            ps.executeUpdate();

            // 6. Redirect back
            res.sendRedirect("events-list.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}