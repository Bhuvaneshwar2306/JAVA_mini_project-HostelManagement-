<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Select Student</title>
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
            max-width: 1000px;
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
        }
        
        tr:hover {
            background: #f5f5f5;
        }
        
        .btn-select {
            padding: 6px 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        
        .btn-select:hover {
            opacity: 0.9;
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
        
        .btn-back:hover {
            background: #5a6268;
        }
        
        .info {
            background: #d1ecf1;
            color: #0c5460;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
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
            <p>Select Student to Update</p>
        </div>
        
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            String searchName = (String) request.getAttribute("searchName");
            if (students != null && !students.isEmpty()) {
        %>
        <div class="info">
            Found <strong><%= students.size() %></strong> student(s) matching "<%= searchName %>"
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Room Number</th>
                    <th>Admission Date</th>
                    <th>Fees Paid</th>
                    <th>Pending Fees</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for(Student s : students) { %>
                    <tr>
                        <td><%= s.getStudentId() %></td>
                        <td><%= s.getStudentName() %></td>
                        <td><%= s.getRoomNumber() %></td>
                        <td><%= s.getAdmissionDate() %></td>
                        <td>₹<%= String.format("%.2f", s.getFeesPaid()) %></td>
                        <td>₹<%= String.format("%.2f", s.getPendingFees()) %></td>
                        <td>
                            <form action="SelectStudentServlet" method="post" style="margin:0">
                                <input type="hidden" name="studentId" value="<%= s.getStudentId() %>">
                                <button type="submit" class="btn-select">Select & Update</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <div class="info" style="background: #f8d7da; color: #721c24;">
                No students found! Please try again.
            </div>
        <% } %>
        
        <hr>
        
        <a href="searchstudent.jsp" class="btn-back">← Back to Search</a>
        <a href="index.jsp" class="btn-back">← Dashboard</a>
    </div>
</body>
</html>