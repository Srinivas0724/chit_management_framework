<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String chitId = request.getParameter("chitId");
    String adminEmail = (String) session.getAttribute("email"); // Assuming admin's email is stored in session
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Bidding Room</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center fixed,#f4f8fb;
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
            color: #1ABC9C;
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
            background: #1ABC9C;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            margin-left: 5px;
            cursor: pointer;
        }
        .chat-input button:hover {
            background: #159C87;
        }
        .admin-buttons {
            margin-top: 10px;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center;
        }
        .admin-buttons button {
            padding: 8px 12px;
            background: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .admin-buttons button:hover {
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
        /* Balance Entry Section */
        .balance-container {
            margin-top: 20px;
            padding: 20px;
            background: #eef8f5;
            border-radius: 10px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
        }
        .balance-container h3 {
            text-align: center;
            color: #1ABC9C;
            margin-bottom: 15px;
        }
        .balance-container input {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
        }
        .balance-container button {
            width: 100%;
            background: #1ABC9C;
            color: white;
            padding: 10px;
            margin-top: 10px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }
        .balance-container button:hover {
            background: #159C87;
        }
    </style>
</head>

<body>

<div class="chat-container">
    <div class="chat-header">Admin Bidding Room - Chit ID: <%= chitId %></div>

    <div id="chat-box"></div>

    <div id="lockStatus">🚫 Chat is Locked. Clear to reopen bidding.</div>

    <div class="chat-input">
        <input type="text" id="message" placeholder="Enter announcement or bid..." onkeypress="if(event.keyCode===13) sendMessage();">
        <button onclick="sendMessage()">Send</button>
    </div>

    <div class="admin-buttons">
        <button onclick="startBidding()">Start Bidding</button>
        <button onclick="finalCallOnce()">Final Call: Once</button>
        <button onclick="finalCallTwice()">Final Call: Twice</button>
        <button onclick="finalCallThrice()">Final Call: Thrice! Bidding Closed!</button>
        <button onclick="clearChat()">Clear Chat</button>
    </div>
</div>

<!-- Balance Amount Entry Section -->
<div class="balance-container">
    <h3>Save Balance Amount</h3>
    <form id="balanceForm" method="post" action="saveBalanceFromAdmin.jsp">
        <input type="hidden" name="chitId" value="<%= chitId %>">
        
        <label for="month">Month:</label>
        <input type="text" id="month" name="month" placeholder="e.g., April 2025" required>

        <label for="balanceAmount">Balance Amount (₹):</label>
        <input type="number" id="balanceAmount" name="balanceAmount" step="0.01" placeholder="Enter Balance Amount" required>

        <button type="submit">Save Balance</button>
    </form>
</div>

<script>
let biddingStarted = false;
let chatLocked = false;

function fetchMessages() {
    const xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            document.getElementById("chat-box").innerHTML = xhr.responseText;
            document.getElementById("chat-box").scrollTop = document.getElementById("chat-box").scrollHeight;

            if (xhr.responseText.includes("🔔 Final Call: Going Thrice! Bidding Closed!")) {
                lockChat();
            }
        }
    };
    xhr.open("GET", "fetchMessages.jsp?chitId=<%= chitId %>", true);
    xhr.send();
}

function sendMessage(customMessage = null) {
    if (chatLocked) {
        alert("Chat is locked. Please clear it first.");
        return;
    }
    if (!biddingStarted && customMessage === null) {
        alert("Bidding not started yet!");
        return;
    }
    let msg = customMessage !== null ? customMessage : document.getElementById("message").value.trim();
    if (msg === "") return;

    const xhr = new XMLHttpRequest();
    xhr.open("POST", "sendMessage.jsp", true);
    xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
    xhr.send("message=" + encodeURIComponent(msg) + "&Email=<%= adminEmail %>&chitId=<%= chitId %>");

    if (customMessage === null) {
        document.getElementById("message").value = "";
    }
}

function startBidding() {
    if (chatLocked) {
        alert("Clear chat first.");
        return;
    }
    biddingStarted = true;
    sendMessage("⚡ Bidding started! Place your bids.");
}

function finalCallOnce() {
    sendMessage("🔔 Final Call: Going Once!");
}

function finalCallTwice() {
    sendMessage("🔔 Final Call: Going Twice!");
}

function finalCallThrice() {
    sendMessage("🔔 Final Call: Going Thrice! Bidding Closed!");
    lockChat();
}

function clearChat() {
    if (confirm("Are you sure you want to clear the chat?")) {
        const xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4 && xhr.status === 200) {
                if (xhr.responseText.trim() === "success") {
                    alert("Chat cleared!");
                    document.getElementById("chat-box").innerHTML = "";
                    unlockChat();
                } else {
                    alert("Error clearing chat: " + xhr.responseText);
                }
            }
        };
        xhr.open("GET", "clearChat.jsp?chitId=<%= chitId %>", true);
        xhr.send();
    }
}

function lockChat() {
    chatLocked = true;
    document.getElementById("message").disabled = true;
    document.querySelector(".chat-input button").disabled = true;
    document.getElementById("lockStatus").style.display = "block";
    biddingStarted = false;
}

function unlockChat() {
    chatLocked = false;
    document.getElementById("message").disabled = false;
    document.querySelector(".chat-input button").disabled = false;
    document.getElementById("lockStatus").style.display = "none";
    biddingStarted = false;
}

// Fetch chat messages every 1 second
setInterval(fetchMessages, 1000);
</script>

</body>
</html>
