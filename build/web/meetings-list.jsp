<%-- 
    Document   : meetings-list
    Created on : Apr 4, 2026, 12:05:49 AM
    Author     : Yash Baraskar
--%>
<%
HttpSession session1 = request.getSession();

if(session1.getAttribute("userId") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<%@ page import="javax.servlet.http.HttpSession" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Meetings List - CMS</title>

    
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
            transition:0.25s;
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
            border-radius:8px;
            color:white;
            cursor:pointer;
            transition:0.25s;
        }

        .delete-btn:hover{
            background:#b91c1c;
            transform:scale(1.07);
        }
        
        .edit-btn{
    background: #4CAF50;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    text-decoration: none;
    margin-right: 8px;
    transition: 0.3s;
}

.delete-btn{
    background: #f44336;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    text-decoration: none;
    transition: 0.3s;
}

.edit-btn:hover{
    opacity: 0.8;
}

.delete-btn:hover{
    opacity: 0.8;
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
}
form{
    margin-bottom:20px;
}

form input{
    padding:10px;
    width:250px;
    border:none;
    border-radius:8px;
    outline:none;
}

form button{
    padding:10px 15px;
    border:none;
    border-radius:8px;
    background:#3b82f6;
    color:white;
    cursor:pointer;
}

.filter-form{
    margin-bottom:20px;
    display:flex;
    gap:10px;
    flex-wrap:wrap;
}

.filter-form input{
    padding:10px;
    border:none;
    border-radius:8px;
    outline:none;
}

.filter-form button{
    padding:10px 15px;
    border:none;
    border-radius:8px;
    background:#0ea5e9;
    color:white;
    cursor:pointer;
}

.pagination{
    margin-top:20px;
}

.pagination a{
    padding:10px 15px;
    background:#3b82f6;
    color:white;
    text-decoration:none;
    border-radius:8px;
    margin-right:10px;
    transition:0.3s;
}

.pagination a:hover{
    background:#2563eb;
}
.success-msg{
    background:#16a34a;
    color:white;
    padding:12px;
    border-radius:10px;
    margin-bottom:20px;
    font-weight:bold;
}

.pdf-btn{

    display:inline-block;
    margin-bottom:20px;

    background:#dc2626;
    color:white;

    padding:12px 18px;

    border-radius:10px;

    text-decoration:none;

    font-weight:bold;

    transition:0.3s;
}

.pdf-btn:hover{

    background:#b91c1c;

    transform:translateY(-2px);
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
                <li><a href="meetings-list.jsp" class="active">📋 Meetings List</a></li>
                <li><a href="events-list.jsp">🎉 Events List</a></li>
                
            </ul>

        </div>
    </aside>

    <main class="main">

        <h1 class="title">Meetings List</h1>
        <a href="ExportMeetingPDFServlet"
   class="pdf-btn">

   Download PDF

</a>
        
        <%
String success = request.getParameter("success");

if(success != null){
%>

<div class="success-msg">
    <%= success %> ✅
</div>

<%
}
%>
        <form method="get" action="meetings-list.jsp">

            <input type="text"
                accept=""name="search"
                placeholder="Search Meeting..."
                value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">

                <button type="submit">Search</button>
        </form>
                
        <form method="get" action="meetings-list.jsp" class="filter-form">

    <input type="date" name="date">

    <input type="text"
           name="location"
           placeholder="Enter Location">

    <button type="submit">
        Filter
    </button>

</form> 

        <div class="table-box">

            <table id="meetingsTable">
                <thead>
                    <tr>
                        <th>Meeting Title</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Location</th>  
                        <th>Type</th>
                        <th>Action</th>
                    </tr>
                </thead>

<tbody>
    <%@ page import="java.sql.*" %>

<%
try {

    Integer userId = (Integer) session.getAttribute("userId");

    if(userId == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int currentPage = 1;
    int recordsPerPage = 5;

    if(request.getParameter("page") != null){

        currentPage = Integer.parseInt(
            request.getParameter("page")
        );
    }

    int start = (currentPage - 1) * recordsPerPage;

    Connection con = com.project.DBConnection.getConnection();

    String search = request.getParameter("search");
    String filterDate = request.getParameter("date");
    String filterLocation = request.getParameter("location");

    PreparedStatement ps;

    if(search != null && !search.trim().equals("")){

        ps = con.prepareStatement(
            "SELECT * FROM meetings WHERE title LIKE ? AND user_id=? LIMIT ?, ?"
        );

        ps.setString(1, "%" + search + "%");
        ps.setInt(2, userId);
        ps.setInt(3, start);
        ps.setInt(4, recordsPerPage);

    }
    else if(filterDate != null && !filterDate.equals("")
            && filterLocation != null && !filterLocation.equals("")){

        ps = con.prepareStatement(
            "SELECT * FROM meetings WHERE date=? AND location LIKE ? AND user_id=? LIMIT ?, ?"
        );

        ps.setString(1, filterDate);
        ps.setString(2, "%" + filterLocation + "%");
        ps.setInt(3, userId);
        ps.setInt(4, start);
        ps.setInt(5, recordsPerPage);

    }
    else if(filterDate != null && !filterDate.equals("")){

        ps = con.prepareStatement(
            "SELECT * FROM meetings WHERE date=? AND user_id=? LIMIT ?, ?"
        );

        ps.setString(1, filterDate);
        ps.setInt(2, userId);
        ps.setInt(3, start);
        ps.setInt(4, recordsPerPage);

    }
    else if(filterLocation != null && !filterLocation.equals("")){

        ps = con.prepareStatement(
            "SELECT * FROM meetings WHERE location LIKE ? AND user_id=? LIMIT ?, ?"
        );

        ps.setString(1, "%" + filterLocation + "%");
        ps.setInt(2, userId);
        ps.setInt(3, start);
        ps.setInt(4, recordsPerPage);

    }
    else{

        ps = con.prepareStatement(
            "SELECT * FROM meetings WHERE user_id=? LIMIT ?, ?"
        );

        ps.setInt(1, userId);
        ps.setInt(2, start);
        ps.setInt(3, recordsPerPage);
    }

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
href="EditMeetingServlet?id=<%= rs.getInt("id") %>">
Edit
</a>

<a class="delete-btn"
href="DeleteMeetingServlet?id=<%= rs.getInt("id") %>"
onclick="return confirm('Delete this meeting?')">
Delete
</a>

</td>
</tr>
<%
    }

    if(!hasData){
%>

<div class="pagination">

<%
if(currentPage > 1){
%>

<a href="meetings-list.jsp?page=<%= currentPage - 1 %>">
    Previous
</a>

<%
}
%>

<a href="meetings-list.jsp?page=<%= currentPage + 1 %>">
    Next
</a>

</div>
<tr>
    <td colspan="6">

        <div class="empty-state">

            <h2>No Meetings Found 😔</h2>

            <p>Add your first meeting now.</p>

            <a href="add-meeting.jsp" class="btn">
                Add Meeting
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

