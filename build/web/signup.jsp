<%-- 
    Document   : signup
    Created on : Apr 4, 2026, 12:06:56 AM
    Author     : Yash Baraskar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - CMS</title>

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
            display:flex;
            justify-content:center;
            align-items:center;
            padding:20px;
            color:white;
        }

        .box{
            width:380px;
            padding:35px 30px;
            background:var(--glass-bg);
            border:1px solid var(--glass-border);
            border-radius:18px;
            backdrop-filter:blur(15px);
            box-shadow:var(--shadow);
            animation:fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn{
            from{opacity:0; transform:translateY(25px);}
            to{opacity:1; transform:translateY(0);}
        }

        h2{
            text-align:center;
            font-size:30px;
            font-weight:700;
            margin-bottom:8px;
        }

        .sub{
            text-align:center;
            color:#cbd5e1;
            margin-bottom:25px;
        }

        label{
            font-size:15px;
            font-weight:600;
            margin-top:10px;
            color:#e2e8f0;
            display:block;
        }

        input{
            width:100%;
            padding:12px;
            margin-top:6px;
            margin-bottom:18px;
            border-radius:12px;
            border:1px solid rgba(255,255,255,0.25);
            background:rgba(255,255,255,0.12);
            font-size:15px;
            color:white;
        }

        input::placeholder{
            color:#cbd5e1;
        }

        input:focus{
            border-color:var(--accent);
            outline:none;
            box-shadow:0 0 12px rgba(59,130,246,0.5);
        }

        button{
            width:100%;
            padding:13px;
            border:none;
            background:var(--accent);
            border-radius:12px;
            color:white;
            font-size:18px;
            font-weight:600;
            cursor:pointer;
            transition:0.3s;
            box-shadow:0 8px 20px rgba(59,130,246,0.4);
        }

        button:hover{
            background:#2563eb;
            transform:translateY(-3px);
        }

        .footer{
            margin-top:15px;
            text-align:center;
            font-size:14px;
            color:#cbd5e1;
        }

        .footer a{
            color:#60a5fa;
            text-decoration:none;
            font-weight:600;
        }

        .footer a:hover{
            color:#93c5fd;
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

    <div class="box">
        <h2>Create Account</h2>
        <p class="sub">Join the CMS platform</p>

        <form action="SignupServlet" method="post">

        <label>Full Name</label>
        <input type="text" name="name" placeholder="Enter your name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Create password" required>

        <label>Confirm Password</label>
        <input type="password" placeholder="Confirm password" required>

        <button type="submit">Sign Up</button>

    </form>

        <p class="footer">
            Already have an account?
            <a href="login.jsp">Login</a>
        </p>

    </div>

</body>
</html>
