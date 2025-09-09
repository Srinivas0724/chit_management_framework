<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = request.getParameter("username");
    String managerPass = request.getParameter("managerPass");

    String correctPassword = "Manage2025"; // Set your manager password here

    if (username != null && managerPass != null) {
        if (managerPass.equals(correctPassword)) {
            try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {
                MongoDatabase db = mongoClient.getDatabase("CMF2");
                MongoCollection<Document> collection = db.getCollection("userDetailsRegister");

                collection.deleteOne(Filters.eq("username", username));
%>
                <script>alert('User deleted successfully.'); window.location='detailDispay.jsp';</script>
<%
            } catch (Exception e) {
%>
                <script>alert('Error deleting user: <%= e.getMessage() %>');</script>
<%
            }
        } else {
%>
            <script>alert('Incorrect Manager Password. Deletion denied.'); window.location='detailDispay.jsp';</script>
<%
        }
    } else {
%>
        <script>alert('Missing username or password.'); window.location='detailDispay.jsp';</script>
<%
    }
%>
