<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Updates" %>
<%@ page import="static com.mongodb.client.model.Filters.eq" %>
<%@ page session="true" %>

<%
    String username = (String) session.getAttribute("user");
    String oldPassword = request.getParameter("oldPassword");
    String newPassword = request.getParameter("newPassword");
    String confirmPassword = request.getParameter("confirmPassword");

    if (username == null) {
        response.sendRedirect("loginPage.jsp");
        return;
    }

    if (!newPassword.equals(confirmPassword)) {
%>
        <script>
            alert("? New password and confirm password do not match.");
            window.history.back();
        </script>
<%
        return;
    }

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase db = mongoClient.getDatabase("CMF2");

        boolean passwordChanged = false;

        if ("ManagerCmf".equals(username)) {
            // Manager: check old password hardcoded
            if ("Manage2025".equals(oldPassword)) {
%>
                <script>
                    alert("? Manager password updated (mock only). [In practice, manager credentials are hardcoded]");
                    window.location.href = "managerHomepage.jsp";
                </script>
<%
                passwordChanged = true; // simulation only
            } else {
%>
                <script>
                    alert("? Incorrect current password for Manager.");
                    window.history.back();
                </script>
<%
                return;
            }
        } else {
            // Check in user collection first
            MongoCollection<Document> userCollection = db.getCollection("userDetailsRegister");
            Document userDoc = userCollection.find(eq("username", username)).first();

            if (userDoc != null && oldPassword.equals(userDoc.getString("password"))) {
                userCollection.updateOne(eq("username", username), Updates.set("password", newPassword));
                passwordChanged = true;
                mongoClient.close();
%>
                <script>
                    alert("? Password updated successfully!");
                    window.location.href = "homePage.jsp";
                </script>
<%
            } else {
                // Try admin collection
                MongoCollection<Document> adminCollection = db.getCollection("adminDetails");
                Document adminDoc = adminCollection.find(eq("AdminName", username)).first();

                if (adminDoc != null && oldPassword.equals(adminDoc.getString("AdminId"))) {
                    adminCollection.updateOne(eq("AdminName", username), Updates.set("AdminId", newPassword));
                    passwordChanged = true;
                    mongoClient.close();
%>
                    <script>
                        alert("? Admin password updated successfully!");
                        window.location.href = "adminHome.jsp";
                    </script>
<%
                }
            }
        }

        if (!passwordChanged) {
%>
            <script>
                alert("? Incorrect old password. Please try again.");
                window.history.back();
            </script>
<%
        }

    } catch (Exception e) {
        out.println("<p style='color:red;'>?? Error: " + e.getMessage() + "</p>");
    }
%>
