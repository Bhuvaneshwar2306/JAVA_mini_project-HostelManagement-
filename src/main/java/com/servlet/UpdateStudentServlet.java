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

@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            String studentName = request.getParameter("studentName");
            String roomNumber = request.getParameter("roomNumber");
            String admissionDate = request.getParameter("admissionDate");
            double feesPaid = Double.parseDouble(request.getParameter("feesPaid"));
            double pendingFees = 50000 - feesPaid;
            
            Student student = new Student();
            student.setStudentId(studentId);
            student.setStudentName(studentName);
            student.setRoomNumber(roomNumber);
            student.setAdmissionDate(new SimpleDateFormat("yyyy-MM-dd").parse(admissionDate));
            student.setFeesPaid(feesPaid);
            student.setPendingFees(pendingFees);
            
            HostelDAO dao = new HostelDAO();
            boolean success = dao.updateStudent(student);
            
            if (success) {
                request.setAttribute("message", "Student updated successfully!");
            } else {
                request.setAttribute("message", "Student not found!");
            }
            request.getRequestDispatcher("studentupdate.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("studentupdate.jsp").forward(request, response);
        }
    }
}