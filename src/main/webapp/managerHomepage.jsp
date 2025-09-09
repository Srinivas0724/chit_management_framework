<%@ page session="true" %>
<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.MongoClients" %>
<%@ page import="java.util.*" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("loginPage.jsp");
        return;
    }

    String mongoUri = "mongodb://localhost:27017";
    String dbName = "CMF2";

    int totalChitsCount = 0;
    int totalMembersCount = 0;
    Double highestChitAmount = 0.0;

    try (MongoClient mongoClient = MongoClients.create(mongoUri)) {
        MongoDatabase database = mongoClient.getDatabase(dbName);

        MongoCollection<Document> chitCollection = database.getCollection("chitBase");
        MongoCollection<Document> userCollection = database.getCollection("userDetailsRegister");

        totalChitsCount = (int) chitCollection.countDocuments();
        totalMembersCount = (int) userCollection.countDocuments();

        Document highestChitDoc = chitCollection.find()
            .sort(new Document("totalAmount", -1))
            .first();

        if (highestChitDoc != null && highestChitDoc.containsKey("totalAmount")) {
            Object amtObj = highestChitDoc.get("totalAmount");
            if (amtObj instanceof Number) {
                highestChitAmount = ((Number) amtObj).doubleValue();
            }
        }
    } catch (Exception e) {
        totalChitsCount = 0;
        totalMembersCount = 0;
        highestChitAmount = 0.0;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manager Dashboard - Chits Governance</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            display: flex;
            height: 100vh;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
        }

        .sidebar {
            width: 250px;
            background-color: #2C3E50;
            color: #ecf0f1;
            padding-top: 20px;
            position: fixed;
            height: 100%;
            transition: width 0.3s;
        }

        .sidebar.collapsed {
            width: 60px;
        }

        .sidebar h2 {
            text-align: center;
            font-size: 20px;
            margin-bottom: 20px;
        }

        .sidebar.collapsed h2 {
            display: none;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
        }

        .sidebar ul li {
            padding: 15px 20px;
        }

        .sidebar ul li a {
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sidebar ul li a:hover {
            background-color: #1ABC9C;
            border-radius: 5px;
        }

        .sidebar-toggle {
            position: absolute;
            top: 15px;
            right: -15px;
            background-color: #1ABC9C;
            color: white;
            padding: 8px;
            border-radius: 50%;
            cursor: pointer;
            font-weight: bold;
        }

        .main-content {
            margin-left: 250px;
            transition: margin-left 0.3s;
            padding: 20px;
            width: calc(100% - 250px);
            display: flex;
            flex-direction: column;
        }

        .sidebar.collapsed ~ .main-content {
            margin-left: 60px;
            width: calc(100% - 60px);
        }

        .top-bar {
            background-color: #34495E;
            padding: 15px 20px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 8px;
        }

        .action-btn {
            background-color: #1ABC9C;
            padding: 8px 15px;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background-color 0.3s;
            font-size: 14px;
        }

        .action-btn:hover {
            background-color: #16a085;
        }

        .profile-box {
            display: flex;
            align-items: center;
            background-color: #1ABC9C;
            padding: 8px 12px;
            border-radius: 6px;
            gap: 10px;
            color: white;
        }

        .profile-box img {
            width: 36px;
            height: 36px;
            border-radius: 50%;
        }

        .cards {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 25px;
        }

        .card {
            background: #ECF0F1;
            padding: 20px;
            border-radius: 10px;
            flex: 1 1 30%;
            min-width: 250px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            position: relative;
        }

        .card h3 {
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card h3 i {
            color: #1ABC9C;
            cursor: pointer;
        }

        .footer {
            text-align: center;
            padding: 15px;
            background-color: #2C3E50;
            color: white;
            margin-top: auto;
            border-radius: 10px;
        }
    </style>
</head>
<body>

    <div class="sidebar" id="sidebar">
        <h2>Dashboard</h2>
        <div class="sidebar-toggle" onclick="toggleSidebar()">&#9776;</div>
        <ul>
            <li><a href="managerHomepage.jsp"><i class="fas fa-home"></i> Home</a></li>
            <li><a href="myChits_2.jsp"><i class="fas fa-layer-group"></i> Manage Chits</a></li>
            <li><a href="transaction.jsp"><i class="fas fa-rupee-sign"></i> Transactions</a></li>
            <li><a href="chitChat/adminchatBox.jsp"><i class="fas fa-comments"></i> Bidding Box</a></li>
            <li><a href="viewChits.jsp"><i class="fas fa-eye"></i> Chit Display</a></li>
            <li><a href="detailDispay.jsp"><i class="fas fa-users-cog"></i> View Details</a></li>
            <li><a href="settings.jsp"><i class="fas fa-cog"></i> Settings</a></li>
            <li><a href="logOut.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="top-bar">
            <h2>Welcome, <%= user %></h2>
            <div style="display: flex; gap: 10px; align-items: center;">
                <a href="createChitUI.html" class="action-btn"><i class="fas fa-plus-circle"></i> Create Chit</a>
                <a href="createAdmin.jsp" class="action-btn"><i class="fas fa-user-shield"></i> Create Admin</a>
                <div class="profile-box">
                    <img src="images/profile.png" alt="Profile">
                    <span><%= user %></span>
                </div>
            </div>
        </div>

        <div class="cards">
            <div class="card">
                <h3>Total Chits 
                    <a href="editTotalChits.jsp" title="Edit">
                        <i class="fas fa-edit"></i>
                    </a>
                </h3>
                <p><%= totalChitsCount %> Active</p>
            </div>

            <div class="card">
                <h3>Total Members</h3>
                  <p><%= totalMembersCount %> Members</p>
            </div>

             <div class="card">
                <h3>Highest Chit</h3>
                <p><%= String.format("%.2f", highestChitAmount) %></p>
            </div>


        </div>

        <div class="footer">
            <p>© 2025 Chits Governance Framework | All Rights Reserved</p>
        </div>
    </div>

    <script>
        function toggleSidebar() {
            const sidebar = document.getElementById("sidebar");
            sidebar.classList.toggle("collapsed");
        }
    </script>
</body>
</html>
