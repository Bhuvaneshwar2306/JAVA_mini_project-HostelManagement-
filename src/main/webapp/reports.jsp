<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Reports</title>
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
            max-width: 800px;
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
        
        .report-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            transition: transform 0.3s;
            border: 1px solid #e0e0e0;
        }
        
        .report-card:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .report-card h3 {
            color: #667eea;
            margin-bottom: 10px;
            font-size: 20px;
        }
        
        .report-card p {
            color: #666;
            margin-bottom: 10px;
        }
        
        .form-group {
            margin-top: 15px;
        }
        
        label {
            display: inline-block;
            width: 100px;
            font-weight: bold;
            color: #333;
        }
        
        input {
            padding: 8px 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            margin-right: 10px;
            font-size: 14px;
        }
        
        input[type="date"] {
            cursor: pointer;
            width: 180px;
        }
        
        .btn {
            padding: 8px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
        }
        
        .btn:hover {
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
        
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid #e0e0e0;
        }
        
        .date-range-container {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            margin: 15px 0;
        }
        
        .date-field {
            flex: 1;
            min-width: 200px;
        }
        
        .date-field label {
            display: block;
            width: auto;
            margin-bottom: 8px;
        }
        
        .date-field input {
            width: 100%;
            margin-right: 0;
        }
        
        .button-group {
            text-align: center;
            margin-top: 20px;
        }
    </style>
    <script>
        function validateDates() {
            var startDate = document.getElementById('startDate').value;
            var endDate = document.getElementById('endDate').value;
            
            if (startDate === "" || endDate === "") {
                alert("Please select both start date and end date");
                return false;
            }
            
            if (new Date(startDate) > new Date(endDate)) {
                alert("Start date cannot be after end date");
                return false;
            }
            
            return true;
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="brand-header">
            <h2>🐝 Student Hive</h2>
            <p>Generate Reports & Analytics</p>
        </div>
        
        <!-- Report 1: Pending Fees -->
        <div class="report-card">
            <h3>📊 1. Students with Pending Fees</h3>
            <p>View all students who have outstanding fee payments</p>
            <a href="ReportServlet?reportType=pending" class="btn">Generate Report</a>
        </div>
        
        <!-- Report 2: Room-wise -->
        <div class="report-card">
            <h3>🏠 2. Students in a Particular Room</h3>
            <p>View all students allocated to a specific room</p>
            <form action="ReportServlet" method="get">
                <input type="hidden" name="reportType" value="room">
                <div class="form-group">
                    <label>Room Number:</label>
                    <input type="text" name="roomNumber" placeholder="e.g., A101" required>
                    <button type="submit" class="btn">Generate Report</button>
                </div>
            </form>
        </div>
        
        <!-- Report 3: Date Range -->
        <div class="report-card">
            <h3>📅 3. Students Admitted in Date Range</h3>
            <p>View students admitted between specific dates</p>
            <form action="ReportServlet" method="get" onsubmit="return validateDates()">
                <input type="hidden" name="reportType" value="dateRange">
                
                <div class="date-range-container">
                    <div class="date-field">
                        <label>📅 From Date:</label>
                        <input type="date" id="startDate" name="startDate" required>
                    </div>
                    
                    <div class="date-field">
                        <label>📅 To Date:</label>
                        <input type="date" id="endDate" name="endDate" required>
                    </div>
                </div>
                
                <div class="button-group">
                    <button type="submit" class="btn">Generate Report</button>
                </div>
            </form>
        </div>
        
        <hr>
        
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
    </div>
</body>
</html>