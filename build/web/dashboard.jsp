<%-- 
    Document   : dashboard
    Created on : Apr 4, 2026, 12:02:41 AM
    Author     : Yash Baraskar
--%>



<%
HttpSession session1 = request.getSession();

if(session1.getAttribute("userId") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<%@ page import="com.project.DBConnection" %>
<%@ page import="java.sql.*" %>


<%
int meetingCount = 0;
int eventCount = 0;
int upcomingCount = 0;

Integer userId = (Integer) session1.getAttribute("userId");

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps1 = con.prepareStatement(
"SELECT COUNT(*) FROM meetings WHERE user_id=?"
);

ps1.setInt(1, userId);

ResultSet rs1 = ps1.executeQuery();

if(rs1.next()){
    meetingCount = rs1.getInt(1);
}

PreparedStatement ps2 = con.prepareStatement(
"SELECT COUNT(*) FROM events WHERE user_id=?"
);

ps2.setInt(1, userId);

ResultSet rs2 = ps2.executeQuery();

if(rs2.next()){
    eventCount = rs2.getInt(1);
}

PreparedStatement ps3 = con.prepareStatement(
"SELECT COUNT(*) FROM events WHERE date >= CURDATE() AND user_id=?"
);

ps3.setInt(1, userId);

ResultSet rs3 = ps3.executeQuery();

if(rs3.next()){
    upcomingCount = rs3.getInt(1);
}

}catch(Exception e){
    e.printStackTrace();
}
%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - CMS</title>

 <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        :root{
            --glass-bg:rgba(255,255,255,0.08);
            --glass-border:rgba(255,255,255,0.18);
            --shadow:0 12px 35px rgba(0,0,0,0.55);
            --accent:#3b82f6;
            --accent-2:#60a5fa;
            --text-muted:#e2e8f0;
        }

        body{
            background:linear-gradient(135deg,#0f172a,#1e293b,#334155);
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
            backdrop-filter:blur(15px);
            box-shadow:var(--shadow);
        }

        .logo{
            font-size:24px;
            font-weight:700;
            margin-bottom:25px;
            color:var(--accent-2);
        }

        .sidebar ul{
            list-style:none;
        }

        .sidebar ul li{
            margin-bottom:12px;
        }

        .sidebar ul li a{
            text-decoration:none;
            color:#cbd5e1;
            font-size:17px;
            padding:10px 12px;
            display:flex;
            align-items:center;
            gap:10px;
            border-radius:10px;
            transition:0.3s;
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
            margin-bottom:30px;
        }

        .cards{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:25px;
        }

        .card{
            background:var(--glass-bg);
            border:1px solid var(--glass-border);
            padding:25px;
            border-radius:16px;
            backdrop-filter:blur(15px);
            box-shadow:var(--shadow);
            transition:0.3s ease;
        }

        .card:hover{
            transform:translateY(-8px);
            box-shadow:0 20px 45px rgba(0,0,0,0.45);
        }

        .card h3{
            font-size:18px;
            color:var(--text-muted);
            margin-bottom:8px;
        }

        .card p{
            font-size:42px;
            font-weight:700;
            color:white;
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

.profile-box{
    margin-top: 40px;
    padding: 15px;
    background: #1e293b;
    border-radius: 10px;
}

.profile-box h3{
    color: white;
    margin-bottom: 10px;
}

.logout-btn{
    display: inline-block;
    background: #ef4444;
    color: white;
    padding: 8px 14px;
    border-radius: 8px;
    text-decoration: none;
}

.profile-box{
    margin-top:25px;
    padding:20px;
    background:rgba(255,255,255,0.05);
    border-radius:16px;
    text-align:center;
    border:1px solid rgba(255,255,255,0.1);
}

.profile-box h3{
    color: white;
    margin-bottom: 10px;
    font-size: 18px;
}

.logout-btn{
    display: inline-block;
    background: #ef4444;
    color: white;
    padding: 8px 14px;
    border-radius: 8px;
    text-decoration: none;
}


.sidebar{
    width:260px;
    padding:25px;
    position:fixed;
    top:0;
    left:0;
    height:100vh;
    overflow-y:auto;
}

.logout-btn{
    display:block;
    width:100%;
    text-align:center;
    background:#ef4444;
    color:white;
    padding:12px;
    border-radius:10px;
    text-decoration:none;
    margin-top:12px;
    font-weight:bold;
    transition:0.3s;
}

.logout-btn:hover{
    background:#dc2626;
    transform:scale(1.03);
}

.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
    margin-top:30px;
}

.card{
    background:var(--glass-bg);
    border:1px solid var(--glass-border);
    padding:25px;
    border-radius:20px;
    backdrop-filter:blur(15px);
    box-shadow:var(--shadow);
    transition:0.3s ease;
    min-height:220px;
}

.card:hover{
    transform:translateY(-8px);
}

.card h2{
    font-size:60px;
    color:#4cc9ff;
    margin-bottom:15px;
}

.card p{
    font-size:32px;
    font-weight:bold;
    color:white;
}

.chart-box{
    margin-top:40px;
    background:rgba(255,255,255,0.08);
    padding:25px;
    border-radius:18px;
    box-shadow:0 8px 25px rgba(0,0,0,0.3);
}

.profile-box p{

    color:#cbd5e1;

    margin-top:8px;

    font-size:14px;
}

 </style>
</head>

<%
    String user = (String) session.getAttribute("user");
%>
<body>
    
<div class="container">

    <aside class="sidebar">
        <div class="nav-card">

            <h2 class="logo">CMS Dashboard</h2>

            <ul>
                <li><a href="dashboard.jsp" class="active">🏠 Dashboard</a></li>
                <li><a href="add-meeting.jsp">📅 Add Meeting</a></li>
                <li><a href="add-event.jsp">🎉 Add Event</a></li>
                <li><a href="meetings-list.jsp">📋 Meetings List</a></li>
                <li><a href="events-list.jsp">📌 Events List</a></li>
                <%
String role =
(String) session.getAttribute("role");

if(role != null &&
role.equals("admin")){
%>

<li>

<a href="admin.jsp">

🛠 Admin Panel

</a>

</li>

<%
}
%>
                
            </ul>

        </div>
    <div class="profile-box">

    <h3>👤 <%= user %></h3>
    
    <p>

Role:
<%= session.getAttribute("role") %>

</p>

        <a href="LogoutServlet" class="logout-btn">
        Logout
        </a>

        </div>
    </aside>

    <main class="main">

        <h1 class="title">Dashboard Overview</h1>

 <div class="cards">

    <div class="card">
        <h2><%= meetingCount %></h2>
        <p>Total Meetings</p>
    </div>

    <div class="card">
        <h2><%= eventCount %></h2>
        <p>Total Events</p>
    </div>

    <div class="card">
        <h2><%= upcomingCount %></h2>
        <p>Upcoming Events</p>
    </div>

</div>

<div class="chart-box">

    <canvas id="dashboardChart"></canvas>

</div>        
        
</main>
</div>
        
<script>

const ctx = document.getElementById('dashboardChart');

new Chart(ctx, {
    type: 'bar',

    data: {
        labels: ['Meetings', 'Events', 'Upcoming'],

        datasets: [{
            label: 'Dashboard Stats',

            data: [
                <%= meetingCount %>,
                <%= eventCount %>,
                <%= upcomingCount %>
            ],

            borderWidth: 1
        }]
    },

    options: {
        responsive: true
    }
});

</script>
</body>
</html>

