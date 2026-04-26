package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.dao.HostelDAO;
import com.model.Student;

@WebServlet("/SelectStudentServlet")
public class SelectStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            
            HostelDAO dao = new HostelDAO();
            Student student = dao.getStudentById(studentId);
            
            if (student != null) {
                request.setAttribute("student", student);
                request.getRequestDispatcher("updateStudentForm.jsp").forward(request, response);
            } else {
                request.setAttribute("message", "Student not found!");
                request.getRequestDispatcher("searchstudent.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("searchstudent.jsp").forward(request, response);
        }
    }
}