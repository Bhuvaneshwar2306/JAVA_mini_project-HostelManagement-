<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Hostel Management System</title>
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
        }
        
        /* Header Section */
        .header {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .header h1 {
            color: #667eea;
            margin-bottom: 10px;
            font-size: 42px;
            letter-spacing: 2px;
        }
        
        .header h1 span {
            color: #764ba2;
        }
        
        .tagline {
            color: #666;
            font-size: 18px;
            margin-bottom: 10px;
        }
        
        /* Dashboard Cards */
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            cursor: pointer;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        
        .card h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 24px;
        }
        
        .card p {
            color: #666;
            margin-bottom: 20px;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            cursor: pointer;
            transition: opacity 0.3s;
        }
        
        .btn:hover {
            opacity: 0.9;
        }
        
        .footer {
            text-align: center;
            color: white;
            margin-top: 30px;
            padding: 20px;
            background: rgba(0,0,0,0.5);
            border-radius: 10px;
        }
        
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid rgba(255,255,255,0.2);
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>🐝 <span>Student</span> Hive</h1>
            <div class="tagline">Hostel Management System</div>
        </div>
        
        <!-- Dashboard Features Section -->
        <div class="dashboard">
            <!-- Add Student Card -->
            <div class="card" onclick="location.href='studentadd.jsp'">
                <h3>➕ Add Student</h3>
                <p>Register new students to the hostel with complete details</p>
                <div class="btn">Add Student</div>
            </div>
            
            <!-- Update Student Card -->
            <div class="card" onclick="location.href='searchstudent.jsp'">
                <h3>✏️ Update Student</h3>
                <p>Search and modify existing student information</p>
                <div class="btn">Update Student</div>
            </div>
            
            <!-- Delete Student Card -->
            <div class="card" onclick="location.href='studentdelete.jsp'">
                <h3>🗑️ Delete Student</h3>
                <p>Remove student records from the system</p>
                <div class="btn">Delete Student</div>
            </div>
            
            <!-- View Students Card -->
            <div class="card" onclick="location.href='DisplayStudentsServlet'">
                <h3>📋 View Students</h3>
                <p>View all or search specific student details</p>
                <div class="btn">View Students</div>
            </div>
            
            <!-- Reports Card -->
            <div class="card" onclick="location.href='reports.jsp'">
                <h3>📊 Reports & Analytics</h3>
                <p>Generate fee pending, room-wise, and date range reports</p>
                <div class="btn">Generate Reports</div>
            </div>
        </div>
        
        <!-- Footer -->
        <div class="footer">
            <p><strong>🐝 Student Hive Hostel Management System</strong></p>
            <p>📍 Near Alvas Institute Of Engineering And Technology, Mijar, Moodbidre, Dakshina Kannada (574227)</p>
            <p>📞 Contact: +91 98765 43210 | ✉️ Email: info@studenthive.com</p>
            <hr>
            <p>© 2024 Student Hive | All Rights Reserved</p>
        </div>
    </div>
</body>
</html>