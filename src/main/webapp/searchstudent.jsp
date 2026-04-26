<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Hive - Search Student</title>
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
            max-width: 650px;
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
        
        .search-section {
            margin-bottom: 30px;
        }
        
        .search-type {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
            justify-content: center;
        }
        
        .search-type label {
            cursor: pointer;
            font-weight: bold;
        }
        
        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .search-box input {
            flex: 1;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
        }
        
        .btn-search {
            padding: 12px 25px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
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
        
        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
        }
        
        .error {
            background: #f8d7da;
            color: #721c24;
        }
        
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid #e0e0e0;
        }
        
        .search-tip {
            color: #666;
            font-size: 13px;
            text-align: center;
        }
    </style>
    <script>
        function toggleSearchType() {
            let searchType = document.querySelector('input[name="searchType"]:checked').value;
            let searchInput = document.getElementById("searchInput");
            if (searchType === "id") {
                searchInput.placeholder = "Enter Student ID (e.g., 1001)";
                searchInput.type = "number";
            } else {
                searchInput.placeholder = "Enter Student Name (e.g., John Doe)";
                searchInput.type = "text";
            }
        }
        
        function validateSearch() {
            let searchValue = document.getElementById("searchInput").value.trim();
            if (searchValue === "") {
                alert("Please enter Student ID or Name to search");
                return false;
            }
            return true;
        }
    </script>
</head>
<body onload="toggleSearchType()">
    <div class="container">
        <div class="brand-header">
            <h2>🐝 Student Hive</h2>
            <p>Search Student to Update</p>
        </div>
        
        <form action="SearchStudentServlet" method="get" onsubmit="return validateSearch()">
            <div class="search-section">
                <div class="search-type">
                    <label>
                        <input type="radio" name="searchType" value="id" checked onchange="toggleSearchType()"> Search by Student ID
                    </label>
                    <label>
                        <input type="radio" name="searchType" value="name" onchange="toggleSearchType()"> Search by Student Name
                    </label>
                </div>
                
                <div class="search-box">
                    <input type="text" id="searchInput" name="searchValue" placeholder="Enter Student ID (e.g., 1001)">
                    <button type="submit" class="btn-search">🔍 Search Student</button>
                </div>
                <div class="search-tip">
                    Tip: You can search by full name or partial name
                </div>
            </div>
        </form>
        
        <% if(request.getAttribute("message") != null) { %>
            <div class="message error">
                <%= request.getAttribute("message") %>
            </div>
        <% } %>
        
        <hr>
        
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
    </div>
</body>
</html>