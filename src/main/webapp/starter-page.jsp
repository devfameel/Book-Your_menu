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
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>Starter Page - Restaurantly Bootstrap Template</title>
  <meta name="description" content="">
  <meta name="keywords" content="">

  <!-- Favicons -->
  <link href="assets/img/favicon.png" rel="icon">
  <link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com" rel="preconnect">
  <link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Playfair+Display:ital,wght@0,400;0,500;0,600;0,700;0,800;0,900;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">

  <!-- Vendor CSS Files -->
  <link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">
  <link href="assets/vendor/aos/aos.css" rel="stylesheet">
  <link href="assets/vendor/glightbox/css/glightbox.min.css" rel="stylesheet">
  <link href="assets/vendor/swiper/swiper-bundle.min.css" rel="stylesheet">

  <!-- Main CSS File -->
  <link href="assets/css/main.css" rel="stylesheet">

  <!-- =======================================================
  * Template Name: Restaurantly
  * Template URL: https://bootstrapmade.com/restaurantly-restaurant-template/
  * Updated: Aug 07 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
  <style>
  		  .purchase-card-wrapper {
  display: flex;
  justify-content: center;
  padding: 1rem;
}

.purchase-card {
  background: rgba(30, 30, 30, 0.35);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  border: 1px solid rgba(212, 175, 55, 0.2);
  border-radius: 20px;
  width: 100%;
  max-width: 420px;
  padding: 2rem;
  box-shadow: 0 8px 32px rgba(0,0,0,0.3), 0 0 20px rgba(212,175,55,0.1);
  text-align: center;
  position: relative;
  overflow: hidden;
  transition: transform 0.3s;
}

.purchase-card::before {
  content: '';
  position: absolute;
  top: 0; left: 0; right: 0;
  height: 4px;
  background: linear-gradient(90deg, transparent, #d4af37, transparent);
  opacity: 0.7;
}

.purchase-card:hover {
  transform: translateY(-8px);
}

.item-image {
  width: 110px; height: 110px;
  border-radius: 50%;
  object-fit: cover;
  margin: 0 auto 1.2rem;
  border: 3px solid #d4af37;
  box-shadow: 0 0 20px rgba(212, 175, 55, 0.4);
}

.purchase-card h1 {
  font-family: 'Playfair Display', serif;
  font-size: 1.6rem;
  color: #d4af37;
  margin: 0.5rem 0;
}

.purchase-card .desc {
  font-size: 0.9rem;
  color: #ccc;
  margin-bottom: 1rem;
  line-height: 1.4;
}

.purchase-card .price {
  font-size: 1.8rem;
  font-weight: 600;
  color: #d4af37;
  margin: 0.8rem 0;
}

.quantity {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.8rem;
  margin: 1rem 0;
}

.qty-btn {
  width: 36px; height: 36px;
  background: rgba(255,255,255,0.1);
  border: 1px solid rgba(212,175,55,0.3);
  color: #e0e0e0;
  font-size: 1.2rem;
  border-radius: 8px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
}

.qty-btn:hover {
  background: rgba(212,175,55,0.2);
  border-color: #d4af37;
}

.total-price {
  font-size: 1.7rem;
  color: #d4af37;
  font-weight: 600;
  margin: 0.8rem 0;
}

.buy-btn {
  background: #d4af37;
  color: #000;
  font-weight: 600;
  font-size: 1rem;
  padding: 0.9rem 1.5rem;
  border: none;
  border-radius: 12px;
  width: 100%;
  cursor: pointer;
  margin-top: 0.8rem;
  transition: all 0.3s;
  box-shadow: 0 4px 15px rgba(212,175,55,0.3);
}

.buy-btn:hover {
  background: #e6c44a;
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(212,175,55,0.4);
}
  
  </style>

</head>

<body class="starter-page-page">

  <header id="header" class="header fixed-top">

    <div class="topbar d-flex align-items-center">
      <div class="container d-flex justify-content-center justify-content-md-between">
        <div class="contact-info d-flex align-items-center">
          <i class="bi bi-envelope d-flex align-items-center"><a href="mailto:contact@example.com">contact@example.com</a></i>
          <i class="bi bi-phone d-flex align-items-center ms-4"><span>+1 5589 55488 55</span></i>
        </div>
        <div class="languages d-none d-md-flex align-items-center">
          <ul>
            <li>En</li>
            <li><a href="#">De</a></li>
          </ul>
        </div>
      </div>
    </div><!-- End Top Bar -->

    <div class="branding d-flex align-items-cente">

      <div class="container position-relative d-flex align-items-center justify-content-between">
        <a href="index.html" class="logo d-flex align-items-center me-auto me-xl-0">
          <!-- Uncomment the line below if you also wish to use an image logo -->
          <!-- <img src="assets/img/logo.png" alt=""> -->
          <h1 class="sitename">Restaurantly</h1>
        </a>

        <nav id="navmenu" class="navmenu">
          <ul>
            <li><a href="#hero">Home<br></a></li>
            <li><a href="#about">About</a></li>
            <li><a href="#menu">Menu</a></li>
            <li><a href="#specials">Specials</a></li>
            <li><a href="#events">Events</a></li>
            <li><a href="#chefs">Chefs</a></li>
            <li><a href="#gallery">Gallery</a></li>
            <li class="dropdown"><a href="#"><span>Dropdown</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
              <ul>
                <li><a href="#">Dropdown 1</a></li>
                <li class="dropdown"><a href="#"><span>Deep Dropdown</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
                  <ul>
                    <li><a href="#">Deep Dropdown 1</a></li>
                    <li><a href="#">Deep Dropdown 2</a></li>
                    <li><a href="#">Deep Dropdown 3</a></li>
                    <li><a href="#">Deep Dropdown 4</a></li>
                    <li><a href="#">Deep Dropdown 5</a></li>
                  </ul>
                </li>
                <li><a href="#">Dropdown 2</a></li>
                <li><a href="#">Dropdown 3</a></li>
                <li><a href="#">Dropdown 4</a></li>
              </ul>
            </li>
            <li><a href="#contact">Contact</a></li>
          </ul>
          <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
        </nav>

        <a class="btn-book-a-table d-none d-xl-block" href="#book-a-table">Book a Table</a>

      </div>

    </div>

  </header>

  <main class="main">

    <!-- Page Title -->
    <div class="page-title position-relative" data-aos="fade" style="background-image: url(assets/img/page-title-bg.webp);">
      <div class="container position-relative">
        <h1>Cart Page <br></h1>
        <p>Esse dolorum voluptatum ullam est sint nemo et est ipsa porro placeat quibusdam quia assumenda numquam molestias.</p>
        <nav class="breadcrumbs">
          <ol>
          	<li class="current">Booking</li>
            <li><a href="MyOrder.jsp">My Order</a></li>
            
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

    <!-- Starter Section Section -->
    <section id="starter-section" class="starter-section section">

      <!-- Section Title -->
      <div class="container section-title" data-aos="fade-up">
        <h2>Booking Section</h2>
        <p>Order Section<br></p>
      </div><!-- End Section Title -->

      <div class="container" data-aos="fade-up">
                <div class="row isotope-container" data-aos="fade-up" data-aos-delay="200">
        
                        <%
						if(request.getParameter("foodid") !=null)
						{
						int idd = Integer.parseInt(request.getParameter("foodid"));
						
                        System.out.println(idd);
                        	Connection conn = DataConnection.setDataBase();
						PreparedStatement stmt = conn.prepareStatement("SELECT * FROM menu WHERE food_id = ?");
						stmt.setInt(1, idd);
						ResultSet rs = stmt.executeQuery();
						
                        while(rs.next())
                        {
                        		int id = rs.getInt("food_id");
                        		String name = rs.getString("food_name");
                        		String des = rs.getString("description");
                        		String cate = rs.getString("category");
                        		int price = rs.getInt("food_rate");
                        		Blob blop = rs.getBlob("food_img");
                        		byte[] imgdata = blop.getBytes(1, (int)blop.length());
                        		String img = Base64.getEncoder().encodeToString(imgdata);
                        		
                        		%>
                        		
<div class="col-lg-6 menu-item isotope-item filter-Pizza">
  <div class="purchase-card-wrapper">
    <div class="purchase-card" id="card-<%=id%>">
      
      <!-- Item Image -->
      <img src="data:image/jpeg;base64,<%=img%>" alt="<%=name%>" class="item-image">

      <!-- Name & Description -->
      <h1><%=name%></h1>
      <p class="desc"><%=des%></p>

      <!-- Price -->
      <div class="price">$<%=price%></div>

      <!-- Quantity -->
      <div class="quantity">
        <button class="qty-btn" onclick="updateQty(<%=id%>, -1)">-</button>
        <span id="qty-<%=id%>">1</span>
        <button class="qty-btn" onclick="updateQty(<%=id%>, 1)">+</button>
      </div>

      <!-- Total -->
      <div class="total-price" id="total-<%=id%>">$<%=price%></div>

      <!-- Buy Button -->
      <button class="buy-btn" onclick="buyNow(<%=id%>)">
        Buy Now – Pay $<span id="pay-<%=id%>"><%=price%></span>
      </button>

      <!-- Optional: Add to Cart instead of Buy Now -->
      <!-- <button class="buy-btn" onclick="addToCart(<%=id%>)">Add to Cart</button> -->
    </div>
  </div>
</div>

<script>
  // One cart object for the whole page (shared by every menu item)
  const cart = {};

  function updateQty(id, change) {
    // Initialise the item if it isn’t in the cart yet
    if (!cart[id]) {
      cart[id] = { qty: 1, price: <%=price%>, name: "<%=name%>" };
    }

    // Update quantity
    cart[id].qty = Math.max(1, cart[id].qty + change);
    const total = (cart[id].qty * cart[id].price).toFixed(2);

    // Refresh the UI
    document.getElementById('qty-' + id).textContent   = cart[id].qty;
    document.getElementById('total-' + id).textContent = '$' + total;
    document.getElementById('pay-' + id).textContent   = total;
  }

  function buyNow(id) {
    // Make sure the item exists (e.g. user clicks “Buy” without changing qty)
    if (!cart[id]) updateQty(id, 0);

    const item = cart[id];
    const total = (item.qty * item.price).toFixed(2);

    // ---- BUILD THE URL ----
    const url = 'PaymentMethod.jsp' +
                '?foodid=' + id +
                '&qty='    + item.qty +
                '&price='  + item.price +
                '&total='  + total +
                '&name='   + encodeURIComponent(item.name);

    // ---- REDIRECT ----
    window.location.href = url;
  }
</script>

          <%
			}
						}
                        
                        
                        
                        
                        
                        
                        
			if(request.getParameter("partyid")!= null)
			{
				int idd = Integer.parseInt(request.getParameter("partyid"));
				
                System.out.println(idd);
                	Connection conn = DataConnection.setDataBase();
				PreparedStatement stmt = conn.prepareStatement("SELECT * FROM party WHERE party_id = ?");
				stmt.setInt(1, idd);
				ResultSet rs = stmt.executeQuery();
				
                while(rs.next())
                {
                		int id = rs.getInt("party_id");
                		String name = rs.getString("party_name");
                		int des = rs.getInt("availabe_table");
                		String date = rs.getString("party_date");
                		int price = rs.getInt("rate");
                		Blob blop = rs.getBlob("party_img");
                		byte[] imgdata = blop.getBytes(1, (int)blop.length());
                		String img = Base64.getEncoder().encodeToString(imgdata);
                		
                		%>
                		
<div class="col-lg-6 menu-item isotope-item filter-Pizza">
<div class="purchase-card-wrapper">
<div class="purchase-card" id="card-<%=id%>">

<!-- Item Image -->
<img src="data:image/jpeg;base64,<%=img%>" alt="<%=name%>" class="item-image">

<!-- Name & Description -->
<h1><%=name%></h1>
<p class="desc"><%=date%></p>

<!-- Price -->
<div class="price">$<%=price%></div>

<!-- Quantity -->
<div class="quantity">

<button class="qty-btn" onclick="updateQty(<%=id%>, -1)">-</button>
<span id="qty-<%=id%>">1</span>
 <button class="qty-btn" onclick="updateQty(<%=id%>, 1)">+</button>
</div>

<!-- Total -->
<div class="total-price" id="total-<%=id%>">$<%=price%></div>

<!-- Buy Button -->
<button class="buy-btn" onclick="buyNow(<%=id%>)">
Buy Now – Pay $<span id="pay-<%=id%>"><%=price%></span>
</button>

<!-- Optional: Add to Cart instead of Buy Now -->
<!-- <button class="buy-btn" onclick="addToCart(<%=id%>)">Add to Cart</button> -->
</div>
</div>
</div>

<script>
// 🛒 One shared cart object
const cart = {};

// 🔼🔽 Function to increase/decrease quantity
  function updateQty(id, change) {
    // Initialise the item if it isn’t in the cart yet
    if (!cart[id]) {
      cart[id] = { qty: 1, price: <%=price%>, name: "<%=name%>" };
    }

    // Update quantity
    cart[id].qty = Math.max(1, cart[id].qty + change);
    const total = (cart[id].qty * cart[id].price).toFixed(2);

    // Refresh the UI
    document.getElementById('qty-' + id).textContent   = cart[id].qty;
    document.getElementById('total-' + id).textContent = '$' + total;
    document.getElementById('pay-' + id).textContent   = total;
  }

// 💳 Function to proceed to buy now
function buyNow(id) {
    // Ensure item exists
    if (!cart[id]) updateQty(id, 0);

    const item = cart[id];
    const total = (item.qty * item.price).toFixed(2);

    // Build URL with correct parameters
    const url = 'PaymentMethod.jsp' +
        '?partyid=' + id +
        '&table=' + item.qty +
        '&price=' + item.price +
        '&total=' + total +
        '&name=' + encodeURIComponent(item.name);

    // Redirect to payment page
    window.location.href = url;
}
</script>


<% 
			}
	}
           %>
      </div>

    </section><!-- /Starter Section Section -->

  </main>

  <footer id="footer" class="footer">

    <div class="container footer-top">
      <div class="row gy-4">
        <div class="col-lg-4 col-md-6 footer-about">
          <a href="index.html" class="logo d-flex align-items-center">
            <span class="sitename">Restaurantly</span>
          </a>
          <div class="footer-contact pt-3">
            <p>A108 Adam Street</p>
            <p>New York, NY 535022</p>
            <p class="mt-3"><strong>Phone:</strong> <span>+1 5589 55488 55</span></p>
            <p><strong>Email:</strong> <span>info@example.com</span></p>
          </div>
          <div class="social-links d-flex mt-4">
            <a href=""><i class="bi bi-twitter-x"></i></a>
            <a href=""><i class="bi bi-facebook"></i></a>
            <a href=""><i class="bi bi-instagram"></i></a>
            <a href=""><i class="bi bi-linkedin"></i></a>
          </div>
        </div>

        <div class="col-lg-2 col-md-3 footer-links">
          <h4>Useful Links</h4>
          <ul>
            <li><a href="#">Home</a></li>
            <li><a href="#">About us</a></li>
            <li><a href="#">Services</a></li>
            <li><a href="#">Terms of service</a></li>
            <li><a href="#">Privacy policy</a></li>
          </ul>
        </div>

        <div class="col-lg-2 col-md-3 footer-links">
          <h4>Our Services</h4>
          <ul>
            <li><a href="#">Web Design</a></li>
            <li><a href="#">Web Development</a></li>
            <li><a href="#">Product Management</a></li>
            <li><a href="#">Marketing</a></li>
            <li><a href="#">Graphic Design</a></li>
          </ul>
        </div>

        <div class="col-lg-4 col-md-12 footer-newsletter">
          <h4>Our Newsletter</h4>
          <p>Subscribe to our newsletter and receive the latest news about our products and services!</p>
          <form action="forms/newsletter.php" method="post" class="php-email-form">
            <div class="newsletter-form"><input type="email" name="email"><input type="submit" value="Subscribe"></div>
            <div class="loading">Loading</div>
            <div class="error-message"></div>
            <div class="sent-message">Your subscription request has been sent. Thank you!</div>
          </form>
        </div>

      </div>
    </div>

    <div class="container copyright text-center mt-4">
      <p>Â© <span>Copyright</span> <strong class="px-1 sitename">Restaurantly</strong> <span>All Rights Reserved</span></p>
      <div class="credits">
        <!-- All the links in the footer should remain intact. -->
        <!-- You can delete the links only if you've purchased the pro version. -->
        <!-- Licensing information: https://bootstrapmade.com/license/ -->
        <!-- Purchase the pro version with working PHP/AJAX contact form: [buy-url] -->
        Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
      </div>
    </div>

  </footer>

  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <!-- Vendor JS Files -->
  <script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="assets/vendor/php-email-form/validate.js"></script>
  <script src="assets/vendor/aos/aos.js"></script>
  <script src="assets/vendor/glightbox/js/glightbox.min.js"></script>
  <script src="assets/vendor/imagesloaded/imagesloaded.pkgd.min.js"></script>
  <script src="assets/vendor/isotope-layout/isotope.pkgd.min.js"></script>
  <script src="assets/vendor/swiper/swiper-bundle.min.js"></script>

  <!-- Main JS File -->
  <script src="assets/js/main.js"></script>

</body>

</html>