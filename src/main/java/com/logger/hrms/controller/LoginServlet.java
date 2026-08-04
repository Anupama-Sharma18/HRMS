package com.logger.hrms.controller;

import com.logger.hrms.model.Employee;
import com.logger.hrms.service.LoginService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private LoginService service = new LoginService();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("Email : " + email);
        System.out.println("Password : " + password);

        Employee employee = service.login(email, password);

        System.out.println(employee);
        if (employee != null) {

            HttpSession session = request.getSession();

            session.setAttribute("employee", employee);
            session.setAttribute("name", employee.getFullName());
            session.setAttribute("role", employee.getRole());

            response.sendRedirect("dashboard.jsp");

        } else {

            request.setAttribute("error", "Invalid Email or Password");
            request.getRequestDispatcher("login.jsp")
                    .forward(request, response);
        }
    }
}