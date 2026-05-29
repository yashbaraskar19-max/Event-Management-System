package com.project;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/event_management",
                "root",
                "root"   // 👈 apna MySQL password dal
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}