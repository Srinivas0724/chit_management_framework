<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String error = request.getParameter("error"); // To check for wrong password message

    List<Document> users = new ArrayList<>();
    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase db = mongoClient.getDatabase("CMF2");
        MongoCollection<Document> userCollection = db.getCollection("userDetailsRegister");
        users = userCollection.find().into(new ArrayList<>());
        mongoClient.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error fetching users: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
            url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            color: #fff;
        }

        h2 {
            text-align: center;
            color: #1ABC9C;
            margin: 40px 0 20px;
            font-size: 36px;
        }

        .tab-content {
            background: rgba(255, 255, 255, 0.95);
            color: #333;
            padding: 30px;
            border-radius: 12px;
            max-width: 1100px;
            margin: 0 auto 40px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        }

        h3 {
            margin-bottom: 20px;
            color: #2C3E50;
            font-size: 24px;
            border-bottom: 2px solid #1ABC9C;
            padding-bottom: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 16px;
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #2C3E50;
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
        }

        tr:hover {
            background-color: #f5f5f5;
        }

        .action-btn {
            padding: 8px 14px;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            text-decoration: none;
            transition: background 0.3s ease;
            margin: 2px;
            display: inline-block;
        }

        .edit-btn {
            background-color: #3498db;
        }

        .edit-btn:hover {
            background-color: #2980b9;
        }

        .delete-btn {
            background-color: #e74c3c;
        }

        .delete-btn:hover {
            background-color: #c0392b;
        }

        .close-container {
            display: flex;
            justify-content: center;
            margin-bottom: 30px;
        }

        .close-button {
            background-color: #1ABC9C;
            color: #fff;
            border: none;
            padding: 12px 24px;
            font-size: 16px;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
        }

        .close-button:hover {
            background-color: #16a085;
        }

        @media screen and (max-width: 768px) {
            .tab-content {
                padding: 20px;
            }

            th, td {
                font-size: 14px;
            }

            .action-btn {
                font-size: 14px;
                padding: 6px 10px;
            }

            .close-button {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>

<% if ("1".equals(error)) { %>
    <script>
        alert("Incorrect manager password. Please try again.");
    </script>
<% } %>

<h2>User Details</h2>

<div class="tab-content">
    <h3>User Records</h3>
    <table>
        <tr>
            <th>First Name</th>
            <th>Email</th>
            <th>Username</th>
            <th>Phone</th>
            <th>Actions</th>
        </tr>
        <%
            for (Document user : users) {
        %>
        <tr>
            <td><%= user.getString("FirstName") %></td>
            <td><%= user.getString("Email") %></td>
            <td><%= user.getString("username") %></td>
            <td><%= user.getString("Phone") %></td>
            <td>
                <a href="edituserDetailsRegister.jsp?username=<%= user.getString("username") %>" class="action-btn edit-btn">Edit</a>
                <a href="confirmDeleteAdminpage.jsp?username=<%= user.getString("username") %>" class="action-btn delete-btn">Delete</a>
            </td>
        </tr>
        <%
            }
        %>
    </table>
</div>

<div class="close-container">
    <button class="close-button" onclick="window.close()"><i class="fas fa-times"></i> Close</button>
</div>

</body>
</html>
