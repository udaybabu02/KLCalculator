package com.controller;

import com.dao.AttendanceDAOImpl;
import com.model.AttendanceRecord;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/calculate")
public class AttendanceServlet extends HttpServlet {
    private AttendanceDAOImpl dao = new AttendanceDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
           
            double l = Double.parseDouble(request.getParameter("lecture"));
            double t = Double.parseDouble(request.getParameter("tutorial"));
            double p = Double.parseDouble(request.getParameter("practical"));
            double s = Double.parseDouble(request.getParameter("skilling"));

            
            if (l > 100.0 || t > 100.0 || p > 100.0 || s > 100.0) {
                
                response.sendRedirect("index.jsp?error=limit_exceeded");
                return;
            }

           
            AttendanceRecord record = new AttendanceRecord();
            String sub = request.getParameter("subjectName");
            record.setSubjectName((sub == null || sub.isEmpty()) ? "General" : sub);
            record.setLecture(l);
            record.setTutorial(t);
            record.setPractical(p);
            record.setSkilling(s);

            
            if (dao.calculateAndSave(record)) {
                
                request.setAttribute("record", record);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } else {
                response.sendRedirect("index.jsp?error=db_fail");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=invalid_input");
        }
    }
}