<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.app.dao.DBConnection" %>

<%

int id = Integer.parseInt(request.getParameter("id"));

Connection con = DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement("select * from course where cid=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

rs.next();

%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Course</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

<div class="glass-card">

<h2 class="text-center text-white mb-4">

Edit Course

</h2>

<form action="updateCourse" method="post">

<input type="hidden"
name="cid"
value="<%= rs.getInt(1) %>">

<div class="mb-3">

<input type="text"
name="course_name"
class="form-control"
value="<%= rs.getString(2) %>">

</div>

<div class="mb-3">

<input type="text"
name="duration"
class="form-control"
value="<%= rs.getString(3) %>">

</div>

<div class="mb-3">

<input type="text"
name="fees"
class="form-control"
value="<%= rs.getDouble(4) %>">

</div>

<button class="btn register-btn w-100">

Update Course

</button>

</form>

</div>

</div>

</body>
