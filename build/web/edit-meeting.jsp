<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Meeting</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #1e293b, #0f172a);
            color: white;
        }

        .form-box {
            width: 400px;
            margin: 80px auto;
            background: #1f2937;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 5px;
            border: none;
        }

        button {
            width: 100%;
            padding: 10px;
            background: #22c55e;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #16a34a;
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

    <h2>Edit Meeting</h2>

    <form action="UpdateMeetingServlet" method="post">

    <input type="hidden" name="id"
           value="<%= request.getAttribute("id") %>">

    Title:
    <input type="text" name="title"
           value="<%= request.getAttribute("title") %>">

    Date:
    <input type="date" name="date"
           value="<%= request.getAttribute("date") %>">

    Time:
    <input type="time" name="time"
           value="<%= request.getAttribute("time") %>">

    Location:
    <input type="text" name="location"
           value="<%= request.getAttribute("location") %>">

    Type:
    <input type="text" name="type"
           value="<%= request.getAttribute("type") %>">

    <button type="submit">Update Meeting</button>

</form>

</div>

</body>
</html>