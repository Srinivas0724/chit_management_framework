<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String adminId = request.getParameter("adminId");
    String managerPass = request.getParameter("managerPass");

    String correctManagerPassword = "Manage2025"; // you can later check from MongoDB

    if (managerPass != null && managerPass.equals(correctManagerPassword)) {
        try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {
            MongoDatabase db = mongoClient.getDatabase("CMF2");
            MongoCollection<Document> collection = db.getCollection("adminDetails");

            collection.deleteOne(Filters.eq("adminId", adminId));
%>
            <script>
                alert('Admin deleted successfully.');
                window.location = 'detailDispay.jsp';
            </script>
<%
        } catch (Exception e) {
%>
            <script>
                alert('Error: <%= e.getMessage() %>');
                window.location = 'detailDispay.jsp';
            </script>
<%
        }
    } else {
%>
        <script>
            alert('Incorrect Manager Password. Delete denied.');
            window.location = 'detailDispay.jsp';
        </script>
<%
    }
%>
