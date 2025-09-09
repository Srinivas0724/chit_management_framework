<%@ page import="com.mongodb.client.*, com.mongodb.MongoClientSettings, com.mongodb.ServerAddress, org.bson.Document" %>
<%@ page import="org.bson.conversions.Bson" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase database = mongoClient.getDatabase("CMF2"); // << Replace with your DB name
        MongoCollection<Document> collection = database.getCollection("chatMessages");

        // Build a filter to delete only messages with this chitId
        Bson filter = new Document("chitId", chitId);

        collection.deleteMany(filter);

        mongoClient.close();
        out.print("success"); // Important: send "success" so JS can know
    } catch (Exception e) {
        out.print("error: " + e.getMessage()); // if error
    }
%>
