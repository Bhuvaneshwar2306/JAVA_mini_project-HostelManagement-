package com.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.dao.HostelDAO;
import com.model.Student;

@WebServlet("/SearchStudentServlet")
public class SearchStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String searchType = request.getParameter("searchType");
        String searchValue = request.getParameter("searchValue");
        
        HostelDAO dao = new HostelDAO();
        
        try {
            if ("id".equals(searchType)) {
                int studentId = Integer.parseInt(searchValue);
                Student student = dao.getStudentById(studentId);
                
                if (student != null) {
                    request.setAttribute("student", student);
                    request.getRequestDispatcher("updateStudentForm.jsp").forward(request, response);
                } else {
                    request.setAttribute("message", "No student found with ID: " + studentId);
                    request.getRequestDispatcher("searchstudent.jsp").forward(request, response);
                }
                
            } else if ("name".equals(searchType)) {
                List<Student> students = dao.searchStudentsByName(searchValue);
                
                if (students != null && !students.isEmpty()) {
                    if (students.size() == 1) {
                        request.setAttribute("student", students.get(0));
                        request.getRequestDispatcher("updateStudentForm.jsp").forward(request, response);
                    } else {
                        request.setAttribute("students", students);
                        request.setAttribute("searchName", searchValue);
                        request.getRequestDispatcher("studentListForUpdate.jsp").forward(request, response);
                    }
                } else {
                    request.setAttribute("message", "No students found with name containing: " + searchValue);
                    request.getRequestDispatcher("searchstudent.jsp").forward(request, response);
                }
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("message", "Invalid Student ID format");
            request.getRequestDispatcher("searchstudent.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("searchstudent.jsp").forward(request, response);
        }
    }
}