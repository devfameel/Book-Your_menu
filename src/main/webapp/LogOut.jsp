<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout - Food Admin</title>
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
        .logout-container {
            background:#fff; border-radius:15px; padding:40px; box-shadow:0 6px 16px rgba(0,0,0,.1);
            max-width: 500px; margin: 60px auto; text-align:center;
        }
        .logout-icon {font-size: 4rem; color:#E63946; margin-bottom:20px;}
        .btn-logout {background:#E63946; border:none; padding:10px 30px; font-weight:600;}
        .btn-logout:hover {background:#1D3557;}
        .btn-stay {background:#6c757d; border:none;}
        .auto-redirect {font-size:0.9rem; color:#6c757d; margin-top:20px;}
        @media (max-width:768px){
            .sidebar {width:100%; height:auto; position:relative;}
            .main-content {margin-left:0; padding:15px;}
            .logout-container {margin:20px; padding:25px;}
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
        <a href="ManageUser.jsp"><i class="fas fa-users me-2"></i> Manage Users</a>

        <a href=""class="active"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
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
                <li><a class="dropdown-item text-danger" href="logout.html">Logout</a></li>
            </ul>
        </div>
    </div>

    <!-- Logout Confirmation -->
    <div class="container-fluid mt-5">
        <div class="logout-container">
            <i class="fas fa-sign-out-alt logout-icon"></i>
            <h3>Ready to Logout?</h3>
            <p class="text-muted mb-4">
                You are about to end your admin session. All unsaved changes will be lost.
            </p>
            <div class="d-flex justify-content-center gap-3 flex-wrap">
                <button class="btn btn-logout text-white" onclick="confirmLogout()">
                    <i class="fas fa-check me-2"></i> Yes, Log Me Out
                </button>
                <a href="#" class="btn btn-stay text-white">
                    <i class="fas fa-arrow-left me-2"></i> Stay Logged In
                </a>
            </div>
            <p class="auto-redirect mt-4">
                Auto-redirecting to login in <span id="countdown">5</span> seconds...
            </p>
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

<script>
    // Auto countdown + redirect
    let timeLeft = 5;
    const countdownEl = document.getElementById('countdown');
    const timer = setInterval(() => {
        timeLeft--;
        countdownEl.textContent = timeLeft;
        if (timeLeft <= 0) {
        		
            clearInterval(timer);
            window.location.href = 'index.jsp'; // Replace with your login page
        }
    }, 1000);

    // Confirm logout (clears session, then redirects)
    function confirmLogout() {
        // In real app: clear sessionStorage, localStorage, cookies
        				session.setAttribute("user_id", "");
				session.setAttribute("user_name", "");
        sessionStorage.clear();
        localStorage.removeItem('authToken');
        alert('You have been logged out successfully.');
        window.location.href = 'index.html';
    }
</script>

</body>
</html>