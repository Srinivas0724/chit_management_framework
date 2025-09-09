<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.io.*, javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="com.mongodb.MongoClient, com.mongodb.MongoClientURI" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Check if it's a POST request
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String chitId = request.getParameter("chitId");
        String month = request.getParameter("month");
        String balanceAmountStr = request.getParameter("balanceAmount");

        if (chitId != null && month != null && balanceAmountStr != null && !chitId.isEmpty() && !month.isEmpty() && !balanceAmountStr.isEmpty()) {
            try {
                double balanceAmount = Double.parseDouble(balanceAmountStr);

                // Connect to MongoDB
                MongoClientURI uri = new MongoClientURI("mongodb://localhost:27017"); // change if needed
                MongoClient mongoClient = new MongoClient(uri);
                MongoDatabase database = mongoClient.getDatabase("yourDatabaseName"); // <-- change this
                MongoCollection<Document> collection = database.getCollection("balanceRecords"); // <-- change this if needed

                // Create document
                Document balanceRecord = new Document("chitId", chitId)
                                            .append("month", month)
                                            .append("balanceAmount", balanceAmount);

                // Insert into collection
                collection.insertOne(balanceRecord);

                out.println("<script>alert('Balance saved successfully!'); window.location.href='saveBalance.jsp';</script>");

                mongoClient.close();
            } catch (Exception e) {
                out.println("<script>alert('Error: " + e.getMessage() + "'); window.history.back();</script>");
            }
        } else {
            out.println("<script>alert('Please fill all fields!'); window.history.back();</script>");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Save Balance Amount</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f8fb;
            margin: 0;
            padding: 20px;
        }
        .form-container {
            max-width: 500px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
        }
        .form-container h2 {
            text-align: center;
            color: #1ABC9C;
            margin-bottom: 20px;
        }
        form input, form select {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
        }
        form button {
            width: 100%;
            margin-top: 20px;
            background: #1ABC9C;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }
        form button:hover {
            background: #159C87;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Save Balance Amount</h2>

    <form method="post" action="">
        <label for="chitId">Chit ID:</label>
        <input type="text" id="chitId" name="chitId" placeholder="Enter Chit ID" required>

        <label for="month">Month:</label>
        <input type="text" id="month" name="month" placeholder="e.g., April 2025" required>

        <label for="balanceAmount">Balance Amount (₹):</label>
        <input type="number" id="balanceAmount" name="balanceAmount" step="0.01" placeholder="Enter Balance Amount" required>

        <button type="submit">Save Balance</button>
    </form>
</div>

</body>
</html>
