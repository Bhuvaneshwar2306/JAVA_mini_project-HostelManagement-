package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DisplayStudentsServlet")
public class DisplayStudentsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HostelDAO dao = new HostelDAO();
        
        String studentIdParam = request.getParameter("studentId");
        List<Student> students;
        
        if (studentIdParam != null && !studentIdParam.isEmpty()) {
            int studentId = Integer.parseInt(studentIdParam);
            Student student = dao.getStudentById(studentId);
            students = student != null ? java.util.Arrays.asList(student) : new java.util.ArrayList<>();
        } else {
            students = dao.getAllStudents();
        }
        
        request.setAttribute("students", students);
        request.getRequestDispatcher("studentdisplay.jsp").forward(request, response);
    }
}