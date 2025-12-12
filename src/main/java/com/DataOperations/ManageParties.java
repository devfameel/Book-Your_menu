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

@WebServlet("/ManageParties")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) 

public class ManageParties extends HttpServlet{
	protected void doPost(HttpServletRequest request , HttpServletResponse res) throws IOException, ServletException {

		String partyName = request.getParameter("foodName");
		String partyDes_1 = request.getParameter("foodDescription_1");
		String partyDes_2= request.getParameter("foodDescription_2");
		String partyDes_3 = request.getParameter("foodDescription_3");
		
		int price = Integer.parseInt(request.getParameter("price"));
		int tableCount = Integer.parseInt(request.getParameter("totaltable"));
				
		
		jakarta.servlet.http.Part filepart = request.getPart("img");
		InputStream ins = (filepart != null)?filepart.getInputStream():null;
		
		res.setContentType("text/html");
		PrintWriter out = res.getWriter();
		String party_date = request.getParameter("date");
		

	


	
	Connection conn = DataConnection.setDataBase();
	try {
		PreparedStatement stmt = conn.prepareStatement("INSERT INTO party(party_name , description , description_2 , description_3 , availabe_table , rate , party_date ,party_img)"
				+ "VALUES(?,?,?,?,?,?,?,?)");
		stmt.setString(1, partyName);
		stmt.setString(2,  partyDes_1);
		stmt.setString(3,  partyDes_2);
		stmt.setString(4,  partyDes_3);
		stmt.setInt(5, tableCount);
		stmt.setInt(6, price);
		stmt.setString(7, party_date);
		stmt.setBlob(8, ins);
		
		if(stmt.executeUpdate()==1)
		{
			System.out.println("item added............");
			out.println("<script>"
					+ "alert('item addedddd..............');"
					+ "window.location.href='ManageParty.jsp';"
					+ "</script>");
			
			
			
			
		}
		else {
			System.out.println(" item add failed...................");
			out.println("<script>"
					+ "alert('item addedddd failed..............');"
					+ "window.location.href='ManageParty.jsp';"
					+ "</script>");
	
			
		}
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	//conn.close();

}	

}
