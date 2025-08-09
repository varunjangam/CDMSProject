<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h2>Login</h2>
    <form method="post" action="login">
        Username: <input type="text" name="username" required /><br/><br/>
        Password: <input type="password" name="password" required /><br/><br/>
        <input type="submit" value="Login" />
    </form>

    <p style="color:red;">
        <% 
            // Display error message if exists
            String error = request.getParameter("error");
            if (error != null) {
                out.print(error);
            }
        %>
    </p>
</body>
</html>
