<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.io.*, javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="com.mongodb.MongoClient, com.mongodb.MongoClientURI" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String month = request.getParameter("month");
    String balanceAmountStr = request.getParameter("balanceAmount");

    if (chitId != null && month != null && balanceAmountStr != null 
        && !chitId.isEmpty() && !month.isEmpty() && !balanceAmountStr.isEmpty()) {
        try {
            double balanceAmount = Double.parseDouble(balanceAmountStr);

            MongoClientURI uri = new MongoClientURI("mongodb://localhost:27017"); // your MongoDB URI
            MongoClient mongoClient = new MongoClient(uri);
            MongoDatabase database = mongoClient.getDatabase("yourDatabaseName"); // <-- replace with your DB name
            MongoCollection<Document> collection = database.getCollection("balanceRecords");

            Document balanceDoc = new Document("chitId", chitId)
                                    .append("month", month)
                                    .append("balanceAmount", balanceAmount);

            collection.insertOne(balanceDoc);

            mongoClient.close();

            out.println("<script>alert('Balance Saved Successfully!'); window.location.href='adminBiddingRoom.jsp?chitId=" + chitId + "';</script>");
        } catch (Exception e) {
            out.println("<script>alert('Error: " + e.getMessage() + "'); window.history.back();</script>");
        }
    } else {
        out.println("<script>alert('All fields are required!'); window.history.back();</script>");
    }
%>
