<%@ page import="java.util.List" %>
<%@ page import="com.tap.models.Menu" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<Menu> menus = (List<Menu>) request.getAttribute("menus");
    Integer restaurantId = (Integer) request.getAttribute("restaurantId");
    String restaurantName = (String) request.getAttribute("restaurantName");
    String restaurantPhone = (String) request.getAttribute("restaurantPhone");
    String restaurantAddress = (String) request.getAttribute("restaurantAddress");
    if (restaurantName == null) restaurantName = "Restaurant";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= restaurantName %> - Menu</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(-45deg, #0f2027, #203a43, #2c5364, #000000);
            min-height: 100vh;
            margin: 0;
            padding: 0;
            color: #22223b;
        }
        .container {
            max-width: 800px;
            margin: 36px auto 0 auto;
            padding: 0;
        }
        .page-header {
            display: flex;
            align-items: flex-end;
            gap: 28px;
            margin-bottom: 22px;
        }
        .page-header-info {
            flex: 1 1 auto;
        }
        .restaurant-title {
            font-size: 1.5rem;
            color: #ededed;
            font-weight: 700;
            margin-bottom: 5px;
        }
        .rest-meta-row {
            display: flex; gap: 24px; align-items: center; font-size: 1rem; color: #bfbfbf; margin-bottom: 3px;
        }
        .rest-meta-row span { display: flex; gap: 4px; align-items: center; }
        .rest-meta-row .dot {
            margin: 0 8px; font-size: 1.2em; color: #ccc;
        }
        .search-row {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 18px;
        }
        .search-box {
            flex: 1;
            padding: 14px 44px 14px 18px;
            border: none;
            border-radius: 25px;
            font-size: 1rem;
            background: #fcfcfc;
            box-shadow: 0 2px 12px rgba(155,144,114,0.10);
            transition: box-shadow 0.2s;
        }
        .search-box:focus {
            outline: none;
            box-shadow: 0 6px 16px rgba(155,144,114,0.14);
        }
        .search-btn {
            margin-left: -39px;
            background: #fffbe8;
            border: none;
            border-radius: 50%;
            width: 32px;
            height: 32px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffa456;
            font-size: 1.19rem;
            box-shadow: 0 1px 6px rgba(255,193,7,0.08);
            transition: background 0.15s;
        }
        .search-btn:hover { background: #fff7dc; }
        .menu-list-section {
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 8px 24px rgba(44,83,100,0.09);
            margin-bottom: 36px;
            padding-bottom: 6px;
        }
        .menu-list-item {
            display: flex;
            align-items: center;
            border-bottom: 1px solid #eee;
            padding: 22px 18px 22px 0;
            position: relative;
        }
        .menu-list-item:last-child { border-bottom: none; }
        .menu-img-col {
            min-width: 88px; max-width: 88px; margin-left: 22px; margin-right: 36px;
        }
        .menu-img-col img {
            width: 88px; height: 88px;
            border-radius: 16px; object-fit: cover; background: #fafafa;
            border: 1.5px solid #eee;
        }
        .menu-details-col {
            flex: 1; min-width: 0;
        }
        .menu-details-col h4 {
            font-size: 1.11rem; margin: 0 0 7px 0; color: #1a1a1a; font-weight: 700;
        }
        .menu-desc {
            color: #888; font-size: 0.97rem; margin-bottom: 7px; line-height: 1.23;
        }
        .menu-meta {
            font-size: 0.99rem;
            display: flex; gap: 16px; align-items: center; padding-top: 2px;
        }
        .menu-meta .price { color: #e65914; font-weight: bold; }
        .menu-meta .rating { background: #fee5ac; color: #ff9800; font-weight: 600; padding: 2px 9px; border-radius: 9px; font-size: 0.93em;}
        .menu-actions-col { min-width: 110px; display: flex; flex-direction: column; align-items: flex-end; gap:12px;}
        .qty-selector { display: flex; align-items: center; gap: 7px; margin-bottom: 5px;}
        .qty-btn {
            background: linear-gradient(135deg, #ffb75e, #ed8f03);
            border: none; border-radius: 50%; width: 28px; height: 28px; font-size: 17px; font-weight: bold;
            cursor: pointer; color: white; box-shadow: 0 2px 8px rgba(255,140,0,0.13);
            transition: background 0.2s, transform .16s;
        }
        .qty-btn:hover { background: linear-gradient(135deg, #ffae42, #ff8008); transform: scale(1.07);}
        .qty-input {
            width: 26px; height: 26px; text-align: center; font-weight: 700; font-size: 14px;
            border: 2px solid #ffb75e; border-radius: 10px; background: #fff2e0; color: #ed8f03;
            padding: 0;
        }
        .menu-add-btn {
            background: linear-gradient(90deg,#ff7e5f,#feb47b);
            color: #fff; border: none; border-radius: 13px; padding: 6px 22px;
            font-size: 1.01em; font-weight: 700; cursor: pointer; box-shadow: 0 2px 10px rgba(255,126,95,0.03); margin-top: 3px;
            transition: background 0.13s, box-shadow .13s;
        }
        .menu-add-btn:hover { background: linear-gradient(100deg, #feb47b, #ff7e5f);}
        .no-menu {
            background: #fff;
            box-shadow: 0 3px 18px rgba(44,83,100,0.05);
            padding: 48px 26px;
            text-align: center;
            border-radius: 15px;
        }
        @media (max-width: 900px) {
            .container { max-width: 99vw; }
        }
        @media (max-width: 540px) {
            .menu-list-item { flex-direction: column; align-items: flex-start;}
            .menu-img-col {margin: 0 0 12px 0; min-width: 100%; max-width: 180px;}
            .menu-img-col img { width: 95vw; max-width: 220px;}
            .menu-actions-col {flex-direction: row;}
        }
    </style>
</head>
<body>
    <div class="container">
        <a class="back-link" href="<%= request.getContextPath()%>/GetAllRestaurantServlet" style="display:inline-block;margin-bottom:18px;text-decoration:none;color:#ff7e5f;font-weight:600;font-size:1.05em;">
            ← Back to Restaurants
        </a>
        <div class="page-header">
            <div class="page-header-info">
                <div class="restaurant-title"><%= restaurantName %></div>
                <% if (restaurantAddress != null || restaurantPhone != null) { %>
                <div class="rest-meta-row">
                    <% if (restaurantAddress != null) { %>
                        <span>📍 <%= restaurantAddress %></span>
                    <% } %>
                    <% if (restaurantAddress != null && restaurantPhone != null) { %>
                        <span class="dot">•</span>
                    <% } %>
                    <% if (restaurantPhone != null) { %>
                        <span>📞 <%= restaurantPhone %></span>
                    <% } %>
                </div>
                <% } %>
            </div>
        </div>
        <div class="search-row">
            <input type="text" class="search-box" id="searchInput" placeholder="Search menu items by name or description...">
            <button class="search-btn" onclick="searchMenuItems()">🔍</button>
        </div>

        <div class="menu-list-section">
            <%
            if (menus != null && !menus.isEmpty()) {
                for (Menu m : menus) {
                    String img = m.getImagePath();
                    String src = (img != null && img.toLowerCase().startsWith("http"))
                                 ? img
                                 : (request.getContextPath() + "/images/" + (img == null ? "placeholder.jpg" : img.replace(" ", "%20")));
            %>
            <div class="menu-list-item"
                 data-name="<%= m.getItemName().toLowerCase() %>"
                 data-description="<%= (m.getDescription() != null ? m.getDescription().toLowerCase() : "") %>">
                <div class="menu-img-col">
                    <img src="<%= src %>" alt="<%= m.getItemName() %>"
                         onerror="this.src='https://images.pexels.com/photos/376464/pexels-photo-376464.jpeg?auto=compress&cs=tinysrgb&w=400'">
                </div>
                <div class="menu-details-col">
                    <h4><%= m.getItemName() %></h4>
                    <div class="menu-desc"><%= m.getDescription() != null ? m.getDescription() : "Delicious food item prepared with care and quality ingredients." %></div>
                    <div class="menu-meta">
                        <span class="price">₹ <%= String.format("%.2f", m.getPrice()) %></span>
                        <span class="rating"><%= String.format("%.1f", m.getRatings()) %></span>
                    </div>
                </div>
                <div class="menu-actions-col">
                    <form method="post" action="<%= request.getContextPath() %>/CartServlet" class="cart-form" style="margin:0;">
                        <input type="hidden" name="menuId" value="<%= m.getMenuId() %>"/>
                        <input type="hidden" name="restaurantId" value="<%= restaurantId %>"/>
                        <input type="hidden" name="action" value="add"/>
                        <div class="qty-selector">
                            <button type="button" class="qty-btn" onclick="changeQty(this, -1)">&#8722;</button>
                            <input type="text" name="quantity" value="1" class="qty-input" readonly/>
                            <button type="button" class="qty-btn" onclick="changeQty(this, 1)">&#43;</button>
                        </div>
                        <button type="submit" class="menu-add-btn">ADD</button>
                    </form>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <div class="no-menu">
                <h3>No Menu Items Available</h3>
                <p>This restaurant is currently updating their menu. Please check back soon for delicious food options!</p>
            </div>
            <% } %>
        </div>
    </div>
    <script>
    function changeQty(btn, amount) {
        var input = btn.parentNode.querySelector('.qty-input');
        var value = parseInt(input.value, 10) || 1;
        value += amount;
        if (value < 1) value = 1;
        if (value > 10) value = 10;
        input.value = value;
    }
    function searchMenuItems() {
        const searchTerm = document.getElementById('searchInput').value.toLowerCase();
        const menuCards = document.querySelectorAll('.menu-list-item');
        let visibleCount = 0;
        menuCards.forEach(card => {
            const name = card.getAttribute('data-name');
            const desc = card.getAttribute('data-description');
            if (name.includes(searchTerm) || desc.includes(searchTerm) || searchTerm === '') {
                card.style.display = 'flex';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });
    }
    document.getElementById('searchInput').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') searchMenuItems();
    });
    document.getElementById('searchInput').addEventListener('input', searchMenuItems);
    </script>
</body>
</html>
