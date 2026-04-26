<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Update Student Form</title>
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
            max-width: 600px;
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
        
        .brand-header p {
            color: #764ba2;
            font-size: 14px;
        }
        
        .student-info {
            background: #e7f3ff;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            text-align: center;
            border-left: 4px solid #667eea;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: bold;
        }
        
        input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s;
        }
        
        input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        input[readonly] {
            background-color: #f5f5f5;
            cursor: not-allowed;
        }
        
        .btn-submit {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            opacity: 0.9;
        }
        
        .btn-back {
            display: inline-block;
            margin-top: 20px;
            margin-right: 10px;
            padding: 10px 25px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s;
        }
        
        .btn-back:hover {
            background: #5a6268;
        }
        
        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
        }
        
        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .total-fees {
            background: #f0f0f0;
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            margin-top: 10px;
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
            <p>Update Student Information</p>
        </div>
        
        <%
            Student student = (Student) request.getAttribute("student");
            if (student != null) {
        %>
        <div class="student-info">
            <strong>📋 Updating information for:</strong><br>
            Student ID: <%= student.getStudentId() %> | Name: <%= student.getStudentName() %>
        </div>
        
        <% if(request.getAttribute("message") != null) { %>
            <div class="message <%= request.getAttribute("messageType") %>">
                <%= request.getAttribute("message") %>
            </div>
        <% } %>
        
        <form action="UpdateStudentServlet" method="post">
            <div class="form-group">
                <label>Student ID:</label>
                <input type="number" name="studentId" value="<%= student.getStudentId() %>" readonly>
            </div>
            
            <div class="form-group">
                <label>Student Name:</label>
                <input type="text" name="studentName" value="<%= student.getStudentName() %>" required>
            </div>
            
            <div class="form-group">
                <label>Room Number:</label>
                <input type="text" name="roomNumber" value="<%= student.getRoomNumber() %>" placeholder="e.g., A101, B202" required>
            </div>
            
            <div class="form-group">
                <label>Admission Date:</label>
                <input type="date" name="admissionDate" value="<%= student.getAdmissionDate() %>" required>
            </div>
            
            <div class="form-group">
                <label>Fees Paid (₹):</label>
                <input type="number" step="0.01" name="feesPaid" value="<%= student.getFeesPaid() %>" required>
                <small style="color: #666; display: block; margin-top: 5px;">Minimum: ₹0 | Maximum: ₹50,000</small>
            </div>
            
            <div class="total-fees">
                <strong>🏠 Total Semester Fees: ₹50,000</strong><br>
                <small>Current Pending: ₹<%= String.format("%.2f", 50000 - student.getFeesPaid()) %></small>
            </div>
            
            <button type="submit" class="btn-submit">✏️ Update Student</button>
        </form>
        <% } else { %>
            <div class="message error">
                ❌ Student not found! Please search again.
            </div>
        <% } %>
        
        <hr>
        
        <a href="searchstudent.jsp" class="btn-back">🔍 Search Another</a>
        <a href="index.jsp" class="btn-back">← Dashboard</a>
    </div>
</body>
</html>