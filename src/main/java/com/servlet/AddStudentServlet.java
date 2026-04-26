package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;
import java.io.IOException;
import java.text.SimpleDateFormat;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Get form data
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String studentName = request.getParameter("studentName");
            String roomNumber = request.getParameter("roomNumber");
            String admissionDateStr = request.getParameter("admissionDate");
            double feesPaid = Double.parseDouble(request.getParameter("feesPaid"));
            
            // Calculate pending fees
            double totalFees = 50000;
            double pendingFees = totalFees - feesPaid;
            
            // Validate fees paid
            if (feesPaid > totalFees) {
                request.setAttribute("message", "Error: Fees Paid cannot exceed ₹50,000!");
                request.getRequestDispatcher("studentadd.jsp").forward(request, response);
                return;
            }
            
            // Create student object
            Student student = new Student();
            student.setStudentId(studentId);
            student.setStudentName(studentName);
            student.setRoomNumber(roomNumber);
            
            // Parse date
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            student.setAdmissionDate(sdf.parse(admissionDateStr));
            student.setFeesPaid(feesPaid);
            student.setPendingFees(pendingFees);
            
            // Add to database
            HostelDAO dao = new HostelDAO();
            
            // Check if student already exists
            if (dao.studentExists(studentId)) {
                request.setAttribute("message", "Error: Student ID " + studentId + " already exists! Please use a different ID.");
                request.getRequestDispatcher("studentadd.jsp").forward(request, response);
                return;
            }
            
            boolean success = dao.addStudent(student);
            
            if (success) {
                request.setAttribute("message", "Success! Student " + studentName + " has been added.");
                request.setAttribute("messageType", "success");
            } else {
                request.setAttribute("message", "Error: Could not add student. Please check the database connection.");
                request.setAttribute("messageType", "error");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("message", "Error: Please enter valid numbers for Student ID and Fees Paid.");
            request.setAttribute("messageType", "error");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.setAttribute("messageType", "error");
        }
        
        request.getRequestDispatcher("studentadd.jsp").forward(request, response);
    }
}