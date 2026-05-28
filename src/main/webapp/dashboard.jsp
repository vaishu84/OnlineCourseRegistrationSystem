<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.app.dao.DBConnection" %>

<%

Connection con = DBConnection.getConnection();

String email = (String)session.getAttribute("email");

PreparedStatement ps = con.prepareStatement("select * from course where student_email=?");

ps.setString(1, email);

ResultSet rs =ps.executeQuery();

boolean hasCourse = false;

while(rs.next()){

hasCourse = true;

break;
}

if(!hasCourse){

%>

<div class="text-center mt-5">

<h3 class="text-white mb-4">

No Courses Added Yet

</h3>

<a href="addCourse.jsp" class="btn btn-warning btn-lg">



Add Your First Course

</a>

</div>

<%

}else{

rs.beforeFirst();

%>

<table class="table table-bordered table-hover">

<tr>

<th>ID</th>

<th>Course Name</th>

<th>Duration</th>

<th>Fees</th>

<th>Add Course</th>

<th>Delete</th>

</tr>

<%

while(rs.next()){

%>

<tr>

<td>
<%= rs.getInt("cid") %>
</td>

<td>
<%= rs.getString("course_name") %>
</td>

<td>
<%= rs.getString("duration") %>
</td>

<td>
₹ <%= rs.getDouble("fees") %>
</td>

<td>

<a href="addCourse.jsp"  class="btn btn-warning btn-sm">



Add

</a>

</td>

<td>

<a href="deleteCourse?id=<%= rs.getInt("cid") %>"
class="btn btn-danger btn-sm">


Delete

</a>

</td>

</tr>

<%

}

%>

</table>

<%

}

%>