package com.project;

import org.mindrot.jbcrypt.BCrypt;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpSession;
import java.io.PrintWriter;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=?"
            );

            ps.setString(1, email);
            

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

    String dbPassword =
        rs.getString("password");

    // password match check
    if(BCrypt.checkpw(password, dbPassword)){

        HttpSession session =
            req.getSession();

        // session values
        session.setAttribute(
            "user",
            email
        );

        session.setAttribute(
            "userId",
            rs.getInt("id")
        );

        String role =rs.getString("role");
        if(role == null)
        {
            role = "user";
        }
        session.setAttribute(
            "role",
            role
        );

        // redirect
        res.sendRedirect(
            "dashboard.jsp"
        );

    }
    else{

        PrintWriter out =
            res.getWriter();

        out.println(
            "<h3>Invalid Password</h3>"
        );
    }

}
else{

    PrintWriter out =
        res.getWriter();

    out.println(
        "<h3>User Not Found</h3>"
    );
}


        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}