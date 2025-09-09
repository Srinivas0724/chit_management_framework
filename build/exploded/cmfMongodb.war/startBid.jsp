<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bidding Chatbox</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            padding: 40px;
        }

        .chatbox-container {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            color: #1ABC9C;
            margin-bottom: 20px;
        }

        .bid-buttons button {
            margin: 10px 5px;
            padding: 12px 25px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            color: white;
            transition: background 0.3s ease;
        }

        .bid-500 { background-color: #3498DB; }
        .bid-1000 { background-color: #9B59B6; }
        .bid-2000 { background-color: #F39C12; }
        .bid-5000 { background-color: #E74C3C; }
        .leave { background-color: #7F8C8D; }

        .bid-buttons button:hover {
            opacity: 0.9;
        }

        input[type="hidden"] {
            display: none;
        }
    </style>
</head>
<body>
    <div class="chatbox-container">
        <h2>Bidding for Chit ID: <%= chitId %></h2>

        <form action="handleBid.jsp" method="post">
            <input type="hidden" name="chitId" value="<%= chitId %>">
            <div class="bid-buttons">
                <button class="bid-500" type="submit" name="bidAmount" value="500">Bid ₹500</button>
                <button class="bid-1000" type="submit" name="bidAmount" value="1000">Bid ₹1000</button>
                <button class="bid-2000" type="submit" name="bidAmount" value="2000">Bid ₹2000</button>
                <button class="bid-5000" type="submit" name="bidAmount" value="5000">Bid ₹5000</button>
                <button class="leave" type="submit" name="bidAmount" value="leave">Leave Chit</button>
            </div>
        </form>
    </div>
</body>
</html>
