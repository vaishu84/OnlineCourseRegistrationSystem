<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

<div class="main-card">

<h2 class="title">
Student Login
</h2>

<form action="loginServlet" method="post">

<div class="mb-3">

<input type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

<div class="mb-3">

<input type="password"
name="password"
class="form-control"
placeholder="Enter Password"
required>

</div>

<button class="btn custom-btn w-100">
Login
</button>

<div class="text-center mt-3">

<a href="register.jsp" class="link">
New User? Register Here
</a>

</div>

</form>

</div>

</div>

</body>
</html>