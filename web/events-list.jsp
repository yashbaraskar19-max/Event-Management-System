<%-- 
    Document   : events-list
    Created on : Apr 4, 2026, 12:04:00 AM
    Author     : Yash Baraskar
--%>
<%
HttpSession session1 = request.getSession();

if(session1.getAttribute("userId") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<%@page import="com.project.DBConnection"%>
<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Events List - CMS</title>

  <style>
    *{
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    :root{
      --glass-bg: rgba(255,255,255,0.08);
      --glass-border: rgba(255,255,255,0.18);
      --shadow: 0 12px 35px rgba(0,0,0,0.55);
      --accent: #3b82f6;
    }

    body{
      background: linear-gradient(135deg, #0f172a, #1e293b, #334155);
      min-height:100vh;
      color:white;
    }

    .container{
      display:flex;
      min-height:100vh;
    }

    .sidebar{
      width:260px;
      padding:25px;
      position:fixed;
      top:0; bottom:0; left:0;
    }

    .nav-card{
      background:var(--glass-bg);
      padding:20px;
      border-radius:16px;
      border:1px solid var(--glass-border);
      box-shadow:var(--shadow);
      backdrop-filter:blur(15px);
    }

    .logo{
      font-size:24px;
      font-weight:700;
      color:#60a5fa;
      margin-bottom:25px;
    }

    .sidebar ul{
      list-style:none;
      padding:0;
    }

    .sidebar ul li{
      margin-bottom:12px;
    }

    .sidebar ul li a{
      text-decoration:none;
      color:#e2e8f0;
      font-size:17px;
      padding:10px 12px;
      display:flex;
      align-items:center;
      gap:10px;
      border-radius:10px;
      transition:0.25s ease;
    }

    .sidebar ul li a:hover,
    .sidebar ul li a.active{
      background:rgba(59,130,246,0.22);
      color:white;
      transform:translateX(6px);
    }

    .main{
      flex:1;
      margin-left:260px;
      padding:35px;
    }

    .title{
      font-size:34px;
      font-weight:700;
      margin-bottom:25px;
      color:white;
    }

    .table-box{
      background:var(--glass-bg);
      padding:25px;
      border-radius:18px;
      border:1px solid var(--glass-border);
      box-shadow:var(--shadow);
      backdrop-filter:blur(12px);
    }

    table{
      width:100%;
      border-collapse:collapse;
      margin-top:10px;
    }

    thead{
      background:rgba(255,255,255,0.12);
    }

    th, td{
      padding:14px;
      border-bottom:1px solid rgba(255,255,255,0.15);
      color:#e2e8f0;
    }

    tbody tr:hover{
      background:rgba(255,255,255,0.06);
    }

    .delete-btn{
      background:#dc2626;
      border:none;
      padding:7px 12px;
      color:white;
      font-size:14px;
      border-radius:8px;
      cursor:pointer;
      transition:0.25s;
    }

    .delete-btn:hover{
      background:#b91c1c;
      transform:scale(1.07);
      
      a.edit, a.delete {
        padding: 5px 10px;
        border-radius: 5px;
        }

        a.edit {
        background-color: #00c3ff;
        color: white;
        }

        a.delete {
        background-color: #ff4d4d;
        color: white;
        }
    }
    .edit-btn{
    background: #4CAF50;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    text-decoration: none;
    margin-right: 8px;
}

.delete-btn{
    background: #f44336;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    text-decoration: none;
}
edit-btn:hover{
    opacity: 0.8;
}

.delete-btn:hover{
    opacity: 0.8;
}

table{
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    background: #1e293b;
    border-radius: 10px;
    overflow: hidden;
}

th{
    background: #334155;
    color: white;
    padding: 14px;
    text-align: left;
}

td{
    padding: 14px;
    border-bottom: 1px solid #475569;
    color: #e2e8f0;
}

tr:hover{
    background: #2d3748;
}

@media(max-width: 768px){

    .container{
        flex-direction: column;
    }

    .sidebar{
        width: 100%;
        height: auto;
    }

    .main{
        width: 100%;
        padding: 15px;
    }

    .cards{
        flex-direction: column;
    }

    table{
        display: block;
        overflow-x: auto;
    }

    .table-box{
        overflow-x: auto;
    }
}

.empty-state{
    text-align: center;
    padding: 40px;
}

.empty-state h2{
    color: white;
    margin-bottom: 10px;
}

.empty-state p{
    color: #cbd5e1;
    margin-bottom: 20px;
}

.btn{
    background: #38bdf8;
    color: white;
    padding: 10px 18px;
    border-radius: 8px;
    text-decoration: none;
    display: inline-block;
}


  </style>

</head>
<body>

<div class="container">

  <aside class="sidebar">
    <div class="nav-card">

      <h2 class="logo">CMS Dashboard</h2>

      <ul>
        <li><a href="dashboard.jsp">🏠 Dashboard</a></li>
        <li><a href="add-meeting.jsp">📅 Add Meeting</a></li>
        <li><a href="meetings-list.jsp">📋 Meetings List</a></li>
        <li><a href="events-list.jsp" class="active">🎉 Events List</a></li>
        
      </ul>

    </div>
  </aside>

  <main class="main">

    <h1 class="title">Events List</h1>

    <div class="table-box">

      <table id="eventsTable">
        <thead>
          <tr>
            <th>Event Title</th>
            <th>Date</th>
            <th>Time</th>
            <th>Location</th>
            <th>Type</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
            
                <tbody>

<%@ page import="java.sql.*" %>

<%
    try {
    
        Integer userId = (Integer) session.getAttribute("userId");

        if(userId == null){
        response.sendRedirect("login.jsp");
        return;
        }

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM events WHERE user_id = ?"
            );

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            boolean hasData = false;

            while(rs.next()){
            hasData = true;
%>


<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("date") %></td>
    <td><%= rs.getString("time") %></td>
    <td><%= rs.getString("location") %></td>
    <td><%= rs.getString("type") %></td>
    <td>
        <a class="edit-btn"
href="EditEventServlet?id=<%= rs.getInt("id") %>">
Edit
</a>

<a class="delete-btn"
href="DeleteEventServlet?id=<%= rs.getInt("id") %>"
onclick="return confirm('Delete this event?')">
Delete
</a>
    </td>
</tr>

<%
    }

    if(!hasData){
%>

<tr>
     <td colspan="6">

        <div class="empty-state">

            <h2>No Events Found 😔</h2>

            <p>Add your first event now.</p>

            <a href="add-event.jsp" class="btn">
                Add Event
            </a>

        </div>

    </td>
</tr>

<%
    }

} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>

                </tbody>
      </table>

    </div>

  </main>

</div>

</body>
</html>

