<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Edit Incident</title>
</head>
<body>
    <h2>Edit Incident</h2>
    <form action="updateIncident" method="post">
        <input type="hidden" name="id" value="${id}" />
        <p>Title: <input type="text" name="title" value="${title}" required></p>
        <p>Description: <textarea name="description" required>${description}</textarea></p>
        <p>Status:
            <select name="status">
                <option value="Open" ${status == 'Open' ? 'selected' : ''}>Open</option>
                <option value="Closed" ${status == 'Closed' ? 'selected' : ''}>Closed</option>
            </select>
        </p>
        <button type="submit">Update</button>
    </form>
</body>
</html>
