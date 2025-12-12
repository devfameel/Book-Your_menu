
<%@ page import="java.sql.*" %>
<%@ page import="com.DataOperations.DataConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    int userId = (Integer) session.getAttribute("user_id");
    Connection conn = DataConnection.setDataBase();
    String sql = "SELECT o.order_id, o.quantity, o.total_amound, o.status, o.order_date, f.food_img , food_name " +
                 "FROM orders o JOIN menu f ON o.food_id = f.food_id WHERE o.user_id = ? ORDER BY o.order_date DESC";
    PreparedStatement ps = conn.prepareStatement(sql);
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();
    
    
    
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>My Orders</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
  <style>
    :root {
      --bg: #1a1a1a;
      --gold: #d4af37;
      --text: #e0e0e0;
      --glass: rgba(30, 30, 30, 0.4);
      --border: rgba(212, 175, 55, 0.25);
      --hover-gold: #e6c44a;
      --status-pending: #f28c38;
      --status-delivered: #4CAF50;
      --status-cancelled: #f44336;
    }
    * { margin:0; padding:0; box-sizing:border-box; }
    body {
      background: var(--bg);
      color: var(--text);
      font-family: 'Poppins', sans-serif;
      min-height: 100vh;
      position: relative;
      padding: 1rem;
    }
    body::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0; bottom: 0;
      background: url('https://images.unsplash.com/photo-1551218808-94e220e084d2?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=20') center/cover;
      filter: blur(10px) brightness(0.3);
      z-index: -1;
    }

    .container {
      max-width: 800px;
      margin: 0 auto;
    }

    /* Header */
    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1rem 0;
      margin-bottom: 1.5rem;
    }
    .breadcrumb {
      font-size: 0.9rem;
      color: #aaa;
    }
    .breadcrumb a { color: #aaa; text-decoration: none; }
    .breadcrumb a:hover { color: var(--gold); }
    .filter-btn {
      background: rgba(255,255,255,0.1);
      border: 1px solid var(--border);
      color: var(--text);
      padding: 0.5rem 1rem;
      border-radius: 12px;
      font-size: 0.9rem;
      cursor: pointer;
    }

    /* Tabs */
    .tabs {
      display: flex;
      gap: 1rem;
      margin-bottom: 1.5rem;
      border-bottom: 1px solid rgba(212,175,55,0.2);
    }
    .tab {
      padding: 0.8rem 1.2rem;
      border-radius: 12px 12px 0 0;
      background: rgba(255,255,255,0.05);
      color: #aaa;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s;
    }
    .tab.active {
      background: var(--gold);
      color: #000;
    }

    /* Order Card */
    .order-card {
      background: var(--glass);
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 1.2rem;
      margin-bottom: 1rem;
      display: flex;
      align-items: center;
      gap: 1rem;
      transition: all 0.3s;
      cursor: pointer;
    }
    .order-card:hover {
      transform: translateY(-3px);
      box-shadow: 0 8px 25px rgba(212,175,55,0.2);
      border-color: var(--gold);
    }

    .order-img {
      width: 60px;
      height: 60px;
      border-radius: 12px;
      object-fit: cover;
      border: 2px solid var(--gold);
    }

    .order-details {
      flex: 1;
    }
    .order-id {
      font-weight: 600;
      color: var(--gold);
      font-size: 1rem;
    }
    .order-desc {
      font-size: 0.9rem;
      color: #ccc;
      margin: 0.3rem 0;
      line-height: 1.4;
    }
    .order-price {
      font-weight: 600;
      color: var(--gold);
      font-size: 1.1rem;
    }

    .status-badge {
      padding: 0.3rem 0.8rem;
      border-radius: 20px;
      font-size: 0.8rem;
      font-weight: 600;
      text-transform: uppercase;
    }
    .status-pending { background: var(--status-pending); color: #fff; }
    .status-delivered { background: var(--status-delivered); color: #fff; }
    .status-cancelled { background: var(--status-cancelled); color: #fff; }

    .arrow {
      font-size: 1.5rem;
      color: #aaa;
    }

    /* Empty State */
    .empty {
      text-align: center;
      padding: 3rem;
      color: #aaa;
    }
  </style>
</head>
<body>


  <div class="container">

    <!-- Header -->
    <div class="header">
      <div class="breadcrumb">
        <a href="UserPage.jsp">Home</a> > <span>My Orders</span>
      </div>

    </div>

    <!-- Tabs -->
    <div class="tabs">
      <div class="tab active">Menu Order</div>
      <div class="tab active"><a href="#partyItems">Party Order</a></div>

    </div>

    <!-- Orders List -->
    <%
      boolean hasOrders = false;
      while (rs.next()) {
        hasOrders = true;
        String status = rs.getString("status");
        String statusClass = "";
        if ("Delivered".equalsIgnoreCase(status)) statusClass = "status-delivered";
        else if ("Cancelled".equalsIgnoreCase(status)) statusClass = "status-cancelled";
        else statusClass = "status-pending";

   //     String imgBase64 = "";
    //    Blob blob = rs.getBlob("food_img");
     ////   if (blob != null) {
      //    byte[] imgData = blob.getBytes(1, (int) blob.length());
      //    imgBase64 = "data:image/jpeg;base64," + java.util.Base64.getEncoder().encodeToString(imgData);
        
    %>
      <div id="menuItems" class="order-card" onclick="location.href='orderdDetails?oid=<%=rs.getInt("order_id")%>'">
       
        <div class="order-details">
          <div class="order-id">Order ID: #<%=rs.getInt("order_id")%></div>
        <div class="order-desc"><%=rs.getString("food_name")%> (Qty: <%=rs.getInt("quantity")%>)</div>
          <div class="order-price">₹<%=rs.getDouble("total_amound")%></div>
        </div>
        <div>
          <span class="status-badge <%=statusClass%>"><%=status%></span>
          <div style="font-size:0.8rem;color:#aaa;margin-top:0.3rem;">
            <%=new java.text.SimpleDateFormat("dd MMM yyyy").format(rs.getDate("order_date"))%>
          </div>
        </div>
        <i class="bi bi-chevron-right arrow"></i>
      </div>
    <%
      }
      if (!hasOrders) {
    %>
      <div class="empty">
        <i class="bi bi-basket" style="font-size:3rem;color:#555;"></i>
        <p>No orders yet.</p>
        <a href="menu.jsp" style="color:var(--gold);">Start Ordering</a>
      </div>
    <%
      }
      
    %>

  
  <%
   // int userId = (Integer) session.getAttribute("user_id");
 //   Connection conn = DataConnection.setDataBase();
    String sqlq = "SELECT o.order_id, o.quantity, o.total_amound, o.status, o.order_date,  f.party_name " +
                 "FROM orders o JOIN party f ON o.party_id = f.party_id WHERE o.user_id = ? ORDER BY o.order_date DESC";
    PreparedStatement ps1 = conn.prepareStatement(sqlq);
    ps1.setInt(1, userId);
    ResultSet rs1 = ps1.executeQuery();
    
    
    
%>
    <!-- Tabs -->
    <div class="tabs">
    <div class="tab active">Party Order</div>
      <div class="tab active"><a href="#menuItems">Menu Order</a></div>
      

    </div>
    <!-- Orders List -->
    <%
      boolean hasOrderss = false;
      while (rs1.next()) {
        hasOrderss = true;
        String status = rs1.getString("status");
        String statusClass = "";
        if ("Delivered".equalsIgnoreCase(status)) statusClass = "status-delivered";
        else if ("Cancelled".equalsIgnoreCase(status)) statusClass = "status-cancelled";
        else statusClass = "status-pending";

   //     String imgBase64 = "";
    //    Blob blob = rs.getBlob("food_img");
     ////   if (blob != null) {
      //    byte[] imgData = blob.getBytes(1, (int) blob.length());
      //    imgBase64 = "data:image/jpeg;base64," + java.util.Base64.getEncoder().encodeToString(imgData);
        
    %>
      <div id="menuItems" class="order-card" onclick="location.href='orderdDetails?oid=<%=rs1.getInt("order_id")%>'">
       
        <div class="order-details">
          <div class="order-id">Order ID: #<%=rs1.getInt("order_id")%></div>
        <div class="order-desc"><%=rs1.getString("party_name")%> (Qty: <%=rs1.getInt("quantity")%>)</div>
          <div class="order-price">₹<%=rs1.getDouble("total_amound")%></div>
        </div>
        <div>
          <span class="status-badge <%=statusClass%>"><%=status%></span>
          <div style="font-size:0.8rem;color:#aaa;margin-top:0.3rem;">
            <%=new java.text.SimpleDateFormat("dd MMM yyyy").format(rs1.getDate("order_date"))%>
          </div>
          
        </div>
        <i class="bi bi-chevron-right arrow"></i>
      </div>
    <%
      }
      if (!hasOrders) {
    %>
      <div class="empty">
        <i class="bi bi-basket" style="font-size:3rem;color:#555;"></i>
        <p>No orders yet.</p>
        <a href="menu.jsp" style="color:var(--gold);">Start Ordering</a>
      </div>
    <%
      }
      rs.close(); ps.close(); conn.close();
    %>
  </div>
  


</body>
</html>