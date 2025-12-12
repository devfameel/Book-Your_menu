package com.DataOperations;

import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/ManageItems")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) 

public class ManageItems extends HttpServlet
{ 
	protected void doPost(HttpServletRequest request , HttpServletResponse res) throws IOException, ServletException {

			String foodName = request.getParameter("foodName");
			String foodDes = request.getParameter("foodDescription");
			String category = request.getParameter("category");
			int price = Integer.parseInt(request.getParameter("price"));
			jakarta.servlet.http.Part filepart = request.getPart("img");
			InputStream ins = (filepart != null)?filepart.getInputStream():null;
			
			res.setContentType("text/html");
			PrintWriter out = res.getWriter();
			

		
	

		
		Connection conn = DataConnection.setDataBase();
		try {
			PreparedStatement stmt = conn.prepareStatement("INSERT INTO menu(food_name , description , category , food_rate ,food_img)"
					+ "VALUES(?,?,?,?,?)");
			stmt.setString(1, foodName);
			stmt.setString(2, foodDes);
			stmt.setString(3, category);
			stmt.setInt(4, price);
			stmt.setBlob(5, ins);
			
			if(stmt.executeUpdate()==1)
			{
				System.out.println("item added............");
				out.println("<script>"
						+ "alert('item addedddd..............');"
						+ "window.location.href='ManageMenu.jsp';"
						+ "</script>");
				
				
				
				
			}
			else {
				System.out.println(" item add failed...................");
				out.println("<script>"
						+ "alert('item addedddd failed..............');"
						+ "window.location.href='ManageMenu.jsp';"
						+ "</script>");
		
				
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		//conn.close();
	
	}	
	
}
