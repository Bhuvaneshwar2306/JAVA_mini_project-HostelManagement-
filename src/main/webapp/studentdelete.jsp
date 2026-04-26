<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.model.Student" %>
<%@ page import="com.dao.HostelDAO" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Delete Student</title>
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
            max-width: 900px;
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
            border-bottom: 2px solid #dc3545;
        }
        
        .brand-header h2 {
            color: #dc3545;
            font-size: 28px;
        }
        
        .brand-header p {
            color: #764ba2;
            font-size: 14px;
        }
        
        .warning {
            background: #fff3cd;
            color: #856404;
            padding: 15px;
            margin-bottom: 25px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
            border-left: 4px solid #ffc107;
        }
        
        .delete-form {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            border: 1px solid #e0e0e0;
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
        
        .student-select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            background: white;
            cursor: pointer;
        }
        
        .student-select:focus {
            outline: none;
            border-color: #dc3545;
        }
        
        .btn-delete {
            width: 100%;
            padding: 14px;
            background: #dc3545;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .btn-delete:hover {
            background: #c82333;
            transform: translateY(-2px);
        }
        
        .btn-back {
            display: inline-block;
            margin-top: 20px;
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
        
        .students-table {
            margin-top: 30px;
        }
        
        .students-table h3 {
            color: #333;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #667eea;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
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
        
        .delete-btn {
            padding: 5px 12px;
            background: #dc3545;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
        }
        
        .delete-btn:hover {
            background: #c82333;
        }
        
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid #e0e0e0;
        }
        
        .student-count {
            background: #e7f3ff;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
        }
    </style>
    <script>
        function confirmDelete(studentId, studentName) {
            return confirm("Are you sure you want to delete student?\n\nID: " + studentId + "\nName: " + studentName + "\n\nThis action cannot be undone!");
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="brand-header">
            <h2>🐝 Student Hive</h2>
            <p>Delete Student Record</p>
        </div>
        
        <div class="warning">
            ⚠️ Warning: This action cannot be undone! Deleted records will be permanently removed.
        </div>
        
        <% 
            String message = (String) request.getAttribute("message");
            String messageType = (String) request.getAttribute("messageType");
            if (message != null) {
        %>
            <div class="message <%= messageType %>">
                <%= message %>
            </div>
        <% } %>
        
        <!-- Delete Form with Dropdown -->
        <div class="delete-form">
            <h3 style="margin-bottom: 15px; color: #333;">Delete by Selecting Student</h3>
            <form action="DeleteStudentServlet" method="post" onsubmit="return confirmDelete(document.getElementById('studentId').value, document.getElementById('studentId').options[document.getElementById('studentId').selectedIndex]?.text || '')">
                <div class="form-group">
                    <label>Select Student to Delete:</label>
                    <select name="studentId" id="studentId" class="student-select" required>
                        <option value="">-- Select a Student --</option>
                        <%
                            HostelDAO dao = new HostelDAO();
                            List<Student> allStudents = dao.getAllStudents();
                            if (allStudents != null && !allStudents.isEmpty()) {
                                for (Student s : allStudents) {
                        %>
                        <option value="<%= s.getStudentId() %>">
                            ID: <%= s.getStudentId() %> | <%= s.getStudentName() %> | Room: <%= s.getRoomNumber() %> | Pending: ₹<%= String.format("%.2f", s.getPendingFees()) %>
                        </option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>
                <button type="submit" class="btn-delete">🗑️ Delete Selected Student</button>
            </form>
        </div>
        
        <!-- OR Delete by Entering ID -->
        <div class="delete-form">
            <h3 style="margin-bottom: 15px; color: #333;">Or Delete by Entering ID</h3>
            <form action="DeleteStudentServlet" method="post" onsubmit="return confirmDelete(document.getElementById('directStudentId').value, 'Student')">
                <div class="form-group">
                    <label>Enter Student ID to Delete:</label>
                    <input type="number" name="studentId" id="directStudentId" class="student-select" placeholder="Enter Student ID" required>
                </div>
                <button type="submit" class="btn-delete">🗑️ Delete Student</button>
            </form>
        </div>
        
        <!-- List of All Students -->
        <div class="students-table">
            <h3>📋 Current Students List</h3>
            <div class="student-count">
                <strong>Total Students: 
                    <%
                        HostelDAO countDao = new HostelDAO();
                        int totalCount = countDao.getAllStudents().size();
                        out.print(totalCount);
                    %>
                </strong>
            </div>
            
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Room No</th>
                        <th>Admission Date</th>
                        <th>Fees Paid</th>
                        <th>Pending Fees</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        HostelDAO displayDao = new HostelDAO();
                        List<Student> students = displayDao.getAllStudents();
                        if (students != null && !students.isEmpty()) {
                            for (Student s : students) {
                    %>
                    <tr>
                        <td><%= s.getStudentId() %></td>
                        <td><%= s.getStudentName() %></td>
                        <td><%= s.getRoomNumber() %></td>
                        <td><%= s.getAdmissionDate() %></td>
                        <td>₹<%= String.format("%.2f", s.getFeesPaid()) %></td>
                        <td style="<%= s.getPendingFees() > 0 ? "color:#dc3545;font-weight:bold" : "color:#28a745" %>">
                            ₹<%= String.format("%.2f", s.getPendingFees()) %>
                        </td>
                        <td>
                            <form action="DeleteStudentServlet" method="post" style="margin:0" onsubmit="return confirmDelete(<%= s.getStudentId() %>, '<%= s.getStudentName() %>')">
                                <input type="hidden" name="studentId" value="<%= s.getStudentId() %>">
                                <button type="submit" class="delete-btn">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" style="text-align: center; padding: 40px;">No students found in database</td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
        
        <hr>
        
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
    </div>
</body>
</html>