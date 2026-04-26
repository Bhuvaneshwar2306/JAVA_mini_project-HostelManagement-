<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Add New Student</title>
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
        
        .info-box {
            background: #e7f3ff;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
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
        
        input, select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s;
        }
        
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        
        /* Style for date input */
        input[type="date"] {
            cursor: pointer;
            background: white;
        }
        
        input[type="date"]::-webkit-calendar-picker-indicator {
            cursor: pointer;
            padding: 5px;
            background-color: #667eea20;
            border-radius: 5px;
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
            margin-top: 10px;
            transition: transform 0.2s;
        }
        
        .btn-submit:hover {
            opacity: 0.9;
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
            text-align: center;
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
        }
        
        .error {
            background: #f8d7da;
            color: #721c24;
        }
        
        .total-fees {
            background: linear-gradient(135deg, #667eea20 0%, #764ba220 100%);
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            margin-top: 10px;
        }
        
        .info-text {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
        }
        
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid #e0e0e0;
        }
        
        .date-hint {
            background: #f8f9fa;
            padding: 8px;
            border-radius: 5px;
            margin-top: 5px;
            font-size: 12px;
            color: #666;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .date-hint button {
            background: #667eea;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
        }
        
        .date-hint button:hover {
            background: #764ba2;
        }
    </style>
    <script>
        function setTodayDate() {
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('admissionDate').value = today;
        }
        
        function clearDate() {
            document.getElementById('admissionDate').value = '';
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="brand-header">
            <h2>🐝 Student Hive</h2>
            <p>Add New Student - Registration Form</p>
        </div>
        
        <div class="info-box">
            <strong>📌 Important Information:</strong><br>
            • Total Semester Fee: ₹50,000<br>
            • Includes: Room rent, Meals (3 times), WiFi, Electricity, Water, Laundry, Gym access<br>
            • Late payment penalty: ₹500/day after due date<br>
            • Payment options: Online, UPI, Card, Cash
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
        
        <form action="AddStudentServlet" method="post">
            <div class="form-group">
                <label>Student ID:</label>
                <input type="number" name="studentId" placeholder="Enter unique ID (e.g., 1004)" required>
                <div class="info-text">Use a unique ID that doesn't exist in the system</div>
            </div>
            
            <div class="form-group">
                <label>Student Name:</label>
                <input type="text" name="studentName" placeholder="Enter full name" required>
            </div>
            
            <div class="form-group">
                <label>Room Number:</label>
                <input type="text" name="roomNumber" placeholder="e.g., A101, B202, C303" required>
                <div class="info-text">Format: Block Letter + Room Number (A101, B202, etc.)</div>
            </div>
            
            <div class="form-group">
                <label>Admission Date:</label>
                <input type="date" id="admissionDate" name="admissionDate" required>
                <div class="date-hint">
                    <span>📅 Click the calendar icon to select date</span>
                    <div>
                        <button type="button" onclick="setTodayDate()">📅 Today</button>
                        <button type="button" onclick="clearDate()">🗑️ Clear</button>
                    </div>
                </div>
                <div class="info-text">Select the student's admission date</div>
            </div>
            
            <div class="form-group">
                <label>Fees Paid (₹):</label>
                <input type="number" step="0.01" name="feesPaid" placeholder="Enter amount paid" required>
                <div class="info-text">Minimum: ₹0 | Maximum: ₹50,000</div>
            </div>
            
            <div class="total-fees">
                <strong>🏠 Total Semester Fees: ₹50,000</strong><br>
                <small>Pending fees will be calculated automatically</small>
            </div>
            
            <button type="submit" class="btn-submit">➕ Register Student</button>
        </form>
        
        <hr>
        
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
    </div>
</body>
</html>