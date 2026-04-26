package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/TestDB")
public class TestDB extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        out.println("<html><body>");
        out.println("<h2>Database Connection Test</h2>");
        
        // Test 1: Check if driver is available
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("<p style='color:green'>✓ MySQL JDBC Driver found</p>");
        } catch (ClassNotFoundException e) {
            out.println("<p style='color:red'>✗ MySQL JDBC Driver NOT found! Add mysql-connector jar</p>");
            out.println("<p>Error: " + e.getMessage() + "</p>");
        }
        
        // Test 2: Try to connect
        String url = "jdbc:mysql://localhost:3306/";
        String dbName = "hostel_db";
        String username = "root";
        String password = ""; // Change if you have a password
        
        try {
            Connection conn = DriverManager.getConnection(url + dbName, username, password);
            out.println("<p style='color:green'>✓ Connected to database 'hostel_db'</p>");
            
            // Test 3: Check if table exists
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SHOW TABLES LIKE 'HostelStudents'");
            if (rs.next()) {
                out.println("<p style='color:green'>✓ Table 'HostelStudents' exists</p>");
                
                // Show existing records
                rs = stmt.executeQuery("SELECT * FROM HostelStudents");
                out.println("<h3>Current Records:</h3>");
                out.println("<table border='1' cellpadding='5'>");
                out.println("<tr><th>ID</th><th>Name</th><th>Room</th><th>Date</th><th>Fees Paid</th><th>Pending</th></tr>");
                
                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
                    out.println("<tr>");
                    out.println("<td>" + rs.getInt("StudentID") + "</td>");
                    out.println("<td>" + rs.getString("StudentName") + "</td>");
                    out.println("<td>" + rs.getString("RoomNumber") + "</td>");
                    out.println("<td>" + rs.getDate("AdmissionDate") + "</td>");
                    out.println("<td>" + rs.getDouble("FeesPaid") + "</td>");
                    out.println("<td>" + rs.getDouble("PendingFees") + "</td>");
                    out.println("</tr>");
                }
                
                if (!hasData) {
                    out.println("<tr><td colspan='6' align='center'>No records found</td></tr>");
                }
                out.println("</table>");
                
                // Get next available ID
                rs = stmt.executeQuery("SELECT MAX(StudentID) as maxId FROM HostelStudents");
                if (rs.next()) {
                    int maxId = rs.getInt("maxId");
                    if (maxId > 0) {
                        out.println("<p><strong>Next available Student ID: " + (maxId + 1) + "</strong></p>");
                    } else {
                        out.println("<p><strong>No records yet. Try Student ID: 1001</strong></p>");
                    }
                }
                
            } else {
                out.println("<p style='color:red'>✗ Table 'HostelStudents' does NOT exist!</p>");
                out.println("<p>Please run this SQL command:</p>");
                out.println("<pre>CREATE TABLE HostelStudents (\n" +
                           "    StudentID INT PRIMARY KEY,\n" +
                           "    StudentName VARCHAR(100) NOT NULL,\n" +
                           "    RoomNumber VARCHAR(10) NOT NULL,\n" +
                           "    AdmissionDate DATE NOT NULL,\n" +
                           "    TotalFees DECIMAL(10,2) DEFAULT 50000.00,\n" +
                           "    FeesPaid DECIMAL(10,2) DEFAULT 0.00,\n" +
                           "    PendingFees DECIMAL(10,2) DEFAULT 50000.00\n" +
                           ");</pre>");
            }
            
            conn.close();
            
        } catch (SQLException e) {
            out.println("<p style='color:red'>✗ Database connection failed!</p>");
            out.println("<p>Error: " + e.getMessage() + "</p>");
            out.println("<p>Check:</p>");
            out.println("<ul>");
            out.println("<li>MySQL is running</li>");
            out.println("<li>Database 'hostel_db' exists</li>");
            out.println("<li>Username/password is correct</li>");
            out.println("</ul>");
        }
        
        out.println("<br><a href='studentadd.jsp'>Back to Add Student</a>");
        out.println("</body></html>");
    }
}