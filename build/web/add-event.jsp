<%-- 
    Document   : add-event
    Created on : Apr 3, 2026, 11:59:02 PM
    Author     : Yash Baraskar
--%>
<%
HttpSession session1 = request.getSession();

if(session1.getAttribute("userId") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Event - CMS</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        :root{
            --glass-bg:rgba(255,255,255,0.08);
            --glass-border:rgba(255,255,255,0.20);
            --shadow:0 10px 30px rgba(0,0,0,0.6);
            --accent:#3b82f6;
            --muted:#cbd5e1;
        }

        body{
            background:linear-gradient(135deg,#0f172a,#1e293b,#334155);
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            padding:40px 15px;
            color:white;
        }

        .form-box{
            width:500px;
            background:var(--glass-bg);
            border:1px solid var(--glass-border);
            border-radius:20px;
            padding:35px 30px;
            backdrop-filter:blur(15px);
            box-shadow:var(--shadow);
            animation:fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn{
            from{opacity:0; transform:translateY(20px);}
            to{opacity:1; transform:translateY(0);}
        }

        h2{
            text-align:center;
            font-size:30px;
            font-weight:700;
            margin-bottom:6px;
            color:white;
        }

        .sub{
            text-align:center;
            color:var(--muted);
            margin-bottom:25px;
        }

        label{
            display:block;
            font-weight:600;
            margin-top:14px;
            color:#e2e8f0;
        }

        input, select, textarea{
            width:100%;
            padding:13px;
            margin-top:6px;
            border:1px solid rgba(255,255,255,0.25);
            border-radius:12px;
            background:rgba(255,255,255,0.12);
            color:white;
            font-size:15px;
            transition:0.25s;
        }

        input::placeholder,
        textarea::placeholder{
            color:#cbd5e1;
        }

        input:focus, select:focus, textarea:focus{
            border-color:var(--accent);
            box-shadow:0 0 12px rgba(59,130,246,0.5);
            outline:none;
        }

        textarea{
            height:100px;
            resize:none;
        }

        button{
            width:100%;
            padding:13px;
            background:var(--accent);
            color:white;
            border:none;
            border-radius:12px;
            margin-top:25px;
            font-size:17px;
            font-weight:600;
            cursor:pointer;
            transition:0.25s;
            box-shadow:0 5px 15px rgba(59,130,246,0.4);
        }

        button:hover{
            background:#2563eb;
            transform:translateY(-3px);
        }

        .footer{
            margin-top:20px;
            text-align:center;
        }

        .footer a{
            text-decoration:none;
            color:#60a5fa;
            font-weight:600;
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

 </style>
</head>

<body>

<div class="form-box">
    <h2>Add New Event</h2>
    <p class="sub">Fill the details below to create an event</p>

   <form action="AddEventServlet" method="post">

<label>Event Title</label>
<input type="text" name="title" required>

<label>Date</label>
<input type="date" name="date" required>

<label>Time</label>
<input type="text" name="time" required>

<label>Location</label>
<input type="text" name="location" required>

<label>Type</label>
<input type="text" name="type" required>

<button type="submit">Add Event</button>

</form>

    <p class="footer">
        <a href="dashboard.jsp">← Back to Dashboard</a>
    </p>

</div>

<script>
document.addEventListener("DOMContentLoaded", () => {
  const form = document.querySelector("form");

  form.addEventListener("submit", function (e) {
    e.preventDefault();

    const eventData = {
      id: Date.now(),
      title: document.querySelector("input[placeholder='Enter event title']").value,
      date: document.querySelector("input[type='date']").value,
      time: document.querySelector("input[type='time']").value,
      location: document.querySelector("input[placeholder='Enter event location']").value,
      type: document.querySelector("select").value,
      description: document.querySelector("textarea").value
    };

    let events = JSON.parse(localStorage.getItem("events") || "[]");
    events.push(eventData);
    localStorage.setItem("events", JSON.stringify(events));

    alert("Event Added Successfully!");
    window.location.href = "events-list.jsp";
  });
</script>

</body>
</html>

