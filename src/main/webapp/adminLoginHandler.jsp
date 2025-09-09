<%@ page import="com.mongodb.client.*, com.mongodb.client.model.Filters" %>
<%@ page import="org.bson.Document" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = request.getParameter("adminName");
    String password = request.getParameter("adminId");

    if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
        out.println("<script>alert('Missing credentials!'); window.location='index.html';</script>");
        return;
    }

    try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {

        MongoDatabase database = mongoClient.getDatabase("CMF2");

        // 1. Hardcoded Manager Login
        if ("ManagerCmf".equals(username) && "Manage2025".equals(password)) {
            session.setAttribute("user", "ManagerCmf");
            response.sendRedirect("managerHomepage.jsp");
            return;
        }

        // 2. Admin Login (from MongoDB)
        MongoCollection<Document> adminCollection = database.getCollection("adminDetails");
        Document admin = adminCollection.find(Filters.and(
            Filters.eq("adminName", username),
            Filters.eq("adminId", password)  // Assuming adminId is the password
        )).first();

        if (admin != null) {
            session.setAttribute("user", admin.getString("adminName"));
            response.sendRedirect("adminHomepage.jsp");
            return;
        }

        // 3. Invalid Credentials
        out.println("<script>alert('Invalid username or password'); window.location='index.html';</script>");

    } catch (Exception e) {
        out.println("<script>alert('Database error: " + e.getMessage().replace("\"", "'") + "'); window.location='index.html';</script>");
    }
%>
