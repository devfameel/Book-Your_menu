<!DOCTYPE html>
<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.DataOperations.DataConnection"%>
<%@page import="java.sql.Connection"%>
<%@ page import="java.sql.Timestamp, java.text.SimpleDateFormat" %>
<%@page import="com.DataOperations.*" %>
<html lang="en">

<%
	Connection conn = DataConnection.setDataBase();
	
%>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders - Admin Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <!-- Google Fonts: Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
          integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw=="
          crossorigin="anonymous" referrerpolicy="no-referrer"/>
    <style>
        body {font-family: 'Poppins', sans-serif; background:#F1FAEE; color:#1D3557;}
        .sidebar {background:#E63946; height:100vh; position:fixed; top:0; left:0; width:250px; padding-top:20px; transition:.3s;}
        .sidebar a {color:#F1FAEE; padding:15px; display:block; text-decoration:none; font-size:16px;}
        .sidebar a:hover, .sidebar a.active {background:#1D3557;}
        .main-content {margin-left:250px; padding:20px;}
        .topbar {background:#1D3557; color:#F1FAEE; padding:10px 20px; display:flex; justify-content:space-between; align-items:center;}
        .table-container {background:#fff; border-radius:10px; padding:20px; box-shadow:0 4px 8px rgba(0,0,0,.1);}
        .table th, .table td {vertical-align:middle;}
        .badge {font-size:.85rem;}
        .btn-primary {background:#E63946; border-color:#E63946;}
        .btn-primary:hover {background:#1D3557; border-color:#1D3557;}
        .modal-content {border-radius:10px;}
        @media (max-width:768px){
            .sidebar {width:100%; height:auto; position:relative;}
            .main-content {margin-left:0;}
        }
    </style>
</head>
<body>

<!-- Sidebar -->
    <div class="sidebar">
        <h4 class="text-center text-white mb-4">Food Admin</h4>
       
        <a href="ManageMenu.jsp"><i class="fas fa-utensils me-2"></i> Manage Menu</a>
        <a href="ManageParty.jsp"><i class="fas fa-utensils me-2"></i> Manage Party</a>
        <a href="#"class="active"><i class="fas fa-box me-2"></i> Manage Orders</a>
        <a href="ManageUser.jsp"><i class="fas fa-users me-2"></i> Manage Users</a>

        <a href="LogOut.jsp"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </div>

<!-- Main Content -->
<div class="main-content">




<%
	Connection conn1= DataConnection.setDataBase();
	
%>
    <!-- Topbar -->
    <div class="topbar">

        <div class="dropdown">
            <button class="btn btn-light dropdown-toggle" >
                Ordered Items 
            </button>
 
        </div>
    </div>

    <!-- Manage Orders Content -->
    <div class="container-fluid mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Manage Orders</h2>

        </div>

        <!-- Orders Table -->
        <div class="table-container">
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Items</th>
                            
                            <th>Total</th>
                            <th>Status</th>
                            <th>Payment Method</th>
                            <th>Order Date</th>
                           
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    
                    <%		Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(
                    	    "SELECT o.order_id, u.user_name, f.food_name, " +
                    	    	    "o.quantity, o.order_date, o.total_amound, o.Payment_method, o.status " +
                    	    	    "FROM orders o " +
                    	    	    "JOIN user u ON o.user_id = u.user_id " +
                    	    	    "JOIN menu f ON o.food_id = f.food_id "
                    	    	   
                    	);
                    			while(rs.next())
                    			{
                    				Timestamp orderDate = rs.getTimestamp("order_date");

                    				// Convert it to a readable format
                    				java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                    				String formattedDate = sdf.format(orderDate);
                    				
                    				%>
                    		<tr>
                            <td><%=rs.getInt("order_id") %></td>
                            <td><%=rs.getString("user_name") %></td>
                            <td><%=rs.getString("food_name")%>
                          
                          
                            <td><%=rs.getInt("total_amound")%></td>
                            <td><span class="badge bg-success"><%=rs.getString("status") %></span></td>
                            <td><span class="badge bg-success"><%=rs.getString("Payment_method") %></span></td>
                            
                            
                            <td><%=formattedDate%></td>
                           
                            <td>

                                <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#updateStatusModal">
                                    <i class="fas fa-edit"></i>
                                </button>
                            </td>
                        </tr>
                    				<% 
                    			}
                    
                    %>


                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>



<!-- Update Status Modal -->
<div class="modal fade" id="updateStatusModal" tabindex="-1" aria-labelledby="updateStatusModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="updateStatusModalLabel">Update Order Status</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form action = "UpdateStatusitem" method = "post">
                    <div class="mb-3">
                        <label for="statusNote" class="form-label">Order Id</label>
                        <input type="number" name = "id" class="form-control" id="statusNote" rows="2" placeholder="Enter the Id"></textarea>
                    </div>
                    <div class="mb-3">
                        <label for="orderStatus" class="form-label">New Status</label>
                        <select class="form-select" name ="status" id="orderStatus">
                            <option value="Pending">Pending</option>
                            <option value="Confirmed">Confirmed</option>
                            <option value="Preparing">Preparing</option>
                            <option value="Out for Delivery">Out for Delivery</option>
                            <option value="Delivered">Delivered</option>
                            <option value="Cancelled">Cancelled</option>
                        </select>
                    </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-primary">Update Status</button>
            </div>
                </form>
            </div>

        </div>
    </div>
</div>







<!-- Update Status Modal -->
<div class="modal fade" id="updateStatusModal" tabindex="-1" aria-labelledby="updateStatusModalLabel" aria-hidden="true">
   
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="updateStatusModalLabel">Update Order Status</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form>
                    <div class="mb-3">
                        <label for="orderStatus" class="form-label">New Status</label>
                        <select class="form-select" id="orderStatus">
                            <option value="Pending">Pending</option>
                            <option value="Confirmed">Confirmed</option>
                            <option value="Preparing">Preparing</option>
                            <option value="Out for Delivery">Out for Delivery</option>
                            <option value="Delivered">Delivered</option>
                            <option value="Cancelled">Cancelled</option>
                        </select>
                    </div>
       
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary">Update Status</button>
            </div>
        </div>

</div>




<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
        integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
        crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
        integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
        crossorigin="anonymous"></script>
</body>
</html>