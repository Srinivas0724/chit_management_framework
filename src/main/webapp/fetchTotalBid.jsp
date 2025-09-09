<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="org.bson.conversions.Bson" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");

    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");

    MongoCollection<Document> chatMessages = db.getCollection("chatMessages");

    double totalBid = 0;

    FindIterable<Document> messages = chatMessages.find(Filters.eq("chitId", chitId));
    for (Document msg : messages) {
        String text = msg.getString("message");

        try {
            if (text.startsWith("₹")) {
                String amountText = text.replace("₹", "").trim();
                totalBid += Double.parseDouble(amountText);
            }
        } catch (Exception e) {
            // Ignore non-bid messages
        }
    }

    mongoClient.close();
    out.print((int)totalBid);
%>
