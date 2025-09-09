<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="org.bson.conversions.Bson" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");

    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");

    MongoCollection<Document> chatMessages = db.getCollection("chatMessages");

    FindIterable<Document> messages = chatMessages.find(Filters.eq("chitId", chitId)).sort(new Document("timestamp", 1));
    SimpleDateFormat sdf = new SimpleDateFormat("hh:mm a");

    for (Document msg : messages) {
        String FirstName = msg.getString("FirstName");
        String messageText = msg.getString("message");
        Date timestamp = msg.getDate("timestamp");

        String timeFormatted = (timestamp != null) ? sdf.format(timestamp) : "";

        // Customize message style
%>
        <div class="message user">
            <strong><%= FirstName %></strong>: <%= messageText %><br/>
            <small><%= timeFormatted %></small>
        </div>
<%
    }

    mongoClient.close();
%>
