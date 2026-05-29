package com.project;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/EditEventServlet")
public class EditEventServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM events WHERE id=?"
            );

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                req.setAttribute("id", rs.getInt("id"));
                req.setAttribute("title", rs.getString("title"));
                req.setAttribute("date", rs.getString("date"));
                req.setAttribute("time", rs.getString("time"));
                req.setAttribute("location", rs.getString("location"));
                req.setAttribute("type", rs.getString("type"));
            }

            RequestDispatcher rd = req.getRequestDispatcher("edit-event.jsp");
            rd.forward(req, res);

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}