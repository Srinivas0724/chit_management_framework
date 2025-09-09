<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="org.bson.conversions.Bson" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%    String user = (String) session.getAttribute("user");

    String message = request.getParameter("message");
    String Email = request.getParameter("Email");
    String chitId = request.getParameter("chitId");

    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");

    MongoCollection<Document> userDetailsRegister = db.getCollection("userDetailsRegister");
    MongoCollection<Document> chatMessages = db.getCollection("chatMessages");

    // Fetch firstName using email
    Document userDoc = userDetailsRegister.find(Filters.eq("Email", Email)).first();
    String FirstName = (userDoc != null) ? userDoc.getString("FirstName") : user;

    // Insert chat message
    Document newMessage = new Document("chitId", chitId)
            .append("userEmail", Email)
            .append("FirstName", FirstName)
            .append("message", message)
            .append("timestamp", new Date());

    chatMessages.insertOne(newMessage);

    mongoClient.close();
%>
