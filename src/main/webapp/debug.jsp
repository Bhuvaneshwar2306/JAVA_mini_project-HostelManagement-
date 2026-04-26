<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Debug - Database Check</title>
    <style>
        body { font-family: monospace; padding: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #667eea; color: white; }
        .success { color: green; }
        .error { color: red; }
    </style>
</head>
<body>
    <h1>Database Debug Information</h1>
    
    <h2>1. Connection Test</h2>
    <%
        String url = "jdbc:mysql://localhost:3306/hostel_db?useSSL=false";
        String username = "root";
        String password = "";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url, username, password);
            out.println("<p class='success'>✓ Connected to database successfully!</p>");
            
            // Check table structure
            DatabaseMetaData meta = conn.getMetaData();
            ResultSet tables = meta.getTables(null, null, "HostelStudents", null);
            if (tables.next()) {
                out.println("<p class='success'>✓ Table 'HostelStudents' exists</p>");
                
                // Get all records
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM HostelStudents");
                
                out.println("<h2>2. Current Records in Database</h2>");
                out.println("<table>");
                out.println("<tr><th>Student ID</th><th>Name</th><th>Room</th><th>Admission Date</th><th>Fees Paid</th><th>Pending Fees</th></tr>");
                
                boolean hasRecords = false;
                while(rs.next()) {
                    hasRecords = true;
                    out.println("<tr>");
                    out.println("<td>" + rs.getInt("StudentID") + "</td>");
                    out.println("<td>" + rs.getString("StudentName") + "</td>");
                    out.println("<td>" + rs.getString("RoomNumber") + "</td>");
                    out.println("<td>" + rs.getDate("AdmissionDate") + "</td>");
                    out.println("<td>" + rs.getDouble("FeesPaid") + "</td>");
                    out.println("<td>" + rs.getDouble("PendingFees") + "</td>");
                    out.println("</tr>");
                }
                
                if (!hasRecords) {
                    out.println("<tr><td colspan='6' style='text-align:center'>No records found</td></tr>");
                }
                out.println("</table>");
                
                // Get next available ID suggestion
                rs = stmt.executeQuery("SELECT MAX(StudentID) as maxId FROM HostelStudents");
                if(rs.next()) {
                    int maxId = rs.getInt("maxId");
                    out.println("<h2>3. Next Available Student ID</h2>");
                    out.println("<p>Suggested next ID: <strong>" + (maxId + 1) + "</strong></p>");
                }
                
                conn.close();
            } else {
                out.println("<p class='error'>✗ Table 'HostelStudents' does not exist!</p>");
                out.println("<p>Please run the CREATE TABLE command:</p>");
                out.println("<pre>CREATE TABLE HostelStudents (\n" +
                           "    StudentID INT PRIMARY KEY,\n" +
                           "    StudentName VARCHAR(100) NOT NULL,\n" +
                           "    RoomNumber VARCHAR(10) NOT NULL,\n" +
                           "    AdmissionDate DATE NOT NULL,\n" +
                           "    TotalFees DECIMAL(10,2) DEFAULT 50000.00,\n" +
                           "    FeesPaid DECIMAL(10,2) DEFAULT 0.00,\n" +
                           "    PendingFees DECIMAL(10,2) DEFAULT 50000.00\n" +
                           ");</pre>");
            }
            
        } catch(Exception e) {
            out.println("<p class='error'>✗ Error: " + e.getMessage() + "</p>");
            e.printStackTrace(response.getWriter());
        }
    %>
    
    <br>
    <a href="studentadd.jsp">Back to Add Student</a> | 
    <a href="index.jsp">Back to Dashboard</a>
</body>
</html>