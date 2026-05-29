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

@WebServlet("/AddMeetingServlet")
public class AddMeetingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // 1. Form se data lena
        String title = req.getParameter("title");
        String date = req.getParameter("date");
        String time = req.getParameter("time");
        String location = req.getParameter("location");
        String type = req.getParameter("type");
        String user_id = req.getParameter("user_id");
        String status = req.getParameter("status");
        
        System.out.println("Servlet Called");
        System.out.println(title + " " + date + " " + time + " " + location +type +" ");

        try {
            
            HttpSession session = req.getSession();
            Integer userId = (Integer) session.getAttribute("userId");

    if (userId == null) {
        res.sendRedirect("login.jsp");
        return;
    }

    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO meetings(title, date, time, location, type, user_id,status) VALUES (?, ?, ?, ?, ?, ?, ?)"
    );

    ps.setString(1, title);
    ps.setString(2, date);
    ps.setString(3, time);
    ps.setString(4, location);
    ps.setString(5, type);
    ps.setInt(6, userId);
    ps.setString(7, status);

    int rows = ps.executeUpdate();

    res.sendRedirect("meetings-list.jsp?success=Meeting Added Successfully");

} catch (Exception e) {
    e.printStackTrace();
}
    }
}