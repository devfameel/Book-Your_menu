package com.DataOperations;

import java.io.IOException;
import java.io.OutputStream;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/orderdDetails")
public class orderdDetails extends HttpServlet
{
	protected void doGet(HttpServletRequest req , HttpServletResponse res) throws IOException {
	int orderid = Integer.parseInt(req.getParameter("oid"));
	
		 	Connection conn = DataConnection.setDataBase();
	 
		
             PreparedStatement stmt;
			try {
				stmt = conn.prepareStatement("SELECT qr_code FROM orders WHERE order_id = ?");
	            stmt.setInt(1, orderid);
	            ResultSet rs = stmt.executeQuery();
	            if(rs.next()) {
					Blob blob = rs.getBlob("qr_code");
					byte[] qrcode = blob.getBytes(1, (int)blob.length());
					res.setContentType("image/png");
					res.setHeader("Content-Disposition", "attachment; filename=\"QRCode_" + orderid + ".png\"");
					OutputStream out = res.getOutputStream();
					out.write(qrcode);        out.flush();
	                out.close();
	                res.sendRedirect("MyOrder.jsp");
	            } 
	            else {
	                res.getWriter().println("QR code not found for this user.");
	            }
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}


     }
}

             