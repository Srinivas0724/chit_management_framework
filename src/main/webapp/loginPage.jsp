<%@ page import="com.mongodb.client.*, com.mongodb.client.model.Filters" %>
<%@ page import="org.bson.Document" %>
<%@ page import="java.io.*" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if (username == null || password == null) {
        out.println("<script>alert('Missing credentials!'); window.location='index.html';</script>");
        return;
    }

    try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {

        MongoDatabase database = mongoClient.getDatabase("CMF2");

        // User Login only
        MongoCollection<Document> userCollection = database.getCollection("userDetailsRegister");
        Document user = userCollection.find(Filters.and(
            Filters.eq("username", username),
            Filters.eq("password", password)
        )).first();

        if (user != null) {
            session.setAttribute("user", user.getString("FirstName"));
            response.sendRedirect("homePage.jsp");
        } else {
            out.println("<script>alert('Invalid username or password'); window.location='index.html';</script>");
        }

    } catch (Exception e) {
        out.println("<script>alert('Database error: " + e.getMessage() + "'); window.location='index.html';</script>");
    }
%>
