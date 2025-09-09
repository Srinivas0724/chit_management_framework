<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = request.getParameter("username");
    Document userDoc = null;

    if (username != null) {
        try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {
            MongoDatabase db = mongoClient.getDatabase("CMF2");
            MongoCollection<Document> collection = db.getCollection("userDetailsRegister");
            userDoc = collection.find(Filters.eq("username", username)).first();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit User</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
                        url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            color: #fff;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 15px;
            backdrop-filter: blur(12px);
            width: 400px;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            color: #1ABC9C;
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 5px;
            margin-top: 15px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            margin-top: 5px;
            background: #f1f1f1;
            color: #333;
        }

        input[type="submit"] {
            width: 100%;
            background-color: #1ABC9C;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
        }

        input[type="submit"]:hover {
            background-color: #16a085;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #fff;
            text-decoration: none;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<%
    if (userDoc != null) {
%>
<div class="form-container">
    <h2>Edit User: <%= username %></h2>
    <form action="updateUserDetailsRegister_1.jsp" method="post">
        <input type="hidden" name="username" value="<%= username %>">

        <label for="FirstName">First Name:</label>
        <input type="text" name="FirstName" value="<%= userDoc.getString("FirstName") %>" required>

        <label for="LastName">Last Name:</label>
        <input type="text" name="LastName" value="<%= userDoc.getString("LastName") %>" required>

        <label for="Email">Email:</label>
        <input type="email" name="Email" value="<%= userDoc.getString("Email") %>" required>

        <label for="Phone">Phone:</label>
        <input type="text" name="Phone" value="<%= userDoc.getString("Phone") %>" required>

        <label for="Location">Location:</label>
        <input type="text" name="Location" value="<%= userDoc.getString("Location") %>" required>

        <label for="managerPass">Manager Password:</label>
        <input type="password" name="managerPass" required>

        <input type="submit" value="Update">
        <a href="detailDispay.jsp" class="back-link">← Back to Details</a>
    </form>
</div>
<%
    } else {
%>
    <div class="form-container">
        <h2>User not found</h2>
        <a href="detailDispay.jsp" class="back-link">← Back to Details</a>
    </div>
<%
    }
%>

</body>
</html>
