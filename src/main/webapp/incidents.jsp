<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>

<%
    // Safely retrieve the incidents list from the request
    List<String[]> incidents = (List<String[]>) request.getAttribute("incidents");
%>

<html>
<head>
    <title>Incident List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }
        table { 
            border-collapse: collapse; 
            width: 80%; 
            margin: 20px auto; 
        }
        th, td { 
            border: 1px solid #ccc; 
            padding: 8px; 
            text-align: left; 
        }
        th { 
            background-color: #f4f4f4; 
        }
        .link-container {
            text-align: center;
            margin-bottom: 20px;
        }
        .link-container a {
            text-decoration: none;
            background-color: #4CAF50;
            color: white;
            padding: 8px 12px;
            border-radius: 4px;
        }
        .link-container a:hover {
            background-color: #45a049;
        }
        .action-link {
            color: #0066cc;
            text-decoration: none;
            margin: 0 5px;
        }
        .action-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<h2 style="text-align:center;">Incident List</h2>

<div class="link-container">
    <a href="add_incident.jsp">Add New Incident</a>
</div>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Description</th>
        <th>Status</th>
        <th>Created At</th>
        <th>Actions</th>
    </tr>
    <%
        if (incidents != null && !incidents.isEmpty()) {
            for (String[] incident : incidents) {
    %>
    <tr>
        <td><%= incident[0] %></td>
        <td><%= incident[1] %></td>
        <td><%= incident[2] %></td>
        <td><%= incident[3] %></td>
        <td><%= incident[4] %></td>
        <td>
            <a class="action-link" href="editIncident?id=<%= incident[0] %>">Edit</a> | 
            <a class="action-link" href="deleteIncident?id=<%= incident[0] %>" onclick="return confirm('Are you sure you want to delete this incident?');">Delete</a>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="6" style="text-align:center;">No incidents found.</td>
    </tr>
    <%
        }
    %>
</table>

</body>
</html>
