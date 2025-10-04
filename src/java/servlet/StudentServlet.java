/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ex5.Student;
import ex5.StudentTable;
import java.io.IOException;
import java.math.BigDecimal;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author nithi
 */
public class StudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            BigDecimal gpa = new BigDecimal(request.getParameter("gpa"));


            if (StudentTable.findStudent(id) != null) {
                request.setAttribute("errorMsg", "Student ID already exists!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }

            Student s = new Student(id);
            s.setStudentname(name);
            s.setGpa(gpa);
            StudentTable.insertStudent(s);

            request.setAttribute("student", s);
            request.getRequestDispatcher("success.jsp").forward(request, response);

        } catch (NumberFormatException nfe) {
            request.setAttribute("errorMsg", "Invalid ID or GPA format.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("errorMsg", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
