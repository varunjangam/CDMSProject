<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession currentSession = request.getSession(false);
    if (currentSession == null || currentSession.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><title>Dashboard</title></head>
<body>
    <h2>Welcome, <%= currentSession.getAttribute("username") %>!</h2>
    <p>This is a basic dashboard. Here you can add features like incident management.</p>
    <p><a href="incidents">View All Incidents</a></p>
    <a href="listIncidents">View Incidents</a>
    <a href="logout.jsp">Logout</a>
</body>
</html>
