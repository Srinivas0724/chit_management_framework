<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String user = request.getParameter("user");

    MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
    MongoDatabase db = mongoClient.getDatabase("CMF2");

    MongoCollection<Document> chitBase = db.getCollection("chitBase");
    MongoCollection<Document> chatMessages = db.getCollection("chatMessages");

    Document chit = chitBase.find(new Document("chitId", chitId)).first();
    double totalAmount = chit != null ? chit.getDouble("totalAmount") : 0.0;

    double totalBid = 0.0;
    List<Document> messages = new ArrayList<>();

    for (Document msg : chatMessages.find(new Document("chitId", chitId))) {
        messages.add(msg);
        if (msg.containsKey("amount")) {
            totalBid += Double.parseDouble(msg.get("amount").toString());
        }
    }

    mongoClient.close();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Chit Chat Room</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e9f5fb;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 900px;
            margin: 30px auto;
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }
        .chat-box {
            height: 400px;
            overflow-y: scroll;
            border: 1px solid #ccc;
            padding: 15px;
            border-radius: 8px;
            background-color: #fefefe;
        }
        .chat-msg {
            margin: 10px 0;
            padding: 8px 12px;
            background: #d9fdd3;
            border-radius: 20px;
            max-width: 60%;
        }
        .msg-sender {
            font-weight: bold;
            color: #2c3e50;
        }
        .bidding {
            margin-top: 20px;
            display: flex;
            gap: 10px;
        }
        .bidding button {
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            background: #1abc9c;
            color: white;
            font-weight: bold;
        }
        .leave {
            background: #e74c3c;
        }
        .total {
            margin-top: 15px;
            font-weight: bold;
            font-size: 18px;
            color: #34495e;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Chit ID: <%= chitId %> | Welcome, <%= user %></h2>

    <div class="total">💰 Total Bids: ₹<%= totalBid %> / ₹<%= totalAmount * 0.75 %> (75%)</div>

    <div class="chat-box" id="chatBox">
        <% for (Document msg : messages) { %>
            <div class="chat-msg">
                <span class="msg-sender"><%= msg.getString("sender") %>:</span>
                <%= msg.getString("message") %>
                <% if (msg.containsKey("amount")) { %>
                    (₹<%= msg.get("amount") %>)
                <% } %>
            </div>
        <% } %>
    </div>

    <form action="handleBids.jsp" method="post" class="bidding">
        <input type="hidden" name="chitId" value="<%= chitId %>">
        <input type="hidden" name="user" value="<%= user %>">
        <button name="bidAmount" value="500">₹500</button>
        <button name="bidAmount" value="1000">₹1000</button>
        <button name="bidAmount" value="2000">₹2000</button>
        <button name="bidAmount" value="5000">₹5000</button>
        <button name="bidAmount" value="leave" class="leave">Leave Chit</button>
    </form>
</div>

</body>
</html>
