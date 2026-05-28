package com.app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.app.dao.DBConnection;

/**
 * Servlet implementation class UpdateCourse
 */
public class UpdateCourse extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateCourse() {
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
		
		 int id = Integer.parseInt(request.getParameter("cid"));

	        String cname = request.getParameter("course_name");

	        String duration = request.getParameter("duration");

	        double fees =
	                Double.parseDouble(request.getParameter("fees"));

	        try {

	            Connection con = DBConnection.getConnection();

	            PreparedStatement ps = con.prepareStatement(
	                    "update course set course_name=?, duration=?, fees=? where cid=?");

	            ps.setString(1, cname);
	            ps.setString(2, duration);
	            ps.setDouble(3, fees);
	            ps.setInt(4, id);

	            ps.executeUpdate();

	            response.sendRedirect("dashboard.jsp");

	        } catch (Exception e) {

	            e.printStackTrace();
	        }
	    }

	}


