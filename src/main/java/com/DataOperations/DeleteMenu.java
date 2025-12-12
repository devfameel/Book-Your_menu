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
@WebServlet("/DeleteMenu")
public class DeleteMenu extends HttpServlet {
	protected void doPost(HttpServletRequest req , HttpServletResponse res) throws IOException {
		res.setContentType("text/html");
		int id =Integer.parseInt(req.getParameter("id")) ;
		PrintWriter out = res.getWriter();
		Connection conn = DataConnection.setDataBase();
		try {
			PreparedStatement stmt = conn.prepareStatement("DELETE FROM menu WHERE food_id = ?");
			stmt.setInt(1, id);

			if(stmt.executeUpdate()==1)
			{
				out.println("<script>"
						+ "alert('Deletion sucessfull................');"
						+ "window.location.href='ManageMenu.jsp';"
						+ "</script>");
				System.out.println("Deletion sucessfully");
				
			}
			else {
				out.println("<script>"
						+ "alert('Deletion failed................');"
						+ "window.location.href='ManageMenu.jsp';"
						+ "</script>");
				System.out.println("Deletion failed");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}		
}

}
