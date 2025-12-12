package com.DataOperations;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SetLogin")
public class SetLogin extends HttpServlet {
	int isTrue=0;
	 

	protected void doPost(HttpServletRequest req , HttpServletResponse res) throws IOException, ServletException {
	
			res.setContentType("text/html");
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			PrintWriter out = res.getWriter();
			res.setContentType("text/html");
			
		
		
		Connection conn = DataConnection.setDataBase();
		try {
			PreparedStatement stmt = conn.prepareStatement("SELECT * FROM user "
					+ "WHERE user_email = ? AND user_password = ?");
			stmt.setString(1, email);
			stmt.setString(2, password);
			ResultSet rs = stmt.executeQuery();
			if(rs.next())
			{
				int userid = rs.getInt("user_id");
				String useremail = rs.getString("user_email");
				String user_name = rs.getString("user_name");
				HttpSession session = req.getSession();
				session.setAttribute("user_id", userid);
				session.setAttribute("user_name", user_name);
				if(useremail.contains("admin@gmail.com") && (session != null))
				{
					res.sendRedirect("ManageMenu.jsp");
	//				out.println("<script>"
//							+ "alert('Login Sucessfully...')"
//							+ "window.location.href='ManageMenu.jsp'"
//							+ "</script");
				}
				else if(useremail != null && (session != null)) {
					res.sendRedirect("UserPage.jsp");
//					out.println("<script>"
//							+ "alert('Login Sucessfully...')"
//							+ "window.location.href='UserPage.jsp'"
//							+ "</script");
				}
				isTrue = 0;
 
			}
			else {

				res.sendRedirect("index.jsp?logvalue="+isTrue);
			}
			
			conn.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			
		}
		

}
}
 