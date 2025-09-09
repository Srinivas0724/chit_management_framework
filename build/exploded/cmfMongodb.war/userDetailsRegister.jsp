<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page session="true" %>

<%
    String username = (String) session.getAttribute("user");
    if (username == null) {
        response.sendRedirect("loginPage.jsp");
        return;
    }

    // MongoDB connection setup
    String mongoUri = "mongodb://localhost:27017"; // replace with your Mongo URI
    MongoClient mongoClient = null;

    try {
        mongoClient = MongoClients.create(mongoUri);
        MongoDatabase database = mongoClient.getDatabase("chitDB"); // replace with your DB name
        MongoCollection<Document> usersCollection = database.getCollection("users"); // your users collection

        // Query for the user
        Document query = new Document("username", username);
        Document userDoc = usersCollection.find(query).first();

        if (userDoc != null) {
%>
            <h3>User Details</h3>
            <p><strong>Username:</strong> <%= userDoc.getString("username") %></p>
            <p><strong>Email:</strong> <%= userDoc.getString("email") %></p>
            <p><strong>Phone:</strong> <%= userDoc.getString("phone") %></p>
            <!-- Add more fields as per your document structure -->
<%
        } else {
%>
            <p>User not found in the database.</p>
<%
        }
    } catch (Exception e) {
        out.println("<p>Error connecting to MongoDB: " + e.getMessage() + "</p>");
    } finally {
        if (mongoClient != null) {
            mongoClient.close();
        }
    }
%>
