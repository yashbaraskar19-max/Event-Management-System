package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

@WebServlet("/ExportMeetingPDFServlet")
public class ExportMeetingPDFServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

       javax.servlet.http.HttpSession session = req.getSession();

        Integer userId =
            (Integer) session.getAttribute("userId");

        if(userId == null){

            res.sendRedirect("login.jsp");
            return;
        }

        res.setContentType("application/pdf");

        res.setHeader(
            "Content-Disposition",
            "attachment; filename=meetings.pdf"
        );

        try {

            Connection con =
                DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(
                    "SELECT * FROM meetings WHERE user_id=?"
                );

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            Document document = new Document();

            PdfWriter.getInstance(
                document,
                res.getOutputStream()
            );

            document.open();

            document.add(
                new Paragraph("Meetings Report")
            );

            document.add(
                new Paragraph(" ")
            );

            PdfPTable table =
                new PdfPTable(5);

            table.addCell("Title");
            table.addCell("Date");
            table.addCell("Time");
            table.addCell("Location");
            table.addCell("Type");

            while(rs.next()){

                table.addCell(
                    rs.getString("title")
                );

                table.addCell(
                    rs.getString("date")
                );

                table.addCell(
                    rs.getString("time")
                );

                table.addCell(
                    rs.getString("location")
                );

                table.addCell(
                    rs.getString("type")
                );
            }

            document.add(table);

            document.close();

        } catch(Exception e){

            e.printStackTrace();
        }
    }
}