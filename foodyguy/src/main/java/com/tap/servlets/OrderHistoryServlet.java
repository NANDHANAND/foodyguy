package com.tap.servlets;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.tap.daoimpl.OrdersDAOimpl;
import com.tap.models.Orders;
import com.tap.models.User;

@WebServlet("/OrderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        User user = (User) session.getAttribute("user");
        if (user == null) {
 
        	session.setAttribute("redirectURL", "OrderHistoryServlet");
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {

        	OrdersDAOimpl orderDAO = new OrdersDAOimpl();
            List<Orders> allOrders = orderDAO.getAllOrders();
            
            List<Orders> userOrders = new ArrayList<>();
            for (Orders order : allOrders) {
                if (order.getUserId() == user.getUserId()) {
                    userOrders.add(order);
                }
            }
            
            userOrders.sort((o1, o2) -> o2.getOrderDate().compareTo(o1.getOrderDate()));
            
            request.setAttribute("ordersList", userOrders);
            request.getRequestDispatcher("orders.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to load order history. Please try again.");
            request.getRequestDispatcher("orders.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}