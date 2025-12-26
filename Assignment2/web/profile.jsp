<%-- 
    Document   : Profile
    Created on : Nov 22, 2025, 9:34:34 PM
    Author     : pieka
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Profile Submitted</title>
        <link rel="stylesheet" href="style.css">
        <style>
            
            .card { 
                background: rgba(255,255,255,0.03); 
                padding: 22padpx; 
                border-radius: 10px; 
            }
            
            .field { 
                margin: 10px 0; 
            }
            
            .label { 
                color: #ff85c1; 
                font-weight: 700;
                font-size: 14px
            }
            
            .username {
                color: #FF85C1; 
                font-weight: 700; 
            }
            
            .value { 
                color: #eef6ff; 
                font-size: 14px;
            }
        </style>
    </head>
    
    <body>
        <main class="container">
    <h1>Hello <span class="username"><%= request.getParameter("name") %></span> ! Take a look at your details:</h1>
    <div class="card">
      <div class="field">
        <div class="label">Name</div>
        <div class="value"><%= request.getParameter("name") %></div>
      </div>
      <div class="field">
        <div class="label">Student ID</div>
        <div class="value"><%= request.getParameter("studentId") %></div>
      </div>
      <div class="field">
        <div class="label">Program</div>
        <div class="value"><%= request.getParameter("program") %></div>
      </div>
      <div class="field">
        <div class="label">Email</div>
        <div class="value"><%= request.getParameter("email") %></div>
      </div>
      <div class="field">
        <div class="label">Hobbies</div>
        <div class="value"><%= request.getParameter("hobbies") %></div>
      </div>
      <div class="field">
        <div class="label">Self-Introduction</div>
            <div class="value"><pre style="white-space:pre-wrap; background:transparent; border:none; padding:0;"><%= request.getParameter("intro") %></pre></div>
      </div>
    </div>

    <p style="text-align:center; margin-top:18px;">
        <a href="index.html" style="color:#ff85c1; text-decoration:none;">Submit Another Profile</a><br>
      <a href="viewProfiles.jsp" style="color:#ff85c1; text-decoration:none;">View All Profiles</a>
    </p>
  </main>
    </body>
</html>
