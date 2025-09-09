<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<%
    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");

    MongoCollection<Document> adminCollection = db.getCollection("adminDetails");
    MongoCollection<Document> userCollection = db.getCollection("userDetailsRegister");

    List<Document> admins = adminCollection.find().into(new ArrayList<>());
    List<Document> users = userCollection.find().into(new ArrayList<>());

    mongoClient.close();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin & User Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            height: 100vh;
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            color: #fff;
            font-family: Arial, sans-serif;
        }

        h2 {
            text-align: center;
            color: #1ABC9C;
            margin-top: 20px;
        }

        .tab-buttons {
            display: flex;
            justify-content: center;
            margin: 20px 0;
        }

        .tab-buttons button, .close-button {
            background: #1ABC9C;
            color: white;
            border: none;
            padding: 12px 20px;
            margin: 0 10px;
            cursor: pointer;
            border-radius: 6px;
            font-weight: bold;
            box-shadow: 0 4px 6px rgba(0,0,0,0.2);
            transition: background 0.3s;
        }

        .tab-buttons button:hover, .close-button:hover {
            background: #16a085;
        }

        .tab-content {
            display: none;
            background: white;
            color: #333;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0px 2px 8px rgba(0,0,0,0.1);
            margin: 0 50px;
        }

        .tab-content.active {
            display: block;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }

        th {
            background: #2C3E50;
            color: white;
        }

        .action-btn {
            padding: 6px 12px;
            border-radius: 5px;
            color: white;
            font-weight: bold;
            text-decoration: none;
        }

        .edit-btn {
            background: #3498db;
        }

        .delete-btn {
            background: #e74c3c;
        }

        .close-container {
            display: flex;
            justify-content: center;
            margin-top: 20px;
        }
        .select-btn {
    background-color: #3498DB;
    color: white;
    padding: 6px 12px;
    text-decoration: none;
    border-radius: 4px;
    margin-left: 5px;
}

.select-btn:hover {
    background-color: #2980B9;
}

    </style>
</head>
<body>

<h2>Admin & User Details</h2>

<div class="tab-buttons">
    <button onclick="showTab('adminTab')"><i class="fas fa-user-shield"></i> Admin Details</button>
    <button onclick="showTab('userTab')"><i class="fas fa-users"></i> User Details</button>
</div>

<div id="adminTab" class="tab-content active">
    <h3>Admin Records</h3>
    <table>
        <tr>
            <th>Admin ID</th>
            <th>Admin Name</th>
            <th>Email</th>
            <th>PAN</th>
            <th>Phone</th>
            <th>Aadhaar</th>
            <th>Actions</th>
        </tr>
        <%
            for (Document admin : admins) {
        %>
       <tr>
    <td><%= admin.getString("adminId") %></td>
    <td><%= admin.getString("adminName") %></td>
    <td><%= admin.getString("email") %></td>
    <td><%= admin.getString("panCard") %></td>
    <td><%= admin.getString("phone") %></td>
    <td><%= admin.getString("aadhaar") %></td>
    <td>
        <a href="editAdmin.jsp?adminID=<%= admin.getString("adminId") %>" class="action-btn edit-btn">Edit</a>
        <a href="deleteAdmin.jsp?adminId=<%= admin.getString("adminId") %>" class="action-btn delete-btn">Delete</a>
    </td>
</tr>

        <% }
%>
    </table>
</div>

<div id="userTab" class="tab-content">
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
    <a href="confirmDeleteUser.jsp?username=<%= user.getString("username") %>" class="action-btn delete-btn">Delete</a>
</td>

        </tr>
        <% } %>
    </table>
</div>

<div class="close-container">
    <button class="close-button" onclick="window.close()"><i class="fas fa-times"></i> Close</button>
</div>
    
    

<script>
    function showTab(tabId) {
        document.querySelectorAll('.tab-content').forEach(tab => {
            tab.classList.remove("active");
        });
        document.getElementById(tabId).classList.add("active");
    }
</script>

</body>
</html>
