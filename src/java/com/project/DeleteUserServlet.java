package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.http.HttpSession;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session =
            req.getSession();

        String role =
            (String) session.getAttribute("role");

        if(role == null ||
           !role.equals("admin")){

            res.sendRedirect("dashboard.jsp");
            return;
        }

        int id = Integer.parseInt(
            req.getParameter("id")
        );

        try {

            Connection con =
                DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(

                    "DELETE FROM users WHERE id=?"
                );

            ps.setInt(1, id);

            ps.executeUpdate();

            res.sendRedirect("admin.jsp");

        } catch(Exception e){

            e.printStackTrace();
        }
    }
}