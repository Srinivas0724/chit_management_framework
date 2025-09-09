<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String adminId = request.getParameter("adminId");

    if (adminId == null || adminId.trim().isEmpty()) {
%>
    <script>alert('Invalid admin ID.'); window.location='adminList.jsp';</script>
<%
    } else {
%>
<!DOCTYPE html>
<html>
<head>
    <title>Confirm Admin Deletion</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, rgba(0,0,0,0.7), rgba(0,0,0,0.5)),
                        url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .confirm-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 40px 30px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.25);
            width: 360px;
            text-align: center;
            color: white;
        }

        h3 {
            color: #f1c40f;
            margin-bottom: 30px;
        }

        input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            margin: 12px 0;
            border: none;
            border-radius: 8px;
            outline: none;
            font-size: 15px;
        }

        input[type="submit"], .cancel-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 10px 20px;
            margin-top: 20px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .cancel-btn {
            background-color: #34495e;
            margin-left: 10px;
            text-decoration: none;
            display: inline-block;
        }

        input[type="submit"]:hover {
            background-color: #c0392b;
        }

        .cancel-btn:hover {
            background-color: #2c3e50;
        }
    </style>
</head>
<body>

<div class="confirm-container">
    <h3>Confirm Deletion of Admin ID:<br> <strong><%= adminId %></strong></h3>
    <form action="confirmDeleteAdmin.jsp" method="post">
        <input type="hidden" name="adminId" value="<%= adminId %>">
        <input type="password" name="managerPass" placeholder="Manager Password" required><br>
        <input type="submit" value="Confirm Delete">
        <a href="adminList.jsp" class="cancel-btn">Cancel</a>
    </form>
</div>

</body>
</html>
<%
    }
%>
