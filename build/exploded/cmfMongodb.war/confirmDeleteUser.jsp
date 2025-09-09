<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = request.getParameter("username");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Confirm Deletion</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap');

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
            backdrop-filter: blur(12px);
            padding: 40px 30px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.25);
            width: 90%;
            max-width: 400px;
            text-align: center;
            color: #fff;
        }

        h2 {
            color: #f1c40f;
            margin-bottom: 25px;
        }

        label {
            display: block;
            text-align: left;
            margin-bottom: 8px;
            font-weight: 500;
        }

        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
        }

        input[type="submit"], .cancel-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 15px;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin: 5px;
        }

        .cancel-btn {
            background-color: #34495e;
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
        <h2>Confirm Deletion</h2>
        <form action="deleteUserDetailsRegister.jsp" method="post">
            <input type="hidden" name="username" value="<%= username %>">
            <label for="managerPass">Manager Password:</label>
            <input type="password" name="managerPass" id="managerPass" required>
            <input type="submit" value="Confirm Delete">
            <a href="javascript:history.back()" class="cancel-btn">Cancel</a>
        </form>
    </div>
</body>
</html>
