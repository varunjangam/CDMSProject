<%
    session.invalidate(); // Ends the session and logs the user out
    response.sendRedirect("login.jsp"); // Redirect to login page
%>
