<%@ page import="java.util.List" %>
<%@ page import="com.tap.models.Orders" %>
<%@ page import="com.tap.models.User" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<Orders> ordersList = (List<Orders>) request.getAttribute("ordersList");
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Order History - FoodExpress</title>
    <style>
        * {
            margin: 0; padding: 0; box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(-45deg, #0f2027, #134e5e, #2c7744, #000000);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            min-height: 100vh;
            padding: 20px;
            color: #333;
        }
        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        .container {
            max-width: 1100px;
            margin: 0 auto;
        }
        .user-welcome {
            position: fixed;
            top: 20px; left: 20px;
            color: white;
            background: rgba(255, 255, 255, 0.12);
            padding: 8px 16px;
            border-radius: 25px;
            font-weight: 600;
            backdrop-filter: blur(10px);
            z-index: 10;
        }
        .top-nav {
            position: fixed;
            top: 20px; right: 20px;
            display: flex;
            gap: 15px;
            z-index: 10;
        }
        .nav-btn {
            font-weight: 600;
            border-radius: 25px;
            padding: 10px 20px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            text-decoration: none;
            color: white;
            background: rgba(255, 255, 255, 0.15);
            cursor: pointer;
            transition: background 0.3s ease, transform 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .nav-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }
        .nav-btn.cart {
            background: linear-gradient(45deg, #1e88e5, #42a5f5);
            border-color: transparent;
        }
        .nav-btn.cart:hover {
            background: linear-gradient(45deg, #1565c0, #2196f3);
            transform: translateY(-2px) scale(1.05);
        }
        .logout-form .nav-btn {
            background: linear-gradient(45deg, #f44336, #d32f2f);
            border: none;
        }
        .logout-form .nav-btn:hover {
            background: linear-gradient(45deg, #d32f2f, #c62828);
        }
        .header {
            text-align: center;
            margin-bottom: 40px;
            color: white;
        }
        .header h1 {
            font-size: 2.6rem;
            font-weight: 800;
            margin-bottom: 8px;
            text-shadow: 0 1px 5px rgba(0, 0, 0, 0.25);
        }
        .header p {
            font-size: 1.15rem;
            color: #d7e9d7;
        }
        .back-btn {
            background: rgba(255, 255, 255, 0.15);
            color: white;
            padding: 12px 22px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 30px;
            transition: background 0.3s ease;
        }
        .back-btn:hover {
            background: rgba(255, 255, 255, 0.35);
        }
        .orders-container {
            display: flex;
            flex-direction: column;
            gap: 28px;
        }
        .order-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.18);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
        }
        .order-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.25);
        }
        .order-header {
            background: linear-gradient(135deg, #1d976c, #93f9b9);
            color: white;
            padding: 25px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-weight: 700;
            font-size: 1.4rem;
            flex-wrap: wrap;
            gap: 10px;
        }
        .order-date {
            font-weight: 400;
            font-size: 1rem;
            opacity: 0.85;
            margin-top: 6px;
            color: #e0f2f1;
        }
        .status-badge {
            text-transform: uppercase;
            font-size: 0.9rem;
            font-weight: 700;
            padding: 8px 16px;
            border-radius: 25px;
            letter-spacing: 0.04em;
        }
        .status-placed {
            background-color: #cce4f7;
            color: #1a73e8;
        }
        .status-preparing {
            background-color: #fff4db;
            color: #f9a825;
        }
        .status-delivered {
            background-color: #d0f0d6;
            color: #388e3c;
        }
        .status-cancelled {
            background-color: #ffe5e5;
            color: #d32f2f;
        }
        .order-details {
            padding: 28px 30px 30px;
            color: #444;
            font-weight: 600;
            font-size: 1.075rem;
            line-height: 1.5;
        }
        .detail-row {
            margin-bottom: 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: #5a5a5a;
            font-weight: 600;
        }
        .detail-label {
            color: #666;
            font-weight: 500;
            font-size: 1rem;
        }
        .detail-value {
            color: #222;
            font-weight: 700;
            font-size: 1rem;
            max-width: 70%;
            text-align: right;
            word-wrap: break-word;
        }
        .payment-method {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-weight: 600;
            font-size: 1rem;
            white-space: nowrap;
        }
        .action-buttons {
            margin-top: 15px;
            display: flex;
            gap: 18px;
        }
        .btn-action {
            background: linear-gradient(45deg, #ff6b6b, #ffa500);
            border: none;
            padding: 10px 24px;
            border-radius: 25px;
            color: white;
            font-weight: 700;
            cursor: pointer;
            font-size: 1rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            user-select: none;
        }
        .btn-action:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(255, 107, 107, 0.4);
        }
        .btn-reorder {
            background: linear-gradient(45deg, #29b6f6, #2c7744);
        }
        .btn-help {
            background: linear-gradient(45deg, #ff6b6b, #ffa500);
        }
        .no-orders {
            background: white;
            max-width: 600px;
            margin: 60px auto;
            padding: 50px 40px;
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.12);
            text-align: center;
            color: #333;
            font-weight: 600;
            font-size: 1.4rem;
        }
        .no-orders-icon {
            font-size: 5rem;
            margin-bottom: 18px;
            opacity: 0.4;
        }

        @media (max-width: 768px) {
            .order-header {
                font-size: 1.15rem;
                flex-direction: column;
                text-align: center;
            }
            .order-date {
                margin-top: 4px;
            }
            .order-details {
                padding: 20px 20px 25px;
                font-size: 1rem;
            }
            .detail-row {
                flex-direction: column;
                align-items: flex-start;
                margin-bottom: 15px;
            }
            .detail-value {
                max-width: 100%;
                text-align: left;
            }
            .action-buttons {
                flex-direction: column;
                align-items: center;
                gap: 12px;
            }
            .btn-action {
                width: 100%;
                max-width: 280px;
                font-size: 1.1rem;
            }
            .top-nav, .user-welcome {
                position: static;
                padding: 6px 12px;
                margin-bottom: 14px;
                border-radius: 20px;
                text-align: center;
                backdrop-filter: none;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <% if (user != null) { %>
            <div class="user-welcome">
                Welcome, <%= user.getName() %>!
            </div>
        <% } %>
        <div class="top-nav">
            <% if (user != null) { %>
                <a href="CartServlet" class="nav-btn cart">🛒 Cart</a>
                <form action="LogoutServlet" method="post" class="logout-form">
                    <button type="submit" class="nav-btn">🚪 Logout</button>
                </form>
            <% } %>
        </div>

        <div class="header">
            <h1>📋 Order History</h1>
            <p>Track all your delicious food orders</p>
        </div>

        <a href="GetAllRestaurantServlet" class="back-btn">← Back to Restaurants</a>

        <div class="orders-container">
            <%
                if (ordersList != null && !ordersList.isEmpty()) {
                    for (Orders order : ordersList) {
                        String statusClass = "status-" + order.getStatus().toLowerCase().replace(" ", "-");
            %>
            <div class="order-card">
                <div class="order-header">
                    <div>
                        Order #<span class="order-id"><%= order.getOrderId() %></span>
                        <div class="order-date"><%= order.getOrderDate() %></div>
                    </div>
                    <div class="status-badge <%= statusClass %>"><%= order.getStatus() %></div>
                </div>
                <div class="order-details">
                    <div class="detail-row">
                        <span class="detail-label">Restaurant ID:</span>
                        <span class="detail-value">#<%= order.getRestaurantId() %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Payment Method:</span>
                        <span class="detail-value payment-method">
                            <%
                                String icon = "💳";
                                String mode = order.getPaymentMode();
                                if ("cod".equalsIgnoreCase(mode) || "cash".equalsIgnoreCase(mode)) {
                                    icon = "💵";
                                    mode = "Cash on Delivery";
                                } else if ("upi".equalsIgnoreCase(mode)) {
                                    icon = "📱";
                                    mode = "UPI Payment";
                                } else if ("wallet".equalsIgnoreCase(mode)) {
                                    icon = "👛";
                                    mode = "Digital Wallet";
                                } else if ("card".equalsIgnoreCase(mode)) {
                                    icon = "💳";
                                    mode = "Credit/Debit Card";
                                }
                            %>
                            <%= icon %> <%= mode %>
                        </span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Delivery Address:</span>
                        <span class="detail-value"><%= order.getAddress() %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Total Amount:</span>
                        <span class="detail-value">₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                    </div>
                    <div class="action-buttons">
                        <form action="ReorderServlet" method="post" style="margin:0">
                            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>" />
                            <button type="submit" class="btn-action btn-reorder">Reorder</button>
                        </form>
                        <form action="HelpServlet" method="post" style="margin:0">
                            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>" />
                            <button type="submit" class="btn-action btn-help">Help</button>
                        </form>
                    </div>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="no-orders">
                <div class="no-orders-icon">📦</div>
                <p>You haven't placed any orders yet. Start exploring our amazing restaurants and place your first order!</p>
                <a href="GetAllRestaurantServlet" class="back-btn browse-btn">Browse Restaurants</a>
            </div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
