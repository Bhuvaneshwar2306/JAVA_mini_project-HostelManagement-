package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.dao.HostelDAO;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            
            HostelDAO dao = new HostelDAO();
            
            // Get student name for confirmation message
            String studentName = "Student";
            if (dao.studentExists(studentId)) {
                studentName = dao.getStudentById(studentId).getStudentName();
            }
            
            if (!dao.studentExists(studentId)) {
                request.setAttribute("message", "Error: Student ID " + studentId + " does not exist!");
                request.setAttribute("messageType", "error");
                request.getRequestDispatcher("studentdelete.jsp").forward(request, response);
                return;
            }
            
            boolean success = dao.deleteStudent(studentId);
            
            if (success) {
                request.setAttribute("message", "Success! Student " + studentName + " (ID: " + studentId + ") has been deleted.");
                request.setAttribute("messageType", "success");
            } else {
                request.setAttribute("message", "Error: Could not delete student.");
                request.setAttribute("messageType", "error");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("message", "Error: Please enter a valid Student ID.");
            request.setAttribute("messageType", "error");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.setAttribute("messageType", "error");
        }
        
        request.getRequestDispatcher("studentdelete.jsp").forward(request, response);
    }
}