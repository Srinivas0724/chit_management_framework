<%
    session.invalidate(); // Clear session data
    response.sendRedirect("index.html"); // Redirect to homepage
%>
