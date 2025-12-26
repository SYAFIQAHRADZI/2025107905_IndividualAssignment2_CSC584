<%-- 
    Document   : viewProfiles
    Created on : Dec 22, 2025, 11:17:20 PM
    Author     : pieka
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%> 
<!DOCTYPE html>
<html>
    <head>  
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Profiles</title>
        <link rel="stylesheet" href="style.css">
        <style>
        table { width: 95%; margin: 20px auto; border-collapse: collapse; background: rgba(255,255,255,0.05); }
        th, td { padding: 12px; border: 1px solid #ff85c1; text-align: left; color: white; }
        th { background-color: #ff85c1; color: #1a1a2e; }
        tr:hover { background: rgba(255,133,193,0.1); }
        h1 { text-align: center; color: #ff85c1; }
        .btn-delete { color: #ff4d4d; text-decoration: none; font-weight: bold; }
        </style>
    </head>
    <body>
        <main class="container" style="max-width: 95%;">
            <h1>Registered Profiles</h1>
            <table>
                <tr>
                    <th>No.</th>
                    <th>Name</th>
                    <th>Student ID</th>
                    <th>Program</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Self introduction</th>
                    <th>Actions</th>
                </tr>
                <%
                    //Establish database connection
                    Connection conn = null;
                    PreparedStatement stmt = null;
                    ResultSet rs = null;
                    try {
                        conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profileDB", "app", "app");
                        String query = "SELECT * FROM student_profile";
                        stmt = conn.prepareStatement(query);
                        rs = stmt.executeQuery();
                        //Iterate over the result set and display each record
                        while (rs.next()) {
                %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("studentId") %></td>
                            <td><%= rs.getString("program") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("hobbies") %></td>
                            <td><%= rs.getString("intro") %></td>
                            <td>
                                <a href="DeleteServlet?studentId=<%= rs.getString("studentId")%>"
                                   onclick="return confirm('Confirm to delete profile <%= rs.getString("name") %>?');"
                                   style="background-color: #ff4d4d; color: white; padding: 5px 10px; text-decoration: none; border-radius: 4px; font-size: 12px;">
                                   Delete
                                </a> 
                            </td>
                        </tr>
                <%
                        }
                    } catch (SQLException e) {
                        out.println("Error retrieving student records: " + e.getMessage());
                    } finally {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    }
                %>
            </table>
            <a href="index.html">Submit another profile</a><br>
        </main>
        
    </body>
</html>
