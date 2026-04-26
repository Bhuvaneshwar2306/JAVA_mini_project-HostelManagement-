<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Report Result</title>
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
        
        .subtitle {
            text-align: center;
            color: #764ba2;
            margin-bottom: 30px;
            font-size: 18px;
            font-weight: bold;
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
        
        .btn-back {
            display: inline-block;
            margin-top: 20px;
            margin-right: 10px;
            padding: 10px 25px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        
        .btn-print {
            background: #28a745;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
        }
        
        .summary {
            margin-top: 20px;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 5px;
            text-align: right;
        }
        
        .pending-fee {
            color: #dc3545;
            font-weight: bold;
        }
        
        .paid-fee {
            color: #28a745;
            font-weight: bold;
        }
    </style>
    <script>
        function printReport() {
            window.print();
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="brand-header">
            <h2>🐝 Student Hive</h2>
            <p>Report Result</p>
        </div>
        
        <div class="subtitle"><%= request.getAttribute("title") %></div>
        
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            if(students != null && !students.isEmpty()) {
                double totalPendingFees = 0;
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
                    <% for(Student s : students) { 
                        totalPendingFees += s.getPendingFees();
                    %>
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
            
            <div class="summary">
                <strong>Total Students: <%= students.size() %></strong><br>
                <strong>Total Pending Fees: ₹<%= String.format("%.2f", totalPendingFees) %></strong>
            </div>
        <% } else { %>
            <div class="no-data">
                <p>📭 No records found for this report!</p>
            </div>
        <% } %>
        
        <div>
            <a href="reports.jsp" class="btn-back">← Back to Reports</a>
            <a href="javascript:void(0)" onclick="printReport()" class="btn-back btn-print">🖨️ Print Report</a>
            <a href="index.jsp" class="btn-back">🏠 Dashboard</a>
        </div>
    </div>
</body>
</html>