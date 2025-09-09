<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String mongoUri = "mongodb://localhost:27017"; // Change this if needed
    String dbName = "CMF2"; // Replace with your actual DB name
    List<Document> chitList = new ArrayList<>();
    int chitCount = 0;

    try (MongoClient mongoClient = MongoClients.create(mongoUri)) {
        MongoDatabase db = mongoClient.getDatabase(dbName);
        MongoCollection<Document> chitBase = db.getCollection("chitBase");

        chitCount = (int) chitBase.countDocuments();
        chitList = chitBase.find().into(new ArrayList<>());
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Chits</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(120deg, #f6f9fc, #e0eafc);
            padding: 40px;
            margin: 0;
        }

        .main-container {
            max-width: 900px;
            margin: auto;
        }

        .summary-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            margin-bottom: 30px;
        }

        .summary-card h2 {
            color: #333;
        }

        .chit-count {
            font-size: 48px;
            font-weight: bold;
            margin: 20px 0;
            color: #007bff;
        }

        .chit-list {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }

        .chit-card {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
            position: relative;
        }

        .chit-card h3 {
            margin-top: 0;
            color: #007bff;
        }

        .chit-card p {
            margin: 8px 0;
            color: #444;
            font-size: 15px;
        }

        .edit-btn {
            display: inline-block;
            padding: 8px 14px;
            background-color: #ffc107;
            color: black;
            font-weight: bold;
            text-decoration: none;
            border-radius: 6px;
            margin-top: 10px;
            transition: background-color 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .edit-btn:hover {
            background-color: #e0a800;
        }

        .no-chits {
            text-align: center;
            font-size: 18px;
            color: #888;
            margin-top: 40px;
        }
    </style>
</head>
<body>

<div class="main-container">

    <div class="summary-card">
        <h2>Total Chits Created</h2>
        <div class="chit-count"><%= chitCount %></div>
        <div class="description">These are the chits currently stored in the system.</div>
    </div>

    <div class="chit-list">
        <% if (chitList.size() == 0) { %>
            <div class="no-chits">No chits found in the database.</div>
        <% } else {
            for (Document chit : chitList) {
                String chitId = chit.getObjectId("_id").toString();
                String chitName = chit.getString("chitName");
                Object amountObj = chit.get("totalAmount");
                Object membersObj = chit.get("totalMembers");
        %>
        <div class="chit-card">
            <h3><%= chitName != null ? chitName : "Unnamed Chit" %></h3>
            <p><strong>Chit ID:</strong> <%= chitId %></p>
            <p><strong>Amount:</strong> ₹<%= amountObj != null ? amountObj : "N/A" %></p>
            <p><strong>Members:</strong> <%= membersObj != null ? membersObj : "N/A" %></p>
            <form action="editChit.jsp" method="get">
                <input type="hidden" name="chitId" value="<%= chitId %>">
                <button type="submit" class="edit-btn">Edit</button>
            </form>
        </div>
        <% } } %>
    </div>

</div>

</body>
</html>
