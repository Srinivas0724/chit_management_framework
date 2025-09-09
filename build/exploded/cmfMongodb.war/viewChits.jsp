<%@ page import="com.mongodb.client.*, org.bson.Document, com.mongodb.client.model.Sorts" %>
<%@ page import="org.bson.conversions.Bson" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");
    MongoCollection<Document> chitBaseCollection = db.getCollection("chitBase");
    FindIterable<Document> chits = chitBaseCollection.find().sort(Sorts.descending("createdAt"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Chits</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            background-color: #f5f7fa;
            font-family: 'Segoe UI', sans-serif;
            padding: 40px;
        }

        h1 {
            text-align: center;
            color: #1abc9c;
            margin-bottom: 40px;
            font-weight: bold;
        }

        .card {
            box-shadow: 0 4px 16px rgba(0,0,0,0.1);
            border: none;
            margin-bottom: 30px;
            border-radius: 10px;
        }

        .card-body h5 {
            font-weight: bold;
            color: #2c3e50;
        }

        .chit-info p {
            margin: 0;
            font-size: 14px;
        }

        .select-btn {
            background-color: #3498db;
            color: white;
            padding: 8px 14px;
            border-radius: 5px;
            font-weight: 500;
            text-decoration: none;
            transition: 0.3s;
        }

        .select-btn:hover {
            background-color: #2980b9;
        }

        @media (max-width: 576px) {
            .chit-info p {
                font-size: 13px;
            }
        }
    </style>
</head>
<body>

    <div class="container">
        <h1>Chit List</h1>
        <div class="row">
            <%
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                for (Document chit : chits) {
                    String chitId = chit.getString("chitId");
                    String adminAssigned = chit.getString("adminAssigned");
                    double totalAmount = chit.getDouble("totalAmount");
                    int totalMembers = chit.getInteger("totalMembers");
                    Date durationFrom = chit.getDate("durationFrom");
                    Date durationTo = chit.getDate("durationTo");
                    Date createdAt = chit.getDate("createdAt");
            %>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Chit ID: <%= chitId %></h5>
                        <div class="chit-info mb-3">
                            <p><strong>Admin Assigned:</strong> <%= adminAssigned %></p>
                            <p><strong>Total Amount:</strong> ₹<%= totalAmount %></p>
                            <p><strong>Total Members:</strong> <%= totalMembers %></p>
                            <p><strong>Duration:</strong> <%= sdf.format(durationFrom) %> to <%= sdf.format(durationTo) %></p>
                            <p><strong>Created At:</strong> <%= sdf.format(createdAt) %></p>
                        </div>
                        <a class="select-btn" href="addUser.jsp?chitId=<%= chitId %>">Select</a>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>

</body>
</html>
