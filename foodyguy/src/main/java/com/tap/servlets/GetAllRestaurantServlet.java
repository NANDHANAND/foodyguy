package com.tap.servlets;


import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.tap.daoimpl.RestaurantDAOimpl;
import com.tap.models.Restaurant;



@WebServlet("/GetAllRestaurantServlet")
public class GetAllRestaurantServlet extends HttpServlet{
	
	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {
	     
		RestaurantDAOimpl res = new RestaurantDAOimpl();
		
		List<Restaurant> restaurants = res.getAllRestaurant();
		
		request.setAttribute("restaurants", restaurants);
		
		RequestDispatcher rd = request.getRequestDispatcher("restaurant.jsp");
		
		rd.forward(request, response);
		 
	 }


}