package com.DataOperations;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ManageUser")
public class ManageUser extends HttpServlet {
	protected void doPost(HttpServletRequest req , HttpServletResponse res) throws IOException {
		res.setContentType("text/html");
		int id =Integer.parseInt(req.getParameter("id")) ;
		String role = req.getParameter("role");
		String status = req.getParameter("status");
		PrintWriter out = res.getWriter();
		Connection conn = DataConnection.setDataBase();
		try {
			PreparedStatement stmt = conn.prepareStatement("UPDATE user SET user_status = ? , "
					+ "user_role = ? WHERE user_id = ?");
			stmt.setString(1, status);
			
			stmt.setString(2 , role);
			stmt.setInt(3, id);
			
			if(stmt.executeUpdate()==1)
			{
				out.println("<script>"
						+ "alert('updation sucessfull................');"
						+ "window.location.href='ManageUser.jsp';"
						+ "</script>");
				System.out.println("updation sucessfully");
				
			}
			else {
				out.println("<script>"
						+ "alert('updation failed................');"
						+ "window.location.href='ManageUser.jsp';"
						+ "</script>");
				System.out.println("updation failed");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
