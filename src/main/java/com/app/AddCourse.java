package com.app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.app.dao.DBConnection;

/**
 * Servlet implementation class AddCourse
 */
@WebServlet("/addCourse")
public class AddCourse extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddCourse() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session =
		        request.getSession();

		        String email =
		        (String)session.getAttribute("email");

		        String course =
		        request.getParameter("course_name");

		        String duration =
		        request.getParameter("duration");

		        String fees =
		        request.getParameter("fees");

		        try {

		            Connection con =
		            DBConnection.getConnection();

		            PreparedStatement ps =
		            con.prepareStatement(
		            "insert into course(student_email,course_name,duration,fees) values(?,?,?,?)");

		            ps.setString(1, email);

		            ps.setString(2, course);

		            ps.setString(3, duration);

		            ps.setString(4, fees);

		            ps.executeUpdate();

		            response.sendRedirect("dashboard.jsp");

		        } catch (Exception e) {

		            e.printStackTrace();
		        }
		    }

		

}
