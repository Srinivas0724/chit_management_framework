<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Dashboard - Chits Governance</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        *
           

        body {
            background-image: url('Bg_image/CMF_bg_image.png');
            background-repeat: no-repeat;
            background-position: center center;
            background-size: cover;
            background-color: #f5f7fa; /* fallback color */
            min-height: 100vh;
            display: flex;
        }

        .sidebar {
            width: 250px;
            background: #2C3E50;
            color: white;
            padding-top: 20px;
            position: fixed;
            height: 100vh;
            transition: width 0.3s;
            overflow: hidden;
        }

        .sidebar.collapsed {
            width: 70px;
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
            text-align: left;
            display: flex;
            align-items: center;
            justify-content: start;
            padding-left: 20px;
        }

        .sidebar ul li i {
            margin-right: 10px;
            min-width: 20px;
        }

        .sidebar ul li a {
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
            width: 100%;
        }

        .sidebar ul li a:hover {
            background: #1ABC9C;
            border-radius: 25px;
            padding: 10px;
        }

        .sidebar-toggle {
            position: absolute;
            top: 10px;
            right: -20px;
            background: #1ABC9C;
            color: white;
            padding: 8px 10px;
            cursor: pointer;
            border-radius: 50%;
            font-weight: bold;
        }

        .main-content {
            margin-left: 250px;
            padding: 20px;
            flex: 1;
            transition: margin-left 0.3s;
            display: flex;
            flex-direction: column;
        }

        .sidebar.collapsed ~ .main-content {
            margin-left: 70px;
        }

        .top-bar {
            background: #34495E;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .profile-box {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 12px;
            background: #1ABC9C;
            border-radius: 30px;
        }

        .profile-box img {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            border: 2px solid white;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .card {
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            transition: transform 0.2s ease-in-out;
        }

        .card:hover {
            transform: translateY(-4px);
        }

        .card h3 {
            color: #2C3E50;
            margin-bottom: 10px;
        }

        .card p {
            font-size: 18px;
            font-weight: bold;
            color: #1ABC9C;
        }

        .footer {
            text-align: center;
            padding: 16px;
            background: #2C3E50;
            color: white;
            margin-top: 40px;
            border-radius: 8px;
        }

        .blurred-image {
            position: absolute;
            right: 40px;
            top: 150px;
            width: 300px;
            height: 300px;
            filter: blur(3px);
            opacity: 0.2;
            z-index: 0;
            border-radius: 12px;
        }

        .create-button {
            background: #1ABC9C;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        @media (max-width: 768px) {
            .sidebar {
                position: fixed;
                z-index: 1000;
                height: 100%;
            }

            .main-content {
                margin-left: 0;
                width: 100%;
            }

            .sidebar.collapsed ~ .main-content {
                margin-left: 0;
            }

            .top-bar {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
<%@ page import="org.bson.Document" %>
<%@ page import="com.mongodb.client.MongoCollection" %>
<%@ page import="com.mongodb.client.MongoClients" %>
<%@ page import="com.mongodb.client.MongoDatabase" %>
<%@ page import="com.mongodb.client.MongoClient" %>
<%@ page session="true" %>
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

<div class="sidebar">
    <h2>User Panel</h2>
    <div class="sidebar-toggle" onclick="toggleSidebar()">&#9776;</div>
    <ul>
        <li><a href="homePage.jsp"><i class="fas fa-home"></i> <span>Home</span></a></li>
        <li><a href="myChits.jsp"><i class="fas fa-info-circle"></i> <span>My Chits</span></a></li>
        <li><a href="chatBox.jsp"><i class="fas fa-comments"></i> <span>Bidding Box</span></a></li>
        <li><a href="transaction.jsp"><i class="fas fa-wallet"></i> <span>My Transactions</span></a></li>
        <li><a href="settings.jsp"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
        <li><a href="logOut.jsp"><i class="fas fa-sign-out-alt"></i> <span>Logout</span></a></li>
    </ul>
</div>

<div class="main-content">
    <div class="top-bar">
        <h2>Welcome, <%= user %></h2>
        <div class="profile-box">
            <img src="images/profile.png" alt="User Profile">
        </div>
    </div>

    <div class="blurred-image"></div>

    <div class="cards">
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
        const sidebar = document.querySelector('.sidebar');
        const mainContent = document.querySelector('.main-content');
        sidebar.classList.toggle('collapsed');
        mainContent.classList.toggle('collapsed');
    }
</script>
</body>
</html>
