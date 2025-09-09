<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.MongoClientSettings, com.mongodb.ServerAddress" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="jakarta.servlet.*, jakarta.servlet.http.*, java.io.*" %>
<%@ page session="true" %>

<%
    String email = request.getParameter("email");
    String newPassword = request.getParameter("newPassword");
    String confirmPassword = request.getParameter("confirmPassword");

    if (newPassword == null || confirmPassword == null || email == null) {
%>
        <h3>Invalid request. Please try again.</h3>
<%
    } else if (!newPassword.equals(confirmPassword)) {
%>
        <h3>Passwords do not match. Please try again.</h3>
        <a href="verifyOtp.jsp">Go Back</a>
<%
    } else {
        try {
            // Connect to MongoDB (localhost:27017, database: CMF2)
            MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
            MongoDatabase database = mongoClient.getDatabase("CMF2");
            MongoCollection<Document> collection = database.getCollection("userDetailsRegister");

            // Update password for the user with matching email
            Document query = new Document("Email", email);
            Document update = new Document("$set", new Document("Password", newPassword));
            collection.updateOne(query, update);

            mongoClient.close(); // Clean up

%>
            <h2>Password Reset Successful!</h2>
            <p>Your password has been updated. You can now <a href="index.html">login</a> with your new password.</p>
<%
        } catch (Exception e) {
            e.printStackTrace();
%>
            <h3>Error updating password. Please try again later.</h3>
<%
        }
    }
%>
