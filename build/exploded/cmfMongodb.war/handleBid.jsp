<%@page import="com.mongodb.client.model.Filters"%>
<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String userEmail = request.getParameter("Email");
    String bidAmount = request.getParameter("bidAmount");

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase db = mongoClient.getDatabase("CMF2");

        MongoCollection<Document> chitBase = db.getCollection("chitBase");
        MongoCollection<Document> chatMessages = db.getCollection("chatMessages");

        // Store bid in chitBase
        if (bidAmount != null && !bidAmount.equals("leave")) {
            Document bid = new Document("chitId", chitId)
                .append("userEmail", userEmail)
                .append("bidAmount", bidAmount)
                .append("timestamp", new Date());

            chitBase.updateOne(Filters.eq("chitId", chitId),
                new Document("$push", new Document("bids", bid)));
        }

        // Store chat message
        Document chatMessage = new Document("chitId", chitId)
            .append("userEmail", userEmail)
            .append("message", "Bid of ₹" + bidAmount + " placed.")
            .append("timestamp", new Date());

        chatMessages.insertOne(chatMessage);

        mongoClient.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    response.sendRedirect("chatBox.jsp?chitId=" + chitId + "&Email=" + userEmail);
%>
