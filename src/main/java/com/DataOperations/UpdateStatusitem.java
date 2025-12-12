package com.DataOperations;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/UpdateStatusitem")
public class UpdateStatusitem extends HttpServlet {
	protected void doPost(HttpServletRequest req , HttpServletResponse res) {
		int id = Integer.parseInt(req.getParameter("id"));
		String status = req.getParameter("status");
		PrintWriter out = res.getWriter();
		res.setContentType("text/html");
		Connection conn = DataConnection.setDataBase();
		try {
			PreparedStatement stmt = conn.prepareStatement("UPDATE orders SET status = ? "
					+ " WHERE order_id = ?");
			stmt.setString(1, status);
			
			stmt.setInt(2 , id);
			
			
			if(stmt.executeUpdate()==1)
			{
				out.println("<script>"
						+ "alert('updation sucessfull................');"
						+ "window.location.href='ManageOrder.jsp';"
						+ "</script>");
				System.out.println("updation sucessfully");
				
			}
			else {
				out.println("<script>"
						+ "alert('updation failed................');"
						+ "window.location.href='ManageOrder.jsp';"
						+ "</script>");
				System.out.println("updation failed");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
