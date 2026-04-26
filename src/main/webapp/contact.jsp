<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Contact Us</title>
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
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 35px;
        }
        
        .brand-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #667eea;
        }
        
        .brand-header h1 {
            color: #667eea;
            font-size: 36px;
        }
        
        .contact-info {
            margin: 20px 0;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }
        
        .contact-info h3 {
            color: #764ba2;
            margin-bottom: 10px;
        }
        
        .map-link {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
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
    </style>
</head>
<body>
    <div class="container">
        <div class="brand-header">
            <h1>🐝 Student Hive</h1>
            <p>Get In Touch With Us</p>
        </div>
        
        <div class="contact-info">
            <h3>📍 Our Address</h3>
            <p><strong>Student Hive Hostel</strong><br>
            Near Alvas Institute Of Engineering And Technology,<br>
            Mijar, Moodbidre,<br>
            Dakshina Kannada - 574227<br>
            Karnataka, India</p>
            <a href="https://maps.google.com/?q=Alvas+Institute+Of+Engineering+And+Technology+Mijar" target="_blank" class="map-link">🗺️ Open in Google Maps</a>
        </div>
        
        <div class="contact-info">
            <h3>📞 Phone Numbers</h3>
            <p>📱 Office: +91 98765 43210<br>
            🚨 Emergency (24/7): +91 98765 43211<br>
            📋 Manager: +91 98765 43212</p>
        </div>
        
        <div class="contact-info">
            <h3>✉️ Email Addresses</h3>
            <p>📧 General: info@studenthive.com<br>
            📧 Admissions: admissions@studenthive.com<br>
            📧 Complaints: support@studenthive.com</p>
        </div>
        
        <div class="contact-info">
            <h3>🕒 Office Hours</h3>
            <p>Monday - Saturday: 9:00 AM - 6:00 PM<br>
            Sunday: Closed (Emergency services available)<br>
            Hostel Reception: 24/7 Open</p>
        </div>
        
        <div class="contact-info">
            <h3>🚌 Nearby Landmarks</h3>
            <p>• Alvas Institute Of Engineering And Technology - 500m<br>
            • Mijar Bus Stand - 1km<br>
            • Moodbidre Town - 5km<br>
            • Mangalore City - 35km</p>
        </div>
        
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
    </div>
</body>
</html>