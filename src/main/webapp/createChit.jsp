<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String adminAssigned = request.getParameter("adminAssigned");
    String totalAmountStr = request.getParameter("totalAmount");
    String totalMembersStr = request.getParameter("totalMembers");
    String durationFrom = request.getParameter("durationFrom");
    String durationTo = request.getParameter("durationTo");
    
    String message = "";

    try {
        // Check if parameters are not null or empty
        if (adminAssigned == null || totalAmountStr == null || totalMembersStr == null || durationFrom == null || durationTo == null) {
            message = "❌ Missing required input fields.";
        } else {
            // Parse the input values
            double totalAmount = Double.parseDouble(totalAmountStr);
            int totalMembers = Integer.parseInt(totalMembersStr);
          
            // Validate amount based on member count
            if ((totalMembers <= 4 && totalAmount > 100000) ) {
                message = "❌ Invalid input: A firm having less than four members, the maximum chit amount permitted is one lakh rupees (Three lakh rupees as per the Chit Funds Amendment Bill, 2019).";
            } 
            else if(totalMembers > 4 && totalAmount > 800000)
            {
              message = "❌ Invalid input: A firm has four or more members, the maximum chit amount permitted is six lakh rupees (Eighteen lakh rupees as per the Chit Funds Amendment Bill, 2019).";
    }else {
                // Generate Chit ID using timestamp
                SimpleDateFormat idFormat = new SimpleDateFormat("yyyyMMddHHmmss");
                String chitId = "CHIT" + idFormat.format(new Date());

                // Convert dates
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date fromDate = sdf.parse(durationFrom);
                Date toDate = sdf.parse(durationTo);

                // MongoDB connection
                MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
                MongoDatabase db = mongoClient.getDatabase("CMF2");
                MongoCollection<Document> chitBaseCollection = db.getCollection("chitBase");

                // Create and insert chit document
                Document chitDoc = new Document("chitId", chitId)
                        .append("adminAssigned", adminAssigned)
                        .append("totalAmount", totalAmount)
                        .append("totalMembers", totalMembers)
                        .append("durationFrom", fromDate)
                        .append("durationTo", toDate)
                        .append("createdAt", new Date());

                chitBaseCollection.insertOne(chitDoc);

                message = "✅ Chit created successfully!<br><strong>Chit ID:</strong> " + chitId;

                mongoClient.close();
            }
        }
    } catch (Exception e) {
     e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chit Creation Result</title>
    <style>
        body {
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            font-family: Arial, sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .result-container {
            background: rgba(255,255,255,0.95);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
            text-align: center;
            max-width: 500px;
        }

        h2 {
            color: #1ABC9C;
        }

        p {
            font-size: 18px;
            color: #333;
            margin-top: 20px;
        }

        a {
            display: inline-block;
            margin-top: 25px;
            padding: 10px 20px;
            background-color: #1ABC9C;
            color: white;
            border-radius: 5px;
            text-decoration: none;
            transition: background 0.3s ease;
        }

        a:hover {
            background-color: #16A085;
        }
    </style>
</head>
<body>
    <div class="result-container">
        <h2>Chit Creation Result</h2>
        <p><%= message %></p>
        <a href="createChitUI.html">Back to Create Chit</a>
    </div>
</body>
</html>

