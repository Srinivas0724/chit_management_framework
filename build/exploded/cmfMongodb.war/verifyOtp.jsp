<%@ page session="true" %>
<%
    // Use correct attribute names based on how you stored them in sendOtp.jsp
    String sentOtp = String.valueOf(session.getAttribute("generatedOtp"));
    String Email = (String) session.getAttribute("otpEmail");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Verify OTP</title>
</head>
<body>
    <h2>Enter the OTP sent to <%= Email != null ? Email : "your Email" %></h2>

    <form action="verifyOtpHandler.jsp" method="post">
        <input type="text" name="otpInput" placeholder="Enter OTP" required />
        <button type="submit">Verify OTP</button>
    </form>
</body>
</html>
