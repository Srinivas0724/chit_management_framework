<%@ page import="com.mongodb.client.*, org.bson.Document, com.mongodb.client.model.Filters" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String[] selectedUsers = request.getParameterValues("selectedUsers");
    int totalMembers = 0;

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase db = mongoClient.getDatabase("CMF2");

        MongoCollection<Document> chitCollection = db.getCollection("chitBase");

        // Get the chit document
        Document chitDoc = chitCollection.find(Filters.eq("chitId", chitId)).first();

        if (chitDoc != null) {
            totalMembers = chitDoc.getInteger("totalMembers", 0);

            // Get already selected users from the chit
            List<String> alreadySelected = (List<String>) chitDoc.getOrDefault("selectedUsers", new ArrayList<>());

            int remainingSlots = totalMembers - alreadySelected.size();

            // Backend safety check
            if (selectedUsers != null && selectedUsers.length > remainingSlots) {
%>
                <script>
                    alert("Error: You can only select <%= remainingSlots %> more user(s).");
                    window.history.back();
                </script>
<%
            } else {
                // Merge newly selected users with previously selected ones
                List<String> updatedSelectedUsers = new ArrayList<>(alreadySelected);
                if (selectedUsers != null) {
                    updatedSelectedUsers.addAll(Arrays.asList(selectedUsers));
                }

                // Update the document in MongoDB
                chitCollection.updateOne(
                    Filters.eq("chitId", chitId),
                    new Document("$set", new Document("selectedUsers", updatedSelectedUsers))
                );
%>
                <script>
                    alert("Users added successfully to Chit ID: <%= chitId %>");
                    window.location.href = "viewChits.jsp";
                </script>
<%
            }
        } else {
%>
            <script>
                alert("Chit ID not found.");
                window.location.href = "viewChits.jsp";
            </script>
<%
        }

        mongoClient.close();
    } catch (Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("An error occurred while saving users.");
            window.history.back();
        </script>
<%
    }
%>
