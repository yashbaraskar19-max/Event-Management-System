<%-- 
    Document   : index
    Created on : Apr 3, 2026, 11:57:04 PM
    Author     : Yash Baraskar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
response.sendRedirect("login.jsp");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centralized Management System</title>
    <<link rel="stylesheet" href="style.css">>
</head>

<body>

<div class="container">

    <aside class="sidebar">
        <h2 class="logo">CMS</h2>
        <ul>
            <li>📅 Meetings</li>
            <li>🎉 Events</li>
            
        </ul>
    </aside>

    <main class="main">

        <h1 class="title">Centralized Management System</h1>

        <div class="cards">
            <div class="card">
                <h3>Total Meetings</h3>
                <p>128</p>
            </div>
            <div class="card">
                <h3>Upcoming Events</h3>
                <p>42</p>
            </div>
            
        </div>

        <div class="table-box">
            <h2>Recent Activities</h2>

            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Date</th>
                        <th>Type</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Sprint Review Meeting</td>
                        <td>25 Nov 2025</td>
                        <td>Meeting</td>
                    </tr>
                    <tr>
                        <td>Tech Fest Event</td>
                        <td>30 Nov 2025</td>
                        <td>Event</td>
                    </tr>
                    
                </tbody>
            </table>
        </div>

    </main>

</div>

</body>
</html>

