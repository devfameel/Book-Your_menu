<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Choose Payment Method</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
  <style>
    :root {
      --bg: #1a1a1a;
      --gold: #d4af37;
      --text: #e0e0e0;
      --glass: rgba(30, 30, 30, 0.4);
      --border: rgba(212, 175, 55, 0.25);
    }
    * { margin:0; padding:0; box-sizing:border-box; }
    body {
      background: var(--bg);
      color: var(--text);
      font-family: 'Poppins', sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 1rem;
      position: relative;
    }
    body::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0; bottom: 0;
      background: url('https://images.unsplash.com/photo-1551218808-94e220e084d2?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=20') center/cover;
      filter: blur(10px) brightness(0.3);
      z-index: -1;
    }

    .payment-container {
      background: var(--glass);
      backdrop-filter:  blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid var(--border);
      border-radius: 24px;
      max-width: 480px;
      width: 100%;
      padding: 2.5rem;
      box-shadow: 0 12px 40px rgba(0,0,0,0.4), 0 0 30px rgba(212,175,55,0.15);
      text-align: center;
      position: relative;
    }

    .payment-container::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 5px;
      background: linear-gradient(90deg, transparent, var(--gold), transparent);
      border-radius: 24px 24px 0 0;
    }

    h1 {
      font-family: 'Playfair Display', serif;
      font-size: 2.2rem;
      color: var(--gold);
      margin-bottom: 0.5rem;
    }

    .order-summary {
      background: rgba(255,255,255,0.05);
      border-radius: 12px;
      padding: 1rem;
      margin: 1.5rem 0;
      font-size: 1rem;
    }

    .summary-item {
      display: flex;
      justify-content: space-between;
      padding: 0.4rem 0;
      color: #ddd;
    }

    .total {
      font-weight: 600;
      font-size: 1.3rem;
      color: var(--gold);
      border-top: 1px dashed rgba(212,175,55,0.3);
      padding-top: 0.6rem;
      margin-top: 0.6rem;
    }

    .payment-options {
      display: flex;
      flex-direction: column;
      gap: 1rem;
      margin-top: 2rem;
    }

    .pay-btn {
      background: rgba(255,255,255,0.1);
      border: 1.5px solid rgba(212,175,55,0.3);
      border-radius: 16px;
      padding: 1.2rem;
      font-size: 1.1rem;
      font-weight: 600;
      color: var(--text);
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 1rem;
      transition: all 0.3s;
    }

    .pay-btn:hover {
      background: rgba(212,175,55,0.15);
      border-color: var(--gold);
      transform: translateY(-3px);
    }

    .pay-btn i {
      font-size: 1.6rem;
      color: var(--gold);
    }

    .pay-btn.stripe { border-color: #635bff; }
    .pay-btn.stripe i { color: #635bff; }
    .pay-btn.paypal { border-color: #003087; }
    .pay-btn.paypal i { color: #003087; }
    .pay-btn.cod { border-color: #f28c38; }
    .pay-btn.cod i { color: #f28c38; }

    .back-link {
      margin-top: 2rem;
      color: #aaa;
      font-size: 0.9rem;
      text-decoration: none;
    }
    .back-link:hover { color: var(--gold); }
  </style>
</head>
<body>
<%
  // Get order details from URL
  if(request.getParameter("foodid")!=null)
  {
	  
  
  int foodid = Integer.parseInt(request.getParameter("foodid"));
  String name = request.getParameter("name");
  //double unitPrice = Double.parseDouble(request.getParameter("unit_price"));
  int qty = Integer.parseInt(request.getParameter("qty"));
  double totalDbl = Double.parseDouble(request.getParameter("total"));
  int total = (int)totalDbl;

%>

  <div class="payment-container">
    <h1>Choose Payment</h1>
    <p>Select how you'd like to pay</p>

    <div class="order-summary">
      <div class="summary-item">
        <span>Item:</span>
        <strong><%=name %></strong>
      </div>
      <div class="summary-item">
        <span>Quantity:</span>
        <strong><%=qty %></strong>
      </div>
      <div class="summary-item total">
        <span>Total:</span>
        <strong><%=total %></strong>
      </div>
    </div>

    <form method="post" action="confirm-order.jsp">
      <input type="hidden" name="foodid" value="<%=foodid %>">
      <%System.out.println(foodid); %>                    
      <input type="hidden" name="qty" value="<%=qty%>">
      <input type="hidden" name="name" value="<%=name%>">
      <input type="hidden" name="total" value="<%=total%>">

      <div class="payment-options">

        <!-- Card Payment -->
        <button type="submit" name="method" value="card" class="pay-btn stripe">
          <i class="bi bi-credit-card"></i> Pay with Card
        </button>

        <!-- PayPal -->
        <button type="submit" name="method" value="paypal" class="pay-btn paypal">
          <i class="bi bi-paypal"></i> Pay with PayPal
        </button>

        <!-- Cash on Delivery -->
        <button type="submit" name="method" value="cod" class="pay-btn cod">
          <i class="bi bi-truck"></i> Cash on Delivery
        </button>

      </div>
    </form>

    <a href="UserPage.jsp#menu" class="back-link">Back to Menu</a>
  </div>
  <%} %>



<%
  // Get order details from URL
  if(request.getParameter("partyid")!=null)
  {
	  
  
  int partyid = Integer.parseInt(request.getParameter("partyid"));
  String pname = request.getParameter("name");
  //double unitPrice = Double.parseDouble(request.getParameter("unit_price"));
  int pqty = Integer.parseInt(request.getParameter("table"));
  double ptotalDbl = Double.parseDouble(request.getParameter("total"));
  int ptotal = (int)ptotalDbl;

%>

  <div class="payment-container">
    <h1>Choose Payment</h1>
    <p>Select how you'd like to pay</p>

    <div class="order-summary">
      <div class="summary-item">
        <span>Item:</span>
        <strong><%=pname %></strong>
      </div>
      <div class="summary-item">
        <span>Quantity:</span>
        <strong><%=pqty %></strong>
      </div>
      <div class="summary-item total">
        <span>Total:</span>
        <strong><%=ptotal %></strong>
      </div>
    </div>

    <form method="post" action="confirm-order.jsp">
      <input type="hidden" name="partyid" value="<%=partyid %>">
      <%System.out.println(partyid); %>                    
      <input type="hidden" name="qty" value="<%=pqty%>">
      <input type="hidden" name="name" value="<%=pname%>">
      <input type="hidden" name="total" value="<%=ptotal%>">

      <div class="payment-options">

        <!-- Card Payment -->
        <button type="submit" name="method" value="card" class="pay-btn stripe">
          <i class="bi bi-credit-card"></i> Pay with Card
        </button>

        <!-- PayPal -->
        <button type="submit" name="method" value="paypal" class="pay-btn paypal">
          <i class="bi bi-paypal"></i> Pay with PayPal
        </button>

        <!-- Cash on Delivery -->
        <button type="submit" name="method" value="cod" class="pay-btn cod">
          <i class="bi bi-truck"></i> Cash on Delivery
        </button>

      </div>
    </form>

    <a href="UserPage.jsp#menu" class="back-link">Back to Menu</a>
  </div>
  <%
  }
  %>


</body>
</html>