<%@page import="java.util.Random"%>
<%@ page import="com.mongodb.client.*" %>
<%@ page import="org.bson.Document" %>
<%@ page import="com.mongodb.MongoClientSettings" %>
<%@ page import="com.mongodb.ServerAddress" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.text.DateFormatSymbols" %>

<%
    String fname = request.getParameter("fname");
    String lname = request.getParameter("lname");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String location = request.getParameter("location");
    String monthParam = request.getParameter("month"); // expected format: "YYYY-MM"
    String user_id = email;
    String password = null;

    // Convert "YYYY-MM" to month name (e.g., "2025-05" => "May")
    String monthText = "Unknown";
    try {
        if (monthParam != null && monthParam.contains("-")) {
            int monthNumber = Integer.parseInt(monthParam.split("-")[1]); // extract MM part
            monthText = new DateFormatSymbols().getMonths()[monthNumber - 1]; // get month name
        }
    } catch (Exception e) {
        monthText = "Invalid";
    }

    // Generate random password
    String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    StringBuilder password1 = new StringBuilder();
    Random rnd = new Random();
    for (int i = 0; i < 6; i++) {
        password1.append(chars.charAt(rnd.nextInt(chars.length())));
    }
    password = password1.toString();

    try {
        MongoClient mongoClient = MongoClients.create("mongodb://localhost:27017");
        MongoDatabase database = mongoClient.getDatabase("CMF2");
        MongoCollection<Document> collection = database.getCollection("userDetailsRegister");

        Document doc = new Document("FirstName", fname)
                            .append("LastName", lname)
                            .append("Email", email)
                            .append("Phone", phone)
                            .append("Location", location)
                            .append("Current Month", monthText)
                            .append("username", user_id)
                            .append("password", password);

        collection.insertOne(doc);

        out.println("<script>alert('Signup successful!'); window.location.href='login.jsp';</script>");
        response.sendRedirect("index.html");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
