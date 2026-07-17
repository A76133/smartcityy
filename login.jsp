<!DOCTYPE html>
<html>
<head>
    <title>Login - Smart City</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-light">
<div class="container w-50 mt-5 border p-4 rounded shadow">
    <h3 class="text-center mb-3">User Login</h3>
    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Email" class="form-control mb-2" required>
        <input type="password" name="password" placeholder="Password" class="form-control mb-2" required>
        <button type="submit" class="btn btn-success w-100">Login</button>
    </form>
    <p class="text-center mt-3">New user? <a href="register.jsp">Register</a></p>
</div>
</body>
</html>

