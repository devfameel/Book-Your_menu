<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Restaurantly - Login & Signup</title>

  <!-- Google Fonts (same as Restaurantly) -->
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Poppins', sans-serif;
      background: url('https://images.unsplash.com/photo-1517248135467-2c7ed3ec8956?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
      background-size: cover;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      position: relative;
    }

    body::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0; bottom: 0;
      background: rgba(0, 0, 0, 0.45);
      z-index: 1;
    }

    .container {
      position: relative;
      z-index: 2;
      background: rgba(255, 255, 255, 0.95);
      max-width: 420px;
      width: 100%;
      border-radius: 16px;
      box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
      overflow: hidden;
      backdrop-filter: blur(10px);
    }

    .form-wrapper {
      padding: 45px 35px;
      text-align: center;
      transition: transform 0.5s ease, opacity 0.5s ease;
    }

    .logo {
      font-family: 'Playfair Display', serif;
      font-size: 36px;
      color: #d4a373;
      margin-bottom: 8px;
      font-weight: 700;
    }

    .tagline {
      font-size: 15px;
      color: #555;
      margin-bottom: 30px;
      font-weight: 400;
    }

    h2 {
      font-family: 'Playfair Display', serif;
      font-size: 30px;
      color: #333;
      margin-bottom: 10px;
    }

    p.subtitle {
      color: #777;
      font-size: 14.5px;
      margin-bottom: 28px;
    }

    .input-group {
      position: relative;
      margin-bottom: 22px;
    }

    .input-group input {
      width: 100%;
      padding: 15px 18px;
      border: 1.5px solid #e0e0e0;
      border-radius: 10px;
      font-size: 15px;
      background: #fdfdfd;
      transition: all 0.3s ease;
    }

    .input-group input:focus {
      outline: none;
      border-color: #d4a373;
      background: white;
      box-shadow: 0 0 0 4px rgba(212, 163, 115, 0.2);
    }

    .input-group label {
      position: absolute;
      left: 18px;
      top: 15px;
      font-size: 15px;
      color: #aaa;
      pointer-events: none;
      transition: all 0.3s ease;
      font-weight: 500;
    }

    .input-group input:focus ~ label,
    .input-group input:valid ~ label {
      top: -11px;
      left: 14px;
      font-size: 12.5px;
      background: white;
      padding: 0 8px;
      color: #d4a373;
      font-weight: 600;
    }

    button.primary {
      width: 100%;
      padding: 15px;
      background: #d4a373;
      color: white;
      border: none;
      border-radius: 10px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: 0.3s ease;
      margin-top: 10px;
      letter-spacing: 0.5px;
    }

    button.primary:hover {
      background: #c08b56;
      transform: translateY(-2px);
    }

    .switch-text {
      margin-top: 28px;
      font-size: 14.5px;
      color: #666;
    }

    .switch-text a {
      color: #d4a373;
      text-decoration: none;
      font-weight: 600;
    }

    .switch-text a:hover {
      text-decoration: underline;
    }

    /* Main Page Buttons (like "Our Menu" / "Book a Table") */
    .main-buttons {
      display: flex;
      gap: 16px;
      margin-top: 35px;
      justify-content: center;
    }

    .main-btn {
      flex: 1;
      padding: 14px;
      border: 2px solid #d4a373;
      background: transparent;
      color: #d4a373;
      border-radius: 10px;
      font-weight: 600;
      font-size: 15px;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .main-btn:hover {
      background: #d4a373;
      color: white;
      transform: translateY(-2px);
    }

    /* Form Visibility */
    #signupForm {
      display: none;
    }

    .active {
      display: block;
      animation: fadeIn 0.5s ease;
    }
    #error{
    		display: none;
    		color:red;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* Responsive */
    @media (max-width: 480px) {
      .container { margin: 15px; padding: 20px; }
      .main-buttons { flex-direction: column; }
    }
  </style>
</head>
<body>

  <div class="container">


    <!-- Signup Form -->
    <div id="signupForm" class="form-wrapper">
      <div class="logo">Restaurantly</div>
      <p class="tagline">Create your account</p>
      <h2>Sign Up</h2>
      <p class="subtitle">Start your journey with us</p>

      <form action = "StoreRegisterData" method ="post">
        <div class="input-group">
          <input type="text" name = "name" required  />
          <label>Full Name</label>
        </div>
        <div class="input-group">
          <input type="email" name = "email" required />
          <label>Email Address</label>
        </div>
        <div class="input-group">
          <input type="password" name = "password" required />
          <label>Password</label>
        </div>
        <button type="submit" class="primary">Create Account</button>
      </form>

      <p class="switch-text">
        Already have an account? <a href="#" onclick="showLogin()">Login here</a>
      </p>
      <p id="error">Invalied input....</p>
    </div>

    <!-- Login Form -->
    <div id="loginForm" class="form-wrapper">
      <div class="logo">Restaurantly</div>
      <p class="tagline">Welcome back!</p>
      <h2>Login</h2>
      <p class="subtitle">Sign in to continue</p>

      <form action ="SetLogin" method ="post">
        <div class="input-group">
          <input type="email" name = "email" required />
          <label>Email Address</label>
        </div>
        <div class="input-group">
          <input type="password" name = "password" required />
          <label>Password</label>
        </div>
        <button type="submit" class="primary">Login Now</button>
      </form>

      <p class="switch-text">
        Don't have an account? <a href="#" onclick="showSignup()">Sign up here</a>
      </p>
       <p id="error">Invalied input....</p>
    </div>

  </div>

  <script>
    // Get all sections
    const mainPage = document.getElementById('mainPage');
    const signupForm = document.getElementById('signupForm');
    const loginForm = document.getElementById('loginForm');

    // Show Signup
    function showSignup() {
    	signupForm.style.display="block";
    	loginForm.style.display="none";      
    	signupForm.classList.add('active');
    }

    // Show Login
    function showLogin() {
    	signupForm.style.display="none";
    	loginForm.classList.add('active');
    	loginForm.style.display="block"; 
    	
    }
	<%
		String msg = request.getParameter("value");
		if(msg != null)
		{
		int isTrue = Integer.parseInt(request.getParameter("value"));
		if(isTrue == 0)
		{
			%>
				alert("Registration Successful!");
				window.location.href="index.jsp"
			<%
		}
		else{
			%>
			const error =document.getElementById("error");
			error.style.display="block";

			
			<%
			}
		}
		else{
			System.out.println("waiting..");
		}
		
		String logmsg = request.getParameter("logvalue");
		if(logmsg != null)
		{
			int log = Integer.parseInt(logmsg);
			if(log == 1)
			{
				%>
				const error =document.getElementById("error");
				error.style.display="block";

				
				<%				
			}
		}
	%>

  </script>

</body>
</html>

