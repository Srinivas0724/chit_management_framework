<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = request.getParameter("username");
    String error = request.getParameter("error"); // To check for incorrect password
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Confirm Deletion</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, rgba(0,0,0,0.7), rgba(0,0,0,0.5)), url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: white;
            margin: 0;
        }

        .confirm-container {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            text-align: center;
            width: 400px;
        }

        h2 {
            margin-bottom: 20px;
            font-size: 28px;
            color: #f1c40f;
        }

        p {
            margin-bottom: 20px;
            font-size: 16px;
        }

        input[type="password"] {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: none;
            font-size: 16px;
            margin-bottom: 20px;
        }

        .btn-container {
            display: flex;
            justify-content: space-between;
        }

        input[type="submit"], a {
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            transition: background 0.3s ease;
        }

        input[type="submit"] {
            background-color: #e74c3c;
            color: white;
            border: none;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #c0392b;
        }

        a {
            background-color: #34495e;
            color: white;
        }

        a:hover {
            background-color: #2c3e50;
        }

        .error-popup {
            background: rgba(231, 76, 60, 0.9);
            padding: 10px;
            border-radius: 10px;
            margin-bottom: 15px;
            color: white;
            font-weight: bold;
            animation: slideDown 0.4s ease-out;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="confirm-container">
    <h2>Confirm Deletion</h2>

    <% if ("1".equals(error)) { %>
        <div class="error-popup">
            Incorrect password. Please try again.
        </div>
    <% } %>

    <form action="adminViewdetails.jsp" method="post">
        <input type="hidden" name="username" value="<%= username %>">
        <p>Enter Manager Password to delete <strong><%= username %></strong>:</p>
        <input type="password" name="managerPass" placeholder="Manager Password" required>

        <div class="btn-container">
            <input type="submit" value="Confirm Delete">
            <a href="adminViewdetails.jsp">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>
