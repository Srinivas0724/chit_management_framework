<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    List<Document> chitList = new ArrayList<>();

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase db = mongoClient.getDatabase("CMF2");
        MongoCollection<Document> chitBase = db.getCollection("chitBase");

        chitList = chitBase.find().into(new ArrayList<>());
        mongoClient.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Chits (Admin/User View)</title>
    <style>
        body {
           font-family: 'Segoe UI', sans-serif;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center fixed,#f4f8fb;
            background-size: cover;
            padding: 40px;
            margin: 0;
        }

        .container {
            max-width: 700px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #1ABC9C;
        }

        .chit-box {
            border: 1px solid #ccc;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            background-color: #fdfdfd;
        }

        .chit-box p {
            margin: 5px 0;
        }

        .join-btn {
            margin-top: 10px;
            background-color: #1ABC9C;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .join-btn:hover {
            background-color: #159C87;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>All Available Chits</h2>

    <% if (!chitList.isEmpty()) {
        for (Document chit : chitList) {
            String chitId = chit.getString("chitId");
            String adminAssigned = chit.getString("adminAssigned");
            Double totalAmount = chit.getDouble("totalAmount");
            Integer totalMembers = chit.getInteger("totalMembers");
    %>
        <div class="chit-box">
            <p><strong>Chit ID:</strong> <%= chitId %></p>
            <p><strong>Admin Assigned:</strong> <%= adminAssigned %></p>
            <p><strong>Total Amount:</strong> ₹<%= totalAmount %></p>
            <p><strong>Total Members:</strong> <%= totalMembers %></p>

            <form method="get" action="adminbiddingRom.jsp">
                <input type="hidden" name="chitId" value="<%= chitId %>">
                <!-- Optional: If you have userEmail in session or request -->
                <%-- <input type="hidden" name="email" value="<%= userEmail %>"> --%>
                <button type="submit" class="join-btn">Join Bid</button>
            </form>
        </div>
    <%  }
    } else { %>
        <p>No chits available in the database.</p>
    <% } %>
</div>

</body>
</html>
