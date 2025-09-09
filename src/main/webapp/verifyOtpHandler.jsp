<%@ page session="true" %>
<%@ page import="java.io.*, jakarta.servlet.*, jakarta.servlet.http.*" %>
<%
    String userEnteredOtp = request.getParameter("otpInput");
    Object sessionOtpObj = session.getAttribute("generatedOtp");
    Object sessionEmailObj = session.getAttribute("otpEmail");

    if (sessionOtpObj != null && sessionEmailObj != null) {
        String actualOtp = String.valueOf(sessionOtpObj);
        String Email = String.valueOf(sessionEmailObj);

        if (actualOtp.equals(userEnteredOtp)) {
            // OTP is correct ? you can redirect to reset password page or login
            session.removeAttribute("generatedOtp");  // Clear OTP for security
%>
            <h2>OTP verified successfully!</h2>
            <p>Welcome, <%= Email %>! You may now reset your password.</p>
            <form action="resetPassword.jsp" method="post">
                <input type="hidden" name="email" value="<%= Email %>">
                <input type="password" name="newPassword" placeholder="New Password" required />
                <input type="password" name="confirmPassword" placeholder="Confirm Password" required />
                <button type="submit">Reset Password</button>
            </form>
<%
        } else {
%>
            <h3>Incorrect OTP. Please try again.</h3>
            <a href="verifyOtp.jsp">Back to OTP verification</a>
<%
        }
    } else {
%>
        <h3>Session expired or invalid access. Please try again.</h3>
        <a href="forgotPassword.jsp">Back to Forgot Password</a>
<%
    }
%>
