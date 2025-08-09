<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Add Incident</title>
</head>
<body>
<h2>Add New Incident</h2>
<form action="addIncident" method="post">
    <label>Title:</label><br>
    <input type="text" name="title" required><br><br>

    <label>Description:</label><br>
    <textarea name="description" rows="5" cols="30" required></textarea><br><br>

    <input type="submit" value="Add Incident">
</form>
<br>
<a href="incidents">Back to Incident List</a>
</body>
</html>
