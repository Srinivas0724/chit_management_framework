<%@ page import="com.mongodb.client.*, org.bson.*, org.bson.types.ObjectId" %>
<%@ page import="java.io.*" %>
<%@ page import="org.bson.Document" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String mongoUri = "mongodb://localhost:27017";
    String dbName = "CMF2"; // <-- change to your DB name
    MongoClient mongoClient = MongoClients.create(mongoUri);
    MongoDatabase database = mongoClient.getDatabase(dbName);
    MongoCollection<Document> chitCollection = database.getCollection("chitBase");

    String chitId = request.getParameter("chitId");
    String message = "";
    Document chit = null;

    if (request.getMethod().equalsIgnoreCase("POST")) {
        // Form submitted - update chit
        chitId = request.getParameter("chitId");
        String chitName = request.getParameter("chitName");
        String totalAmount = request.getParameter("totalAmount");
        String totalMembers = request.getParameter("totalMembers");

        try {
            ObjectId objId = new ObjectId(chitId);
            Document updateDoc = new Document("$set", new Document("chitName", chitName)
                    .append("totalAmount", Integer.parseInt(totalAmount))
                    .append("totalMembers", Integer.parseInt(totalMembers)));
            chitCollection.updateOne(new Document("_id", objId), updateDoc);
            message = "Chit updated successfully!";
        } catch (Exception e) {
            message = "Error updating chit: " + e.getMessage();
        }
    }

    // Load chit data
    if (chitId != null) {
        try {
            chit = chitCollection.find(new Document("_id", new ObjectId(chitId))).first();
        } catch (Exception e) {
            message = "Invalid chit ID.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Chit</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f1f4f9;
            padding: 50px;
        }

        .container {
            max-width: 500px;
            background: white;
            margin: auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #007bff;
        }

        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        button {
            background-color: #007bff;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
        }

        button:hover {
            background-color: #0056b3;
        }

        .message {
            text-align: center;
            color: green;
            margin-bottom: 20px;
        }

        .error {
            color: red;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Edit Chit</h2>

    <% if (!message.isEmpty()) { %>
        <div class="<%= message.contains("Error") ? "error" : "message" %>">
            <%= message %>
        </div>
    <% } %>

    <% if (chit != null) { %>
    <form method="post" action="editChit.jsp">
        <input type="hidden" name="chitId" value="<%= chitId %>">
        <label>Chit Name</label>
        <input type="text" name="chitName" value="<%= chit.getString("chitName") %>" required>

        <label>Total Amount</label>
        <input type="number" name="totalAmount" value="<%= chit.get("totalAmount") != null ? chit.get("totalAmount") : "" %>" required>

        <label>Total Members</label>
        <input type="number" name="totalMembers" value="<%= chit.get("totalMembers") != null ? chit.get("totalMembers") : "" %>" required>

        <button type="submit">Update Chit</button>
    </form>
    <% } else { %>
        <p class="error">Chit not found.</p>
    <% } %>
</div>

</body>
</html>
