package com.dao;

import com.model.Student;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HostelDAO {
    
    // Database connection parameters - CHANGE THESE
    private static final String URL = "jdbc:mysql://localhost:3306/hostel_db?useSSL=false&serverTimezone=UTC";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root123"; // Change if you have a password
    
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
    
    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
    
    // 1. ADD STUDENT
    public boolean addStudent(Student student) {
        String query = "INSERT INTO HostelStudents (StudentID, StudentName, RoomNumber, AdmissionDate, FeesPaid, PendingFees) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, student.getStudentId());
            pstmt.setString(2, student.getStudentName());
            pstmt.setString(3, student.getRoomNumber());
            pstmt.setDate(4, new java.sql.Date(student.getAdmissionDate().getTime()));
            pstmt.setDouble(5, student.getFeesPaid());
            pstmt.setDouble(6, student.getPendingFees());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 2. UPDATE STUDENT
    public boolean updateStudent(Student student) {
        String query = "UPDATE HostelStudents SET StudentName=?, RoomNumber=?, AdmissionDate=?, FeesPaid=?, PendingFees=? WHERE StudentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, student.getStudentName());
            pstmt.setString(2, student.getRoomNumber());
            pstmt.setDate(3, new java.sql.Date(student.getAdmissionDate().getTime()));
            pstmt.setDouble(4, student.getFeesPaid());
            pstmt.setDouble(5, student.getPendingFees());
            pstmt.setInt(6, student.getStudentId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 3. DELETE STUDENT
    public boolean deleteStudent(int studentId) {
        String query = "DELETE FROM HostelStudents WHERE StudentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 4. GET STUDENT BY ID
    public Student getStudentById(int studentId) {
        String query = "SELECT * FROM HostelStudents WHERE StudentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return extractStudent(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // 5. GET ALL STUDENTS
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM HostelStudents ORDER BY StudentID";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // 6. GET STUDENTS WITH PENDING FEES
    public List<Student> getStudentsWithPendingFees() {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM HostelStudents WHERE PendingFees > 0 ORDER BY PendingFees DESC";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // 7. GET STUDENTS BY ROOM
    public List<Student> getStudentsByRoom(String roomNumber) {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM HostelStudents WHERE RoomNumber = ? ORDER BY StudentName";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, roomNumber);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // 8. GET STUDENTS BY DATE RANGE
    public List<Student> getStudentsByDateRange(String startDate, String endDate) {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM HostelStudents WHERE AdmissionDate BETWEEN ? AND ? ORDER BY AdmissionDate";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setDate(1, Date.valueOf(startDate));
            pstmt.setDate(2, Date.valueOf(endDate));
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // 9. CHECK IF STUDENT EXISTS
    public boolean studentExists(int studentId) {
        String query = "SELECT COUNT(*) FROM HostelStudents WHERE StudentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // 10. SEARCH STUDENTS BY NAME (Partial match) - FOR UPDATE FEATURE
    public List<Student> searchStudentsByName(String name) {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM HostelStudents WHERE StudentName LIKE ? ORDER BY StudentID";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, "%" + name + "%");
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // 11. GET TOTAL NUMBER OF STUDENTS
    public int getTotalStudentCount() {
        String query = "SELECT COUNT(*) FROM HostelStudents";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // 12. GET TOTAL PENDING FEES AMOUNT
    public double getTotalPendingFees() {
        String query = "SELECT SUM(PendingFees) FROM HostelStudents";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getDouble(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Helper method to extract Student from ResultSet
    private Student extractStudent(ResultSet rs) throws SQLException {
        Student student = new Student();
        student.setStudentId(rs.getInt("StudentID"));
        student.setStudentName(rs.getString("StudentName"));
        student.setRoomNumber(rs.getString("RoomNumber"));
        student.setAdmissionDate(rs.getDate("AdmissionDate"));
        student.setTotalFees(50000.00);
        student.setFeesPaid(rs.getDouble("FeesPaid"));
        student.setPendingFees(rs.getDouble("PendingFees"));
        return student;
    }
    
    // Method to test database connection (for debugging)
    public boolean testConnection() {
        try (Connection conn = getConnection()) {
            return conn != null && !conn.isClosed();
        } catch (SQLException e) {
            System.out.println("Database connection test failed: " + e.getMessage());
            return false;
        }
    }
    
    // Method to create table if not exists (for setup)
    public void createTableIfNotExists() {
        String createTableSQL = "CREATE TABLE IF NOT EXISTS HostelStudents (" +
                                "StudentID INT PRIMARY KEY," +
                                "StudentName VARCHAR(100) NOT NULL," +
                                "RoomNumber VARCHAR(10) NOT NULL," +
                                "AdmissionDate DATE NOT NULL," +
                                "FeesPaid DECIMAL(10,2) DEFAULT 0.00," +
                                "PendingFees DECIMAL(10,2) DEFAULT 50000.00" +
                                ")";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {
            
            stmt.execute(createTableSQL);
            System.out.println("Table HostelStudents checked/created successfully");
            
        } catch (SQLException e) {
            System.out.println("Error creating table: " + e.getMessage());
            e.printStackTrace();
        }
    }
}