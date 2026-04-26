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

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String reportType = request.getParameter("reportType");
        HostelDAO dao = new HostelDAO();
        List<Student> students = null;
        String title = "";
        
        if ("pending".equals(reportType)) {
            students = dao.getStudentsWithPendingFees();
            title = "Students with Pending Fees";
        } else if ("room".equals(reportType)) {
            String roomNumber = request.getParameter("roomNumber");
            students = dao.getStudentsByRoom(roomNumber);
            title = "Students in Room " + roomNumber;
        } else if ("dateRange".equals(reportType)) {
            String startDate = request.getParameter("startDate");
            String endDate = request.getParameter("endDate");
            students = dao.getStudentsByDateRange(startDate, endDate);
            title = "Students Admitted from " + startDate + " to " + endDate;
        }
        
        request.setAttribute("students", students);
        request.setAttribute("title", title);
        request.getRequestDispatcher("report_result.jsp").forward(request, response);
    }
}