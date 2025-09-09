<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters, com.mongodb.client.model.Updates" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Update</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, rgba(0,0,0,0.8), rgba(0,0,0,0.6)),
                        url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: white;
        }

        .container {
            background: rgba(255,255,255,0.08);
            padding: 40px;
            border-radius: 16px;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 24px rgba(0,0,0,0.3);
            text-align: center;
            width: 400px;
        }

        h2 {
            margin-bottom: 20px;
            color: #1ABC9C;
        }

        p {
            font-size: 16px;
            margin-bottom: 20px;
        }

        .btn {
            background-color: #1ABC9C;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 10px;
        }

        .btn:hover {
            background-color: #16a085;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String adminId = request.getParameter("adminId");
            String name = request.getParameter("adminName");
            String email = request.getParameter("email");
            String pan = request.getParameter("panCard");
            String phone = request.getParameter("phone");
            String aadhaar = request.getParameter("aadhaar");
            String managerPass = request.getParameter("managerPass");

            String correctManagerPassword = "Manage2025"; // Change as needed

            if (managerPass != null && managerPass.equals(correctManagerPassword)) {
                try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {
                    MongoDatabase db = mongoClient.getDatabase("CMF2");
                    MongoCollection<Document> collection = db.getCollection("adminDetails");

                    collection.updateOne(
                        Filters.eq("adminId", adminId),
                        Updates.combine(
                            Updates.set("adminName", name),
                            Updates.set("email", email),
                            Updates.set("panCard", pan),
                            Updates.set("phone", phone),
                            Updates.set("aadhaar", aadhaar)
                        )
                    );
        %>
                    <h2>Success</h2>
                    <p>Admin details updated successfully!</p>
                    <a href="detailDispay.jsp" class="btn">Go Back</a>
        <%
                } catch (Exception e) {
        %>
                    <h2>Error</h2>
                    <p style="color: #e74c3c;">Error updating admin: <%= e.getMessage() %></p>
                    <a href="detailDispay.jsp" class="btn">Back to Details</a>
        <%
                }
            } else {
        %>
                <h2>Access Denied</h2>
                <p style="color: #e74c3c;">Incorrect Manager Password. Update failed.</p>
                <a href="editAdmin.jsp?adminId=<%= adminId %>" class="btn">Try Again</a>
        <%
            }
        %>
    </div>
</body>
</html>
