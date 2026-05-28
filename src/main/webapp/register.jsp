<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

<div class="glass-card text-center text-white">

<h2 class="mb-4">

Student Registration

</h2>

<form action="registrationServlet" method="post">

<div class="mb-3">

<input type="text"
name="name"
class="form-control"
placeholder="Enter Name"
required>

</div>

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

<button type="submit"
class="btn btn-warning w-100">

Register

</button>

<div class="mt-3">

<a href="login.jsp"
class="text-white">

Already have account?

</a>

</div>

</form>

</div>

</div>

</body>
</html>