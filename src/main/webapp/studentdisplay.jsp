<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - View Students</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            padding: 20px;
            background-image: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), 
                              url('https://images.unsplash.com/photo-1555854877-bab0e564b8d5?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            background-repeat: no-repeat;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 35px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
        
        .brand-header {
            text-align: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #667eea;
        }
        
        .brand-header h2 {
            color: #667eea;
            font-size: 28px;
        }
        
        .search-form {
            margin-bottom: 30px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            text-align: center;
        }
        
        .form-group {
            display: inline-block;
            margin-right: 10px;
        }
        
        input {
            padding: 10px 15px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            width: 200px;
        }
        
        .btn {
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        
        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-weight: bold;
        }
        
        tr:hover {
            background: #f5f5f5;
        }
        
        .btn-back {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 25px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
        }
        
        .pending-fee {
            color: #dc3545;
            font-weight: bold;
        }
        
        .paid-fee {
            color: #28a745;
            font-weight: bold;
        }
        
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid #e0e0e0;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="brand-header">
            <h2>🐝 Student Hive</h2>
            <p>View All Registered Students</p>
        </div>
        
        <div class="search-form">
            <form action="DisplayStudentsServlet" method="get">
                <div class="form-group">
                    <input type="number" name="studentId" placeholder="Enter Student ID (optional)">
                </div>
                <button type="submit" class="btn">🔍 Search</button>
                <a href="DisplayStudentsServlet" class="btn" style="background: #6c757d; text-decoration: none;">📋 Show All</a>
            </form>
        </div>
        
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            if(students != null && !students.isEmpty()) {
        %>
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Room No</th>
                        <th>Admission Date</th>
                        <th>Total Fees</th>
                        <th>Fees Paid</th>
                        <th>Pending Fees</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Student s : students) { %>
                        <tr>
                            <td><%= s.getStudentId() %></td>
                            <td><%= s.getStudentName() %></td>
                            <td><%= s.getRoomNumber() %></td>
                            <td><%= s.getAdmissionDate() %></td>
                            <td>₹<%= String.format("%.2f", s.getTotalFees()) %></td>
                            <td>₹<%= String.format("%.2f", s.getFeesPaid()) %></td>
                            <td class="<%= s.getPendingFees() > 0 ? "pending-fee" : "paid-fee" %>">
                                ₹<%= String.format("%.2f", s.getPendingFees()) %>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="no-data">
                <p>📭 No students found in the database!</p>
                <p style="margin-top: 10px;">Click "Add Student" to register new students.</p>
            </div>
        <% } %>
        
        <hr>
        
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
    </div>
</body>
</html>