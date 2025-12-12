package com.DataOperations;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class ShowPartyForUser {
	
	public ArrayList<Object[]> showDatas() throws IOException
	{
		ArrayList<Object[]> datas = new ArrayList<Object[]>();
		Connection conn = DataConnection.setDataBase();
		try {
			Statement stmt = conn.createStatement();
			ResultSet rs = stmt.executeQuery("select * from party");
			
			while(rs.next())
			{
				String name = rs.getString("party_name");
				int price = rs.getInt("rate");
				String date = rs. getString("party_date");
				String status = rs.getString("status");
				String des_1 = rs.getString("description");
				String des_2 = rs.getString("description_2");
				String des_3 = rs. getString("description_3");
				int seat = rs.getInt("availabe_table");
				Blob blob = rs.getBlob("party_img");
				InputStream imgBytes = blob.getBinaryStream();
				byte[] img = imgBytes.readAllBytes();
				int id = rs.getInt("party_id");
				
				Object row[] = {
						name , price , date , status , des_1 , des_2 , des_3 , seat , img , id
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
