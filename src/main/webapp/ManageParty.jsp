<!DOCTYPE html>
<%@page import="java.util.Base64"%>
<%@page import="java.sql.Blob"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.DataOperations.DataConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.DataOperations.ManageItems"%>
<%@page import="java.io.InputStream"%>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Menu - Admin Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <!-- Google Fonts: Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #F1FAEE;
            color: #1D3557;
        }
        .sidebar {
            background-color: #E63946;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            width: 250px;
            padding-top: 20px;
            transition: all 0.3s;
        }
        .sidebar a {
            color: #F1FAEE;
            padding: 15px;
            display: block;
            text-decoration: none;
            font-size: 16px;
        }
        .sidebar a:hover {
            background-color: #1D3557;
        }
        .sidebar .active {
            background-color: #1D3557;
        }
        .main-content {
            margin-left: 250px;
            padding: 20px;
        }
        .topbar {
            background-color: #1D3557;
            color: #F1FAEE;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .table-container {
            background-color: #fff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .table th, .table td {
            vertical-align: middle;
        }
        .table img {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 5px;
        }
        .btn-primary {
            background-color: #E63946;
            border-color: #E63946;
        }
        .btn-primary:hover {
            background-color: #1D3557;
            border-color: #1D3557;
        }
        .modal-content {
            border-radius: 10px;
        }
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }
            .main-content {
                margin-left: 0;
            }
            .table-responsive {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <h4 class="text-center text-white mb-4">Food Admin</h4>
        
        <a href="ManageMenu.jsp" ><i class="fas fa-utensils me-2"></i> Manage Menu</a>
        <a href="#"class="active"><i class="fas fa-utensils me-2"></i> Manage Party</a>
        <a href="ManageOrder.jsp"><i class="fas fa-box me-2"></i> Manage Orders</a>
        <a href="ManageUser.jsp"><i class="fas fa-users me-2"></i> Manage Users</a>

        <a href="LogOut.jsp"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Topbar -->
        <div class="topbar">
            <div class="search-box">
                <input type="text" class="form-control" placeholder="Search...">
            </div>
            <div class="dropdown">
                <button class="btn btn-light dropdown-toggle" type="button" data-bs-toggle="dropdown">
                    Admin <i class="fas fa-user-circle"></i>
                </button>
                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="#">Profile</a></li>
                    <li><a class="dropdown-item" href="#">Logout</a></li>
                </ul>
            </div>
        </div>

        <!-- Manage Menu Content -->
        <div class="container-fluid mt-4">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h2>Manage Party</h2>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addItemModal">
                    <i class="fas fa-plus me-2"></i> Add New Item
                </button>
            </div>

            <!-- Menu Items Table -->
            <div class="table-container">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Party ID</th>
                                <th>Name</th>
                                <th>Table Count</th>
                                <th>Date</th>
                                <th>Price</th>
                                <th>Image</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                        	Connection conn = DataConnection.setDataBase();
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM party");
                        while(rs.next())
                        {
                        		int id = rs.getInt("party_id");
                        		String name = rs.getString("party_name");
                        		String date = rs.getString("party_date");
                        		int table = rs.getInt("availabe_table");
                        		int price = rs.getInt("rate");
                        		Blob blop = rs.getBlob("party_img");
                        		byte[] imgdata = blop.getBytes(1, (int)blop.length());
                        		String img = Base64.getEncoder().encodeToString(imgdata);
                        		
                        		%>
                        		
                            <tr>
                                <td><%=id%></td>
                                <td><%=name%></td>
                                <td><%=table%></td>
                                <td><%=date%></td>
                                <td>$<%=price%></td>
                                <td><img src="data:image/jpeg;base64,<%=img%>" alt="food"></td>
                                <td>
                                    <button class="btn btn-sm btn-primary me-2" data-bs-toggle="modal" data-bs-target="#editItemModal"><i class="fas fa-edit"></i></button>
                                    <button class="btn btn-sm btn-danger  me-2" data-bs-toggle="modal" data-bs-target="#deleteUserModal"><i class="fas fa-trash"></i></button>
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

    <!-- Add New Item Modal -->
    <div class="modal fade" id="addItemModal" tabindex="-1" aria-labelledby="addItemModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="addItemModalLabel">Add New Prty</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action = "ManageParties" method = "post" enctype="multipart/form-data">
                        <div class="mb-3">
                            <label for="foodName" class="form-label">Party Name</label>
                            <input type="text" name = "foodName"class="form-control" id="foodName" placeholder="Enter Party name" required>
                        </div>
                        <div class="mb-3">
                            <label for="foodDescription" class="form-label">Description-1</label>
                            <textarea class="form-control" name = "foodDescription_1" id="foodDescription" rows="3" placeholder="Enter description_1"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="foodDescription" class="form-label">Description_2</label>
                            <textarea class="form-control" name = "foodDescription_2" id="foodDescription" rows="3" placeholder="Enter description-2"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="foodDescription" class="form-label">Description-3</label>
                            <textarea class="form-control" name = "foodDescription_3" id="foodDescription" rows="3" placeholder="Enter description-3"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="foodDescription" class="form-label">Total Table</label>
                            <input type="number" name = "totaltable" class="form-control" id="foodPrice" placeholder="Enter Table Count" step="0.01" required>
                        </div>

                        <div class="mb-3">
                            <label for="foodPrice" class="form-label">Price</label>
                            <input type="number" name = "price" class="form-control" id="foodPrice" placeholder="Enter price" step="0.01" required>
                        </div>
                        <div class="mb-3">
                            <label for="foodPrice" class="form-label">Date</label>
                            <input type="text" name = "date" class="form-control" id="foodPrice" placeholder="Type Party Date" step="0.01" required>
                        </div>
                        <div class="mb-3">
                            <label for="foodImage" class="form-label">Upload Image</label>
                            <input type="file" name = "img" class="form-control" id="foodImage" accept="image/*">
                        </div>
                      	<div class="modal-footer">
                    			<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    			<button type="submit" class="btn btn-primary">Save Item</button>
                			</div>
                    </form>
                </div>

            </div>
        </div>
    </div>
    
   
  



	<!-- Edit Item Modal (Reuses same form for simplicity) -->
    <div class="modal fade" id="editItemModal" tabindex="-1" aria-labelledby="editItemModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="editItemModalLabel">Edit Food Item</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action ="UpdatePartie" method ="post">

                        <div class="mb-3">
                            <label for="editFoodPrice" class="form-label">Id</label>
                            <input type="number" name = "id" class="form-control" id="editFoodPrice" placeholder="Enter id " step="0.01" required>
                        </div>


                        <div class="mb-3">
                            <label for="editFoodPrice" class="form-label">Price</label>
                            <input type="number" name = "price" class="form-control" id="editFoodPrice" placeholder="Enter price" step="0.01" required>
                        </div>
                        <div class="mb-3">
                            <label for="foodCategory" class="form-label">Status</label>
                            <select class="form-select" name="status" id="foodCategory" required>
                                <option value="" disabled selected>Select</option>
                               
                                <option value="Ongoing">Ongoing</option>
                                <option value=" Available"> Available</option>
                                <option value="NotAvailable">Not Available</option>
                                <option value="OutofSlot">Out of Slot</option>
                            </select>
                        </div>                        
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="submit" class="btn btn-primary">Update Item</button>
                </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
    
    <!-- Delete model -->
    <div class="modal fade" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteUserModalLabel">Delete Party</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
                <form action="DeleteParty" method="post">
                    <div class="mb-3">
                        <label for="editName" class="form-label">ID of the Party to be Deleted</label>
                        <input type="number" name="id" class="form-control" id="editName" value="" required>
                    </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-danger">Delete Party</button>
            </div>
                 </form>

        </div>
    </div>
</div>

    <!-- Bootstrap 5 JS and Popper -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
</body>
</html>