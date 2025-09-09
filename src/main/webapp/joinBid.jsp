<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String userEmail = (String) session.getAttribute("email"); // assuming user email is in session
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Join Bidding Room</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 20px;
        }
        .chat-container {
            max-width: 700px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
            height: 90vh;
        }
        .chat-header {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #3498db;
            margin-bottom: 10px;
        }
        #chat-box {
            flex: 1;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 15px;
            overflow-y: auto;
            background: #fdfdfd;
        }
        .chat-input {
            display: flex;
            margin-top: 10px;
        }
        .chat-input input {
            flex: 1;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
        }
        .chat-input button {
            background: #3498db;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            margin-left: 5px;
            cursor: pointer;
        }
        .chat-input button:hover {
            background: #2980b9;
        }
        #lockStatus {
            color: red;
            font-weight: bold;
            text-align: center;
            margin: 8px 0;
            animation: blink 1s infinite alternate;
            display: none;
        }
        @keyframes blink {
            from {opacity: 1;}
            to {opacity: 0.4;}
        }
    </style>
</head>
<body>

<div class="chat-container">
    <div class="chat-header">Join Bidding Room - Chit ID: <%= chitId %></div>

    <div id="chat-box"></div>

    <div id="lockStatus">🚫 Chat is Locked. Bidding Closed.</div>

    <div class="chat-input">
        <input type="text" id="message" placeholder="Enter your bid or message..." onkeypress="if(event.keyCode===13) sendMessage();">
        <button onclick="sendMessage()">Send</button>
    </div>
</div>

<script>
let biddingStarted = false;
let chatLocked = false;

function fetchMessages() {
    const xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            const chatBox = document.getElementById("chat-box");
            chatBox.innerHTML = xhr.responseText;
            chatBox.scrollTop = chatBox.scrollHeight;

            if (xhr.responseText.includes("⚡ Bidding started!")) {
                biddingStarted = true;
            }

            if (xhr.responseText.includes("🔔 Final Call: Going Thrice! Bidding Closed!")) {
                lockChat();
            }
        }
    };
    xhr.open("GET", "fetchMessages.jsp?chitId=<%= chitId %>", true);
    xhr.send();
}

function sendMessage() {
    if (chatLocked) {
        alert("Bidding is closed. You can't send messages now.");
        return;
    }

    const msgInput = document.getElementById("message");
    const msg = msgInput.value.trim();

    if (msg === "") return;

    if (biddingStarted) {
        const numericOnly = /^\d+$/;
        if (!numericOnly.test(msg)) {
            alert("Bidding has started. Only numeric values (amounts) are allowed.");
            return;
        }
    }

    const xhr = new XMLHttpRequest();
    xhr.open("POST", "sendMessage.jsp", true);
    xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
    xhr.send("message=" + encodeURIComponent(msg) + "&Email=<%= userEmail %>&chitId=<%= chitId %>");

    msgInput.value = "";
}

function lockChat() {
    chatLocked = true;
    biddingStarted = false;
    document.getElementById("message").disabled = true;
    document.querySelector(".chat-input button").disabled = true;
    document.getElementById("lockStatus").style.display = "block";
}

setInterval(fetchMessages, 1000);
</script>

</body>
</html>
