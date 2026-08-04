package com.logger.hrms.servlet;

import com.logger.hrms.model.Leave;
import com.logger.hrms.model.LeaveType;
import com.logger.hrms.service.LeaveService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/leave")
public class LeaveServlet extends HttpServlet {

    private LeaveService leaveService = new LeaveService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // Approve/Reject Action
            String action = request.getParameter("action");

            if (action != null) {

                int leaveId = Integer.parseInt(request.getParameter("id"));

                if (action.equals("approve")) {
                    leaveService.approveLeave(leaveId);
                }

                if (action.equals("reject")) {
                    leaveService.rejectLeave(leaveId);
                }

                response.sendRedirect("leave");
                return;
            }

            // Show all leave requests
            List<Leave> leaves = leaveService.getAllLeaves();

            request.setAttribute("leaves", leaves);

            request.getRequestDispatcher("/leave.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Leave leave = new Leave();

            // Temporary employee id
            // Baad me session se log-in employee/admin ki id lena
            leave.setEmployeeId(1);

            leave.setType(
                    LeaveType.valueOf(request.getParameter("type"))
            );

            leave.setStartDate(
                    LocalDate.parse(request.getParameter("startDate"))
            );

            leave.setEndDate(
                    LocalDate.parse(request.getParameter("endDate"))
            );

            leave.setReason(
                    request.getParameter("reason")
            );

            leaveService.applyLeave(leave);

            response.sendRedirect("leave");

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

}