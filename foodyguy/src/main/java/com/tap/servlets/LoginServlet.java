package com.tap.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.tap.models.User;
import com.tap.util.DBconnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    
    private static final String LOGIN_QUERY = "SELECT * FROM `user` WHERE `username` = ? AND `password` = ?";
    private static final String UPDATE_LAST_LOGIN = "UPDATE `user` SET `lastLoginData` = ? WHERE `userId` = ?";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Please enter both username and password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        try {
            Connection con = DBconnection.getconnection();
            PreparedStatement pstmt = con.prepareStatement(LOGIN_QUERY);
            
            pstmt.setString(1, username.trim());
            pstmt.setString(2, password);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                User user = new User(
                    rs.getInt("userId"),
                    rs.getString("name"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("email"),
                    rs.getString("phoneNo"),
                    rs.getString("address"),
                    rs.getString("role"),
                    rs.getTimestamp("createDate"),
                    rs.getTimestamp("lastLoginData")
                );
                
                updateLastLoginDate(user.getUserId());
                
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getUserId());
                session.setAttribute("username", user.getUsername());
                session.setAttribute("userRole", user.getRole());
                
                String redirectURL = (String) session.getAttribute("redirectURL");
                if (redirectURL != null) {
                    session.removeAttribute("redirectURL");
                    response.sendRedirect(redirectURL);
                } else {
                    response.sendRedirect("GetAllRestaurantServlet");
                }
                
            } else {
                request.setAttribute("error", "Invalid username or password");
                request.setAttribute("username", username); 
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error occurred. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
    
    private void updateLastLoginDate(int userId) {
        try {
            Connection con = DBconnection.getconnection();
            PreparedStatement pstmt = con.prepareStatement(UPDATE_LAST_LOGIN);
            
            pstmt.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(2, userId);
            
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}