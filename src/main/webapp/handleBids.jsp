<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String email = request.getParameter("email");
    String bidAmount = request.getParameter("bidAmount");

    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");

    if (!"leave".equals(bidAmount)) {
        MongoCollection<Document> chatMessages = db.getCollection("chatMessages");

        Document newMsg = new Document("chitId", chitId)
            .append("userEmail", email)
            .append("message", bidAmount)
            .append("timestamp", new Date());

        chatMessages.insertOne(newMsg);
    }

    mongoClient.close();

    response.sendRedirect("userBidding.jsp?chitId=" + chitId + "&email=" + email);
%>
