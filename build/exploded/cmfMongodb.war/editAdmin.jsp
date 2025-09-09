<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String adminId = request.getParameter("adminID");
    Document userDoc = null;

    if (adminId != null) {
        try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {
            MongoDatabase db = mongoClient.getDatabase("CMF2");
            MongoCollection<Document> collection = db.getCollection("adminDetails");

            userDoc = collection.find(Filters.eq("adminId", adminId)).first();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.5)),
                        url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: white;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(12px);
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.3);
            width: 400px;
        }

        h2 {
            text-align: center;
            color: #1ABC9C;
            margin-bottom: 25px;
        }

        label {
            font-weight: 500;
            display: block;
            margin-bottom: 6px;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 18px;
            border: none;
            border-radius: 8px;
            outline: none;
            font-size: 15px;
        }

        input[type="submit"] {
            background-color: #1ABC9C;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
        }

        input[type="submit"]:hover {
            background-color: #16a085;
        }

        .error {
            color: #e74c3c;
            text-align: center;
            font-size: 16px;
        }
    </style>
</head>
<body>

<% if (userDoc != null) { %>
    <div class="form-container">
        <h2>Edit Admin - <%= adminId %></h2>
        <form action="updateAdmin.jsp" method="post">
            <input type="hidden" name="adminId" value="<%= userDoc.getString("adminId") %>">

            <label for="adminName">Name:</label>
            <input type="text" name="adminName" value="<%= userDoc.getString("adminName") %>" required>

            <label for="email">Email:</label>
            <input type="text" name="email" value="<%= userDoc.getString("email") %>" required>

            <label for="panCard">PAN:</label>
            <input type="text" name="panCard" value="<%= userDoc.getString("panCard") %>" required>

            <label for="phone">Phone:</label>
            <input type="text" name="phone" value="<%= userDoc.getString("phone") %>" required>

            <label for="aadhaar">Aadhaar:</label>
            <input type="text" name="aadhaar" value="<%= userDoc.getString("aadhaar") %>" required>

            <label for="managerPass">Manager Password:</label>
            <input type="password" name="managerPass" required>

            <input type="submit" value="Update">
        </form>
    </div>
<% } else { %>
    <div class="form-container">
        <h2>Error</h2>
        <p class="error">Admin not found.</p>
    </div>
<% } %>

</body>
</html>
