<%@ page import="jakarta.mail.*, jakarta.mail.internet.*" %>
<%@ page import="java.util.Properties" %>
<%@ page import="com.mongodb.client.*, org.bson.Document" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Send Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow">
        <div class="card-body">
            <%
                String toEmail = request.getParameter("Email");

                if (toEmail == null || toEmail.trim().isEmpty()) {
            %>
                    <div class="alert alert-danger">Email is missing. Please go back and enter your registered email.</div>
            <%
                } else {
                    MongoClient mongoClient = null;
                    try {
                        mongoClient = MongoClients.create("mongodb://localhost:27017");
                        MongoDatabase db = mongoClient.getDatabase("CMF2");
                        MongoCollection<Document> users = db.getCollection("userDetailsRegister");

                        Document userDoc = users.find(new Document("Email", toEmail)).first();

                        if (userDoc == null) {
            %>
                            <div class="alert alert-warning">No user found with the email: <strong><%= toEmail %></strong></div>
            <%
                        } else {
                            String userPassword = userDoc.getString("password");

                            // Email credentials
                            String fromEmail = "seena2407@gmail.com";
                            String fromPassword = "kdiw fcqf ibzw xcls"; // Use secure app password

                            // SMTP settings
                            Properties props = new Properties();
                            props.put("mail.smtp.auth", "true");
                            props.put("mail.smtp.starttls.enable", "true");
                            props.put("mail.smtp.host", "smtp.gmail.com");
                            props.put("mail.smtp.port", "587");

                            Session mailSession = Session.getInstance(props, new jakarta.mail.Authenticator() {
                                protected PasswordAuthentication getPasswordAuthentication() {
                                    return new PasswordAuthentication(fromEmail, fromPassword);
                                }
                            });

                            Message message = new MimeMessage(mailSession);
                            message.setFrom(new InternetAddress(fromEmail));
                            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
                            message.setSubject("Your Password - Chit Management System");
                            message.setText("Hello,\n\nYour password is: " + userPassword +
                                            "\n\nPlease keep it safe and confidential.\n\n- CMF2 Support Team");

                            Transport.send(message);
            %>
                            <div class="alert alert-success">
                                <h5>Password sent successfully to: <strong><%= toEmail %></strong></h5>
                                <p>Please check your inbox.</p>
                                <a href="index.html" class="btn btn-primary mt-2">Back to Login</a>
                            </div>
            <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
            %>
                        <div class="alert alert-danger">An error occurred while sending the email. Please try again later.</div>
            <%
                    } finally {
                        if (mongoClient != null) {
                            mongoClient.close();
                        }
                    }
                }
            %>
        </div>
    </div>
</div>
</body>
</html>
