<%@ page import="com.mongodb.client.*, org.bson.Document, com.mongodb.client.model.Filters" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    List<Document> users = new ArrayList<>();
    List<String> alreadySelectedEmails = new ArrayList<>();
    int totalMembers = 0;

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase db = mongoClient.getDatabase("CMF2");

        MongoCollection<Document> usersCollection = db.getCollection("userDetailsRegister");
        MongoCollection<Document> chitCollection = db.getCollection("chitBase");

        Document chit = chitCollection.find(Filters.eq("chitId", chitId)).first();
        if (chit != null) {
            totalMembers = chit.getInteger("totalMembers", 0);
            List<String> selected = (List<String>) chit.get("selectedUsers");
            if (selected != null) {
                alreadySelectedEmails.addAll(selected);
            }
        }

        FindIterable<Document> allUsers = usersCollection.find();
        for (Document user : allUsers) {
            String email = user.getString("Email");
            if (!alreadySelectedEmails.contains(email)) {
                users.add(user);
            }
        }

        mongoClient.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Select Users for Chit</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
           background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            background-color: #f5f7fa;
            font-family: 'Segoe UI', sans-serif;
            padding: 40px;        
        }

        .container {
            max-width: 800px;
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #2c3e50;
            font-weight: 600;
        }

        .info-text {
            font-size: 15px;
            color: #666;
            text-align: center;
            margin-bottom: 20px;
        }

        .user-list {
            max-height: 360px;
            overflow-y: auto;
            border: 1px solid #dee2e6;
            border-radius: 6px;
            padding: 20px;
            background: #fafafa;
        }

        .user-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 12px;
            background: #fff;
            border: 1px solid #e2e2e2;
            border-radius: 8px;
            margin-bottom: 10px;
            transition: background 0.3s;
        }

        .user-item:hover {
            background: #f0fdf9;
        }

        .already-selected {
            background: #f2f2f2;
            font-style: italic;
            color: #888;
        }

        .badge-selected {
            font-size: 12px;
            background-color: #6c757d;
        }

        .btn-submit {
            background-color: #1abc9c;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-weight: 500;
            transition: background 0.3s;
        }

        .btn-submit:hover {
            background-color: #16a085;
        }

        @media (max-width: 576px) {
            .user-item {
                flex-direction: column;
                align-items: flex-start;
            }
        }
    </style>

    <script>
        let totalAllowed = <%= totalMembers - alreadySelectedEmails.size() %>;

        function toggleCheckbox(checkbox) {
            const checkedCount = document.querySelectorAll('input[type=checkbox]:checked').length;

            if (checkedCount > totalAllowed) {
                checkbox.checked = false;
                alert("You can select only " + totalAllowed + " users.");
            }

            document.querySelectorAll('input[type=checkbox]').forEach(cb => {
                cb.disabled = (document.querySelectorAll('input[type=checkbox]:checked').length >= totalAllowed && !cb.checked);
            });
        }
    </script>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-3">Select Users for Chit ID: <%= chitId %></h2>
    <p class="info-text">
        <strong>Total Allowed:</strong> <%= totalMembers %> |
        <strong>Already Selected:</strong> <%= alreadySelectedEmails.size() %> |
        <strong>Remaining:</strong> <%= totalMembers - alreadySelectedEmails.size() %>
    </p>

    <form method="post" action="saveChitUsers.jsp">
        <input type="hidden" name="chitId" value="<%= chitId %>">

        <div class="user-list">
            <% for (Document user : users) {
                String firstName = user.getString("FirstName");
                String email = user.getString("Email");
                if (firstName != null && email != null) {
            %>
            <div class="user-item">
                <label class="form-check-label">
                    <input type="checkbox" class="form-check-input" name="selectedUsers" value="<%= email %>" onchange="toggleCheckbox(this)">
                    <strong><%= firstName %></strong> - <%= email %>
                </label>
            </div>
            <% }} %>

            <% for (String selectedEmail : alreadySelectedEmails) { %>
            <div class="user-item already-selected">
                <span>✅ <%= selectedEmail %></span>
                <span class="badge badge-selected">Already Selected</span>
            </div>
            <% } %>
        </div>

        <div class="text-center mt-4">
            <button type="submit" class="btn btn-submit">Add Selected Users</button>
        </div>
    </form>
</div>

</body>
</html>
