package com.DataOperations;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/StoreRegisterData")
public class StoreRegisterData extends HttpServlet{
	int isTrue = 1;
	protected void doPost(HttpServletRequest  req , HttpServletResponse res) throws IOException {
		
		res.setContentType("text/html");
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		Connection conn = DataConnection.setDataBase();
		
		try {
			PreparedStatement stmt = conn.prepareStatement("INSERT INTO user(user_name ,  user_email , user_password)"
					+ "VALUES(? ,? ,?)");
			stmt.setString(1, name);
			
			stmt.setString(2, email);

			stmt.setString(3, password);
			if(stmt.executeLargeUpdate()==1)
			{
				isTrue = 0;
				System.out.println("Register data inserted");
				res.sendRedirect("index.jsp?value="+isTrue);
			}
			else {
				isTrue = 1;
				System.out.println("Register data failed........");
				res.sendRedirect("index.jsp?value="+isTrue);
			}
			conn.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
			
		
		
	}


}
