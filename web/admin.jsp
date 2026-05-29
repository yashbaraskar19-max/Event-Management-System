<%@ page import="java.sql.*" %>
<%@ page import="com.project.DBConnection" %>

<%
HttpSession session1 = request.getSession();

String role =
(String) session1.getAttribute("role");

if(role == null ||
!role.equals("admin")){

    response.sendRedirect("dashboard.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<title>Admin Panel</title>

<style>

body{

    background:#0f172a;
    color:white;
    font-family:Arial;

    padding:30px;
}

.cards{

    display:flex;

    gap:20px;

    margin-top:30px;
}

.card{

    background:#1e293b;

    padding:25px;

    border-radius:15px;

    width:250px;

    text-align:center;
}

.card h1{

    color:#38bdf8;

    font-size:45px;
}

a{

    color:white;

    text-decoration:none;
}

</style>

</head>

<body>

<h1>? Admin Dashboard</h1>

<%

Connection con =
DBConnection.getConnection();

Statement st =
con.createStatement();

ResultSet rs1 =
st.executeQuery(
"SELECT COUNT(*) FROM users"
);

rs1.next();

int totalUsers =
rs1.getInt(1);

ResultSet rs2 =
st.executeQuery(
"SELECT COUNT(*) FROM meetings"
);

rs2.next();

int totalMeetings =
rs2.getInt(1);

ResultSet rs3 =
st.executeQuery(
"SELECT COUNT(*) FROM events"
);

rs3.next();

int totalEvents =
rs3.getInt(1);

%>

<div class="cards">

<div class="card">

<h1>
<%= totalUsers %>
</h1>

<p>Total Users</p>

</div>

<div class="card">

<h1>
<%= totalMeetings %>
</h1>

<p>Total Meetings</p>

</div>

<div class="card">

<h1>
<%= totalEvents %>
</h1>

<p>Total Events</p>

</div>

<br><br>

<h2>All Users</h2>

<table border="1"
cellpadding="10"
style="margin-top:20px;
width:100%;
background:white;
color:black;">

<tr>

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Role</th>
<th>Action</th>

</tr>

<%

Statement userSt =
con.createStatement();

ResultSet userRs =
userSt.executeQuery(
"SELECT * FROM users"
);

while(userRs.next()){
%>

<tr>

<td>
<%= userRs.getInt("id") %>
</td>

<td>
<%= userRs.getString("name") %>
</td>

<td>
<%= userRs.getString("email") %>
</td>

<td>
<%= userRs.getString("role") %>
</td>
<td>

<a href="DeleteUserServlet?id=<%= userRs.getInt("id") %>"
onclick="return confirm('Delete this user?')">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>

</div>

<br><br>

<a href="dashboard.jsp">

? Back to Dashboard

</a>

</body>

</html>