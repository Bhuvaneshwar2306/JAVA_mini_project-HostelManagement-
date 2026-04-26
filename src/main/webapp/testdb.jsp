<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Database Connection</title>
</head>
<body>
    <h2>Database Connection Test</h2>
    <%
        String url = "jdbc:mysql://localhost:3306/";
        String dbName = "hostel_db";
        String driver = "com.mysql.cj.jdbc.Driver";
        String userName = "root";
        String password = "";
        
        try {
            Class.forName(driver);
            Connection conn = DriverManager.getConnection(url + dbName, userName, password);
            out.println("<p style='color:green'>✓ Connected to database successfully!</p>");
            
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SHOW TABLES");
            out.println("<p>Tables in database:</p><ul>");
            while(rs.next()) {
                out.println("<li>" + rs.getString(1) + "</li>");
            }
            out.println("</ul>");
            
            conn.close();
        } catch(Exception e) {
            out.println("<p style='color:red'>✗ Connection failed: " + e.getMessage() + "</p>");
            e.printStackTrace(response.getWriter());
        }
    %>
    <br>
    <a href="index.jsp">Back to Dashboard</a>
</body>
</html>