package com.DataOperations;

import java.security.Timestamp;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class ManagePartyOrder {
	public ArrayList<Object[]> showPartOrder()
	{
		ArrayList<Object[]> datas = new ArrayList<Object[]>();
		Connection conn = DataConnection.setDataBase();
        Statement stmt;
		try {
			stmt = conn.createStatement();
	       
	        ResultSet rs1 = stmt.executeQuery(
	        	    "SELECT o.order_id, u.user_name, p.party_name, o.quantity, o.order_date, " +
	        	    "o.total_amound, o.Payment_method, o.status " +
	        	    "FROM orders o " +
	        	    "JOIN user u ON o.user_id = u.user_id " +
	        	    "JOIN party p ON o.party_id = p.party_id " +  
	        	    "WHERE o.party_id > 0" 
	        	);
	        while(rs1.next())
	        {
   				java.sql.Timestamp orderDatee = rs1.getTimestamp("order_date");

				// Convert it to a readable format
				java.text.SimpleDateFormat sdff = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
				String formattedDatee = sdff.format(orderDatee);
				
				
	
        int id = rs1.getInt("order_id");
        String usrname = rs1.getString("user_name"); 
        String partyname = rs1.getString("party_name") ;
       int amound = rs1.getInt("total_amound");
       String status = rs1.getString("status") ;
     String pay =  rs1.getString("Payment_method");

     System.out.println(id + usrname +partyname + amound + status + pay);
     
     Object[] row = {
    		 id , usrname , partyname , amound , status , pay , formattedDatee
     };
     datas.add(row);
        
        
        
	        }
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

        	return datas;	
	}
	
}
