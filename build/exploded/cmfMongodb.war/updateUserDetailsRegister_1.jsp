<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="com.mongodb.client.model.Filters" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8" %>


<%
    String username = request.getParameter("username");
    String firstName = request.getParameter("FirstName");
    String lastName = request.getParameter("LastName");
    String email = request.getParameter("Email");
    String phone = request.getParameter("Phone");
    String location = request.getParameter("Location");
    String managerPass = request.getParameter("managerPass");

    String correctPassword = "Manage2025"; // You can validate from DB if needed

    if (managerPass != null && managerPass.equals(correctPassword)) {
        try (MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017")) {
            MongoDatabase db = mongoClient.getDatabase("CMF2");
            MongoCollection<Document> collection = db.getCollection("userDetailsRegister");

            Document updateFields = new Document("FirstName", firstName)
                    .append("LastName", lastName)
                    .append("Email", email)
                    .append("Phone", phone)
                    .append("Location", location);

            collection.updateOne(Filters.eq("username", username), new Document("$set", updateFields));
%>
            <script>
                alert('✅ User details updated successfully.');
                window.location='detailDispay.jsp';
            </script>
<%
        } catch (Exception e) {
%>
            <script>
                alert('❌ Error updating user: <%= e.getMessage() %>');
                window.location='detailDispay.jsp';
            </script>
<%
        }
    } else {
%>
        <script>
            alert('❌ Incorrect Manager Password. Update denied.');
            window.location='detailDispay.jsp';
        </script>
<%
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit User - CMF2</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), 
                        url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 15px;
            width: 400px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #1ABC9C;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
        }

        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 8px;
            margin-bottom: 15px;
            background-color: #f1f1f1;
            color: #333;
        }

        input[type="submit"], .back-btn {
            width: 48%;
            padding: 10px;
            margin-top: 10px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
        }

        input[type="submit"] {
            background-color: #1ABC9C;
            color: white;
        }

        .back-btn {
            background-color: #e74c3c;
            color: white;
            text-align: center;
            text-decoration: none;
            display: inline-block;
        }

        .btn-group {
            display: flex;
            justify-content: space-between;
        }
    </style>
</head>
<body>

<!-- Only shows when this page is used as a form -->
<div class="container">
    <h2>Edit User Info</h2>
    <form action="editUserDetailsRegister.jsp" method="post">
        <label for="username">Username</label>
        <input type="text" name="username" required>

        <label for="FirstName">First Name</label>
        <input type="text" name="FirstName" required>

        <label for="LastName">Last Name</label>
        <input type="text" name="LastName">

        <label for="Email">Email</label>
        <input type="email" name="Email" required>

        <label for="Phone">Phone</label>
        <input type="text" name="Phone" required>

        <label for="Location">Location</label>
        <input type="text" name="Location" required>

        <label for="managerPass">Manager Password</label>
        <input type="password" name="managerPass" required>

        <div class="btn-group">
            <input type="submit" value="Update">
            <a href="detailDispay.jsp" class="back-btn">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>
