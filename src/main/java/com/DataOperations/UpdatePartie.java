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
@WebServlet("/UpdatePartie")
public class UpdatePartie extends HttpServlet {
	protected void doPost(HttpServletRequest req , HttpServletResponse res) throws IOException {
		res.setContentType("text/html");
		int id =Integer.parseInt(req.getParameter("id")) ;
		int price = Integer.parseInt(req.getParameter("price"));
		String status = req.getParameter("status");
		PrintWriter out = res.getWriter();
		Connection conn = DataConnection.setDataBase();
		try {
			PreparedStatement stmt = conn.prepareStatement("UPDATE party SET status = ? , "
					+ "rate = ? WHERE party_id = ?");
			stmt.setString(1, status);
			
			stmt.setInt(2 , price);
			stmt.setInt(3, id);
			
			if(stmt.executeUpdate()==1)
			{
				out.println("<script>"
						+ "alert('updation sucessfull................');"
						+ "window.location.href='ManageParty.jsp';"
						+ "</script>");
				System.out.println("updation sucessfully");
				
			}
			else {
				out.println("<script>"
						+ "alert('updation failed................');"
						+ "window.location.href='ManageParty.jsp';"
						+ "</script>");
				System.out.println("updation failed");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}


}
