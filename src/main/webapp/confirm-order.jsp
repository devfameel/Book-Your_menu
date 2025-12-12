<%@page import="java.io.ByteArrayOutputStream"%>
<%@ page import="java.io.ByteArrayInputStream" %>
<%@page import="com.google.zxing.common.BitMatrix"%>
<%@page import="com.google.zxing.qrcode.QRCodeWriter"%>
<%@page import="com.google.zxing.qrcode.encoder.QRCode"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.DataOperations.DataConnection"%>
<%@page import="java.sql.Connection"%>
<%@ page import="java.awt.image.BufferedImage" %>
<%@ page import="javax.imageio.ImageIO" %>
<%@ page import="java.io.File" %>
<%@ page import="com.google.zxing.BarcodeFormat" %>
<%@ page import="com.google.zxing.MultiFormatWriter" %>
<%@ page import="com.google.zxing.common.BitMatrix" %>
<%@ page import="com.google.zxing.client.j2se.MatrixToImageWriter" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    

    
    <%
    
    QRCodeWriter qrwriter = new QRCodeWriter();
    
    if(request.getMethod().equalsIgnoreCase("post"))
    {
    	if(request.getParameter("foodid")!=null)
    	{
    		
    	
	     int food_id = Integer.parseInt(request.getParameter("foodid"));
	     int qty = Integer.parseInt(request.getParameter("qty"));
	     int total = Integer.parseInt(request.getParameter("total"));
	     
	    int userid = (int) session.getAttribute("user_id");
	    
	    Connection conn = DataConnection.setDataBase();
    	String action = request.getParameter("method");
    	
    	
    	String foodidstr = String.valueOf(food_id);
    	String qtystr = String.valueOf(qty);
    	String totalstr = String.valueOf(total);
    	String useridstr =  String.valueOf(userid);
    	
    	String datas = "Food id" + foodidstr+"/n"
    			+"Quantity " + qtystr +"/n"
    			+"Total Amound" + totalstr + "/n"
    			+"User Id " + useridstr + "/n";
    	
    	
    	BitMatrix bitmatrix = qrwriter.encode(datas, BarcodeFormat.QR_CODE, 200, 200);
    	ByteArrayOutputStream baos = new ByteArrayOutputStream();
    	  MatrixToImageWriter.writeToStream(bitmatrix, "png", baos);
    	    byte[] qrImage = baos.toByteArray();
    	    ByteArrayInputStream qrStream = new ByteArrayInputStream(qrImage);
    	if(action.equals("cod"))
    	{

    	    PreparedStatement stmt = conn.prepareStatement("INSERT INTO orders(food_id , user_id , quantity"
    	    		+", status , total_amound , Payment_method , qr_code , party_id) VALUES (?,?,?,?,?,?,?,?)");
    	    stmt.setInt(1, food_id);
    	    stmt.setInt(2, userid);
    	    stmt.setInt(3, qty);
    	    stmt.setString(4, "Booked");
    	    stmt.setInt(5, total);
    	    stmt.setString(6, "card");
    	    stmt.setBinaryStream(7, qrStream);
    	    stmt.setInt(8, 0);
    		if(stmt.executeUpdate()>0)
    		{
    			System.out.println("order sucessfullllll");
    		}
    		
    	}
    	else if(action.equals("paypal"))
    	{
		
    	    PreparedStatement stmt = conn.prepareStatement("INSERT INTO orders(food_id , user_id , quantity"
    	    		+", status , total_amound , Payment_method , qr_code , party_id) VALUES (?,?,?,?,?,?,?,?)");
    	    stmt.setInt(1, food_id);
    	    stmt.setInt(2, userid);
    	    stmt.setInt(3, qty);
    	    stmt.setString(4, "Booked");
    	    stmt.setInt(5, total);
    	    stmt.setString(6, "card");
    	    stmt.setBinaryStream(7, qrStream);
    	    stmt.setInt(8, 0);
    	    if(stmt.executeUpdate()>0){
    	    	System.out.println("order sucessfullllll");
    	    }
    		
    	}
    	else if(action.equals("card"))
    	{

    	    PreparedStatement stmt = conn.prepareStatement("INSERT INTO orders(food_id , user_id , quantity"
    	    		+", status , total_amound , Payment_method , qr_code , party_id) VALUES (?,?,?,?,?,?,?,?)");
    	    stmt.setInt(1, food_id);
    	    stmt.setInt(2, userid);
    	    stmt.setInt(3, qty);
    	    stmt.setString(4, "Booked");
    	    stmt.setInt(5, total);
    	    stmt.setString(6, "card");
    	    stmt.setBinaryStream(7, qrStream);
    	    stmt.setInt(8, 0);
    	    if(stmt.executeUpdate()>0){
    	    	System.out.println("order sucessfullllll");
    	    }
    		
    	}
    	
    	
    

  
     
    }
    	if(request.getParameter("partyid")!=null)
    	{
    		
    	
	     int party_id = Integer.parseInt(request.getParameter("partyid"));
	     int qtyy = Integer.parseInt(request.getParameter("qty"));
	     int totall = Integer.parseInt(request.getParameter("total"));
	     
	    int useridd = (int) session.getAttribute("user_id");
	    
	    Connection conn1 = DataConnection.setDataBase();
    	String actionn = request.getParameter("method");
    	
    	
    	String partyidstr = String.valueOf(party_id);
    	String qtystrr = String.valueOf(qtyy);
    	String totalstrr = String.valueOf(totall);
    	String useridstrr =  String.valueOf(useridd);
    	
    	String datass = "Food id" + partyidstr+"/n"
    			+"Quantity " + qtystrr +"/n"
    			+"Total Amound" + totalstrr + "/n"
    			+"User Id " + useridstrr + "/n";
    	
    	
    	BitMatrix bitmatrixx = qrwriter.encode(datass, BarcodeFormat.QR_CODE, 200, 200);
    	ByteArrayOutputStream baoss = new ByteArrayOutputStream();
    	  MatrixToImageWriter.writeToStream(bitmatrixx, "png", baoss);
    	    byte[] qrImagee = baoss.toByteArray();
    	    ByteArrayInputStream qrStreamm = new ByteArrayInputStream(qrImagee);
    	if(actionn.equals("cod"))
    	{

    	    PreparedStatement stmt1 = conn1.prepareStatement("INSERT INTO orders(food_id,party_id , user_id , quantity"
    	    		+", status , total_amound , Payment_method , qr_code) VALUES (?,?,?,?,?,?,?,?)");
    	    stmt1.setInt(1, 0);
    	    stmt1.setInt(2, party_id);
    	    stmt1.setInt(3, useridd);
    	    stmt1.setInt(4, qtyy);
    	    stmt1.setString(5, "Booked");
    	    stmt1.setInt(6, totall);
    	    stmt1.setString(7, "Cash On Delivery");
    	    stmt1.setBinaryStream(8, qrStreamm);
    		if(stmt1.executeUpdate()>0)
    		{
    			System.out.println("order sucessfullllll");
    		}
    		
    	}
    	else if(actionn.equals("paypal"))
    	{
		
    	    PreparedStatement stmt1 = conn1.prepareStatement("INSERT INTO orders(food_id,party_id , user_id , quantity"
    	    		+", status , total_amound , Payment_method , qr_code) VALUES (?,?,?,?,?,?,?,?)");
    	    stmt1.setInt(1, 0);
    	    stmt1.setInt(2, party_id);
    	    stmt1.setInt(3, useridd);
    	    stmt1.setInt(4, qtyy);
    	    stmt1.setString(5, "Booked");
    	    stmt1.setInt(6, totall);
    	    stmt1.setString(7, "Cash On Delivery");
    	    stmt1.setBinaryStream(8, qrStreamm);
    	    if(stmt1.executeUpdate()>0){
    	    	System.out.println("order sucessfullllll");
    	    }
    		
    	}
    	else if(actionn.equals("card"))
    	{

    	    PreparedStatement stmt1 = conn1.prepareStatement("INSERT INTO orders(food_id,party_id , user_id , quantity"
    	    		+", status , total_amound , Payment_method , qr_code) VALUES (?,?,?,?,?,?,?,?)");
    	    stmt1.setInt(1, 0);
    	    stmt1.setInt(2, party_id);
    	    stmt1.setInt(3, useridd);
    	    stmt1.setInt(4, qtyy);
    	    stmt1.setString(5, "Booked");
    	    stmt1.setInt(6, totall);
    	    stmt1.setString(7, "Cash On Delivery");
    	    stmt1.setBinaryStream(8, qrStreamm);
    	    if(stmt1.executeUpdate()>0){
    	    	System.out.println("order sucessfullllll");
    	    }
    	    
    	    
    	    
    		
    	}
    	
    PreparedStatement upd = conn1.prepareStatement("UPDATE party SET availabe_table = ? WHERE party_id = ?");
    upd.setInt(1, qtyy);
    upd.setInt(2, party_id);
    upd.executeUpdate();
    

  
     
    }
    }
    
     
    %>

    
    
    
    
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>