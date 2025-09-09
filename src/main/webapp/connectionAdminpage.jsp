<%@ page import="java.util.Random" %>
<%@ page import="com.mongodb.client.*" %>
<%@ page import="org.bson.Document" %>
<%@ page import="com.mongodb.MongoClientSettings" %>
<%@ page import="com.mongodb.ServerAddress" %>
<%@ page import="java.util.Arrays" %>

<%
    String adminID = request.getParameter("AdminID");
    String adminName = request.getParameter("AdminName");
    String email = request.getParameter("email");
    String panCard = request.getParameter("Pancard");
    String phone = request.getParameter("phone");
    String aadhaar = request.getParameter("aadhaar");
String password=null;
    
    String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder password1 = new StringBuilder();
        Random rnd = new Random();
        for (int i = 0; i < 6; i++) {
            password1.append(chars.charAt(rnd.nextInt(chars.length())));
    
    }
    
    password=password1.toString();

    try {
        // Connect to MongoDB
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase database = mongoClient.getDatabase("CMF2");

        // Create or access new collection named "adminUsers"
        MongoCollection<Document> collection = database.getCollection("adminUsers");

        // Prepare document
        Document doc = new Document("AdminID", adminID)
                        .append("AdminName", adminName)
                        .append("Email", email)
                        .append("PANCard", panCard)
                        .append("Phone", phone)
                        .append("Aadhaar", aadhaar)
                        .append("Password", password);

        // Insert document
        collection.insertOne(doc);

        // Redirect after success
        response.sendRedirect("login.jsp");
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
