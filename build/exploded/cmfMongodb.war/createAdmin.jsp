<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.MongoClientSettings" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>

<%
    String message = "";
    String error = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String adminId = request.getParameter("adminId");
        String adminName = request.getParameter("adminName");
        String email = request.getParameter("email");
        String panCard = request.getParameter("panCard");
        String phone = request.getParameter("phone");
        String aadhaar = request.getParameter("aadhaar");
        String managerName = request.getParameter("managerName");
        String managerPassword = request.getParameter("managerPassword");

        if ("ManagerCmf".equals(managerName) && "Manage2025".equals(managerPassword)) {
            try {
                MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
                MongoDatabase db = mongoClient.getDatabase("CMF2");
                MongoCollection<Document> collection = db.getCollection("adminDetails");

                Document doc = new Document("adminId", adminId)
                        .append("adminName", adminName)
                        .append("email", email)
                        .append("panCard", panCard)
                        .append("phone", phone)
                        .append("aadhaar", aadhaar)
                        .append("createdBy", managerName);

                collection.insertOne(doc);
                mongoClient.close();

                message = "? Admin registered successfully!";
            } catch (Exception e) {
                error = "? Error saving to MongoDB: " + e.getMessage();
            }
        } else {
            error = "?? Invalid manager credentials!";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Create Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .form-container {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 800px;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h3 class="text-center text-primary mb-4">Create Admin</h3>

    <% if (!message.isEmpty()) { %>
        <div class="alert alert-success text-center"><%= message %></div>
    <% } %>
    <% if (!error.isEmpty()) { %>
        <div class="alert alert-danger text-center"><%= error %></div>
    <% } %>

    <form method="post" novalidate>
        <div class="row">
            <div class="col-md-6">
                <div class="mb-3">
                    <label for="adminId" class="form-label">Admin ID</label>
                    <input type="text" class="form-control" name="adminId" id="adminId" required>
                </div>

                <div class="mb-3">
                    <label for="adminName" class="form-label">Admin Name</label>
                    <input type="text" class="form-control" name="adminName" id="adminName" required>
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">Email address</label>
                    <input type="email" class="form-control" name="email" id="email" required>
                </div>

                <div class="mb-3">
                    <label for="panCard" class="form-label">PAN Card</label>
                    <input type="text" class="form-control" name="panCard" id="panCard" pattern="[A-Z]{5}[0-9]{4}[A-Z]{1}" required placeholder="ABCDE1234F">
                </div>
            </div>

            <div class="col-md-6">
                <div class="mb-3">
                    <label for="phone" class="form-label">Phone Number</label>
                    <input type="tel" class="form-control" name="phone" id="phone" pattern="[0-9]{10}" required>
                </div>

                <div class="mb-3">
                    <label for="aadhaar" class="form-label">Aadhaar Number</label>
                    <input type="text" class="form-control" name="aadhaar" id="aadhaar" pattern="[0-9]{12}" required>
                </div>

                <div class="mb-3">
                    <label for="managerName" class="form-label">Manager Username</label>
                    <input type="text" class="form-control" name="managerName" id="managerName" required>
                </div>

                <div class="mb-4">
                    <label for="managerPassword" class="form-label">Manager Password</label>
                    <input type="password" class="form-control" name="managerPassword" id="managerPassword" required>
                </div>
            </div>
        </div>

        <button type="submit" class="btn btn-primary w-100">Register Admin</button>
    </form>
</div>

</body>
</html>
