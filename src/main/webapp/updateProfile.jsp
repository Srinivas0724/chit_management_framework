<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Updates" %>
<%@ page import="static com.mongodb.client.model.Filters.eq" %>
<%@ page session="true" %>

<%
    String userEmail = (String) session.getAttribute("user"); // This is the username/email
    String newEmail = request.getParameter("email");
    String newPhone = request.getParameter("phone");

    if (userEmail == null) {
        response.sendRedirect("loginPage.jsp");
        return;
    }

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase database = mongoClient.getDatabase("CMF2");
        MongoCollection<Document> collection = database.getCollection("userDetailsRegister");

        // Update the user's Email and Phone
        collection.updateOne(eq("username", userEmail),
            Updates.combine(
                Updates.set("Email", newEmail),
                Updates.set("Phone", newPhone)
            )
        );

        // Also update session with new email if username/email changed
        session.setAttribute("user", newEmail);

        mongoClient.close();
%>
        <script>
            alert("? Profile updated successfully!");
            window.location.href = "homePage.jsp"; // Redirect back to home
        </script>
<%
    } catch (Exception e) {
        out.println("<p style='color:red;'>?? Error updating profile: " + e.getMessage() + "</p>");
    }
%>
