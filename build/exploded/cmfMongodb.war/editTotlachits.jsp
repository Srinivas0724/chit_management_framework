<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Updates" %>
<%@ page import="static com.mongodb.client.model.Filters.eq" %>
<%@ page session="true" %>

<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("loginPage.jsp");
        return;
    }

    String message = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String newTotalChits = request.getParameter("totalChits");

        try {
            MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
            MongoDatabase db = mongoClient.getDatabase("CMF2");
            MongoCollection<Document> statsCollection = db.getCollection("dashboardStats");

            // Update or insert the document (you can use any identifier here)
            Document existingDoc = statsCollection.find(eq("type", "main")).first();

            if (existingDoc != null) {
                statsCollection.updateOne(eq("type", "main"), Updates.set("totalChits", Integer.parseInt(newTotalChits)));
            } else {
                Document newDoc = new Document("type", "main").append("totalChits", Integer.parseInt(newTotalChits));
                statsCollection.insertOne(newDoc);
            }

            mongoClient.close();
            message = "? Total Chits updated successfully!";

        } catch (Exception e) {
            message = "? Error updating chits: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Total Chits</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .form-box {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
        }
        h2 {
            text-align: center;
            color: #1ABC9C;
        }
        input[type="number"] {
            width: 100%;
            padding: 12px;
            margin-top: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        button {
            margin-top: 15px;
            width: 100%;
            padding: 12px;
            background: #1ABC9C;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }
        button:hover {
            background: #16A085;
        }
        .message {
            text-align: center;
            margin-top: 15px;
            color: green;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="form-box">
    <h2>Edit Total Chits</h2>
    <form method="post">
        <label for="totalChits">Enter New Total Chits:</label>
        <input type="number" name="totalChits" id="totalChits" required>
        <button type="submit">Update</button>
    </form>

    <% if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>
</div>

</body>
</html>
