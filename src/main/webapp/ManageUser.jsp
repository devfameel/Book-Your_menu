<!DOCTYPE html>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="com.DataOperations.DataConnection"%>
<%@page import="java.sql.Connection"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Admin Dashboard</title>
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
        .sidebar .active {background:#1D3557;}
        .main-content {margin-left:250px; padding:20px;}
        .topbar {background:#1D3557; color:#F1FAEE; padding:10px 20px; display:flex; justify-content:space-between; align-items:center;}
        .table-container {background:#fff; border-radius:10px; padding:20px; box-shadow:0 4px 8px rgba(0,0,0,.1);}
        .table th, .table td {vertical-align:middle;}
        .badge {font-size:.85rem;}
        .btn-primary {background:#E63946; border-color:#E63946;}
        .btn-primary:hover {background:#1D3557; border-color:#1D3557;}
        .modal-content {border-radius:10px;}
        .avatar-sm {width: 40px; height: 40px; object-fit: cover; border-radius: 50%; border: 2px solid #E63946;}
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
        
        <a href="ManageOrder.jsp"><i class="fas fa-box me-2"></i> Manage Orders</a>
        <a href="#"class="active"><i class="fas fa-users me-2"></i> Manage Users</a>

        <a href="LogOut.jsp"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </div>

<!-- Main Content -->
<div class="main-content">

    <!-- Topbar -->
    <div class="topbar">

        <div class="dropdown">
            <button class="btn btn-light dropdown-toggle" type="button" data-bs-toggle="dropdown">
                Admin <i class="fas fa-user-circle"></i>
            </button>
            <ul class="dropdown-menu dropdown-menu-end">

            </ul>
        </div>
    </div>

    <!-- Manage Users Content -->


        <!-- Users Table -->
        <div class="table-container">
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>User ID</th>
                          
                            <th>Name</th>
                            <th>Email</th>
                           
                            <th>Role</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    
                    <%
                    			Connection conn = DataConnection.setDataBase();
                    			Statement stmt = conn.createStatement();
                    			ResultSet rs = stmt.executeQuery("SELECT * FROM user");
                    			while(rs.next())
                    			{
                    				int id = rs.getInt("user_id");
                    				String name = rs.getString("user_name");
                    				String email = rs.getString("user_email");
                    				String status = rs.getString("user_status");
                    				
                    				String role = rs.getString("user_role");
                   
                    %>
					
					<tr>
                            <td><%=id %></td>
                            
                            <td><%=name %></td>
                            <td><%=email %></td>
                           
                            <td><span class="badge bg-primary"><%=role %></span></td>
                            <td><span class="badge bg-success"><%=status %></span></td>
                            <td>
                                <button type ="submit" name = "action"value="show" class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#editUserModal">
                                    <i class="fas fa-edit"></i>
                                </button>
                                <button type ="submit" name = "action"value="show" class="btn btn-sm btn-danger" data-bs-toggle="modal" data-bs-target="#deleteUserModal">
                                    <i class="fas fa-trash"></i>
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


<!-- Add User Modal -->




<!-- Edit User Modal -->
<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editUserModalLabel">Edit User</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form action="ManageUser" method="post">
                    <div class="mb-3">
                        <label for="editName" class="form-label">ID of the User to be Updated</label>
                        <input type="number" name="id" class="form-control" id="editName" value="" required>
                    </div>



                    <div class="mb-3">
                        <label for="editRole" class="form-label">Role</label>
                        <select class="form-select" name="role" id="editRole">
                            <option value="Admin" selected>Admin</option>
                            <option value="Customer">Customer</option>
                            <option value="Delivery Staff">Delivery Staff</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="editStatus" class="form-label">Status</label>
                        <select class="form-select" name="status" id="editStatus">
                            <option value="Active" selected>Active</option>
                            <option value="Inactive">Inactive</option>
                        </select>
                    </div>
                     <div class="modal-footer">
               			 <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
               			 <button type="submit" class="btn btn-primary">Save Changes</button>
            			</div>
                </form>
            </div>

        </div>
    </div>
</div>

<!-- Delete User Modal -->
<div class="modal fade" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteUserModalLabel">Delete User</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
                <form action="DeleteUser" method="post">
                    <div class="mb-3">
                        <label for="editName" class="form-label">ID of the User to be Deleted</label>
                        <input type="number" name="id" class="form-control" id="editName" value="" required>
                    </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-danger">Delete User</button>
            </div>
                 </form>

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