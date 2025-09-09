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
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Dashboard - Chits Governance</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            display: flex;
            height: 100vh;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            color: #333;
        }

        .sidebar {
            width: 250px;
            background: #2C3E50;
            color: white;
            padding-top: 20px;
            position: fixed;
            height: 100vh;
            transition: width 0.3s;
        }

        .sidebar.collapsed {
            width: 60px;
        }

        .sidebar h2 {
            text-align: center;
            font-size: 20px;
            margin-bottom: 20px;
            transition: opacity 0.3s;
        }

        .sidebar.collapsed h2 {
            opacity: 0;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
        }

        .sidebar ul li {
            padding: 15px;
            text-align: center;
        }

        .sidebar ul li a {
            color: white;
            text-decoration: none;
            display: block;
        }

        .sidebar ul li a:hover {
            background: #1ABC9C;
            border-radius: 20px;
        }

        .sidebar-toggle {
            position: absolute;
            top: 15px;
            right: -15px;
            background: #1ABC9C;
            color: white;
            padding: 8px 10px;
            cursor: pointer;
            border-radius: 50%;
            font-weight: bold;
            z-index: 1000;
        }

        .main-content {
            margin-left: 250px;
            padding: 20px;
            width: calc(100% - 250px);
            transition: all 0.3s;
        }

        .sidebar.collapsed~.main-content {
            margin-left: 60px;
            width: calc(100% - 60px);
        }

        .top-bar {
            background: #34495E;
            color: white;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 8px;
        }

        .profile-box {
            background: #1ABC9C;
            padding: 8px 12px;
            border-radius: 6px;
            color: white;
            display: flex;
            align-items: center;
        }

        .profile-box img {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            margin-right: 10px;
        }

        .dashboard-main {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 20px;
        }

        .cards-section {
            flex: 1;
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }

        .card {
            background: #ECF0F1;
            padding: 20px;
            flex: 1 1 calc(30% - 20px);
            min-width: 250px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            text-align: center;
            border: 2px solid #2C3E50;
        }

        .card h3 {
            font-size: 18px;
            margin-bottom: 10px;
        }

        .card p {
            font-size: 16px;
            color: #333;
        }

        .footer {
            text-align: center;
            padding: 15px;
            background: #2C3E50;
            color: white;
            position: fixed;
            bottom: 0;
            width: 100%;
            z-index: 999;
        }

        @media (max-width: 1024px) {
            .main-content {
                margin-left: 60px;
                width: calc(100% - 60px);
            }
        }

        @media (max-width: 768px) {
            .card {
                flex: 1 1 100%;
            }

            .top-bar {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .dashboard-main {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>
    <div class="sidebar">
        <h2>Dashboard</h2>
        <div class="sidebar-toggle" onclick="toggleSidebar()">&#9776;</div>
        <ul>
            <li><a href="adminHomepage.jsp"><i class="fas fa-home"></i> Home</a></li>
            <li><a href="myChits_2.jsp"><i class="fas fa-layer-group"></i> Manage Chits</a></li>
            <li><a href="transaction.jsp"><i class="fas fa-rupee-sign"></i> Transactions</a></li>
            <li><a href="adminchatBox.jsp"><i class="fas fa-comments"></i> Chat Box</a></li>
            <li><a href="viewChits.jsp"><i class="fas fa-eye"></i> Bidding Display</a></li>
            <li><a href="detailDispay.jsp"><i class="fas fa-users-cog"></i> View Details</a></li>
            <li><a href="settings.jsp"><i class="fas fa-cog"></i> Settings</a></li>
            <li><a href="logOut.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="top-bar">
            <h2>Welcome, <%= user %></h2>
            <div style="display: flex; align-items: center; gap: 15px;">
                <a href="createChit.jsp" style="
                    background: #1ABC9C;
                    color: white;
                    padding: 10px 16px;
                    border-radius: 6px;
                    text-decoration: none;
                    font-weight: bold;
                ">+ Create Chit</a>

                <div class="profile-box">
                    <img src="images/profile.png" alt="User Profile" />
                    <span><%= user %></span>
                </div>
            </div>
        </div>

        <div class="dashboard-main">
            <div class="card">
                <h3>Total Chits
                    <a href="myChits_2.jsp" title="Manage Chits" style="float: right; color: #1ABC9C;">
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
            const sidebar = document.querySelector(".sidebar");
            sidebar.classList.toggle("collapsed");
        }
    </script>
</body>

</html>
