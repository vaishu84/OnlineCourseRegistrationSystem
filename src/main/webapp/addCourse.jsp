<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Add Course</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet" href="css/style.css">



<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

<div class="glass-card">

<h2 class="text-center text-white mb-4">

<i class="bi bi-journal-plus"></i>

Course Selection

</h2>

<form action="addCourse" method="post">

<!-- Course Selection -->

<div class="mb-3">

<label class="text-white mb-2">
Select Course
</label>

<select name="course_name"
id="course"
class="form-select"
onchange="courseDetails()"
required>

<option value="">
-- Select Course --
</option>

<option value="Java Full Stack">
Java Full Stack
</option>

<option value="Python Full Stack">
Python Full Stack
</option>

<option value="Data Science">
Data Science
</option>

<option value="Web Development">
Web Development
</option>

<option value="Cyber Security">
Cyber Security
</option>

<option value="Cloud Computing">
Cloud Computing
</option>

</select>

</div>

<!-- Duration -->

<div class="mb-3">

<label class="text-white mb-2">
Duration
</label>

<input type="text"
name="duration"
id="duration"
class="form-control"
readonly>

</div>

<!-- Fees -->

<div class="mb-3">

<label class="text-white mb-2">
Course Fees
</label>

<input type="text"
name="fees"
id="fees"
class="form-control"
readonly>

</div>

<button class="btn register-btn w-100">

Add Course

</button>

</form>

</div>

</div>


<script src="js/course.js"></script>

</body>
</html>