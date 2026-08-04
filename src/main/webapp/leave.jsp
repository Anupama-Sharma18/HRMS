<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.logger.hrms.model.Leave" %>
<%@ page import="com.logger.hrms.model.LeaveStatus" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <title>Leave Requests</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        body{
            background:#eef4fb;
        }

        .card{
            border:none;
            border-radius:12px;
        }

        textarea{
            resize:none;
        }

        .table th{
            font-weight:600;
        }

        .badge{
            padding:8px 12px;
            font-size:12px;
        }

    </style>

</head>

<body>

<jsp:include page="common/navbar.jsp"/>

<div class="container mt-4">

    <h2 class="fw-bold mb-4">
        Leave Requests
    </h2>

    <!-- Leave Form -->

    <div class="card shadow">

        <div class="card-body">

            <h5 class="mb-4">
                New Request
            </h5>

            <form action="leave" method="post">

                <div class="row">

                    <div class="col-md-4">

                        <label class="form-label">
                            Leave Type
                        </label>

                        <select
                                class="form-select"
                                name="type">

                            <option value="ANNUAL">
                                Annual
                            </option>

                            <option value="SICK">
                                Sick
                            </option>

                            <option value="CASUAL">
                                Casual
                            </option>

                            <option value="UNPAID">
                                Unpaid
                            </option>

                        </select>

                    </div>

                    <div class="col-md-4">

                        <label class="form-label">
                            Start Date
                        </label>

                        <input
                                type="date"
                                class="form-control"
                                name="startDate"
                                required>

                    </div>

                    <div class="col-md-4">

                        <label class="form-label">
                            End Date
                        </label>

                        <input
                                type="date"
                                class="form-control"
                                name="endDate"
                                required>

                    </div>

                </div>

                <div class="mt-3">

                    <label class="form-label">
                        Reason
                    </label>

                    <textarea
                            class="form-control"
                            rows="4"
                            name="reason"
                            required></textarea>

                </div>

                <button
                        type="submit"
                        class="btn btn-primary mt-3">

                    Submit Request

                </button>

            </form>

        </div>

    </div>

    <!-- Leave History -->

    <div class="card shadow mt-4">

        <div class="card-body">

            <h5 class="mb-3">
                Leave History
            </h5>

            <table class="table table-hover">

                <thead class="table-light">

                <tr>

                    <th>Employee ID</th>
                    <th>Type</th>
                    <th>Dates</th>
                    <th>Reason</th>
                    <th>Status</th>
                    <th>Action</th>

                </tr>

                </thead>

                <tbody>

                <%

                    List<Leave> leaves =
                            (List<Leave>) request.getAttribute("leaves");

                    if(leaves!=null && !leaves.isEmpty()){

                        for(Leave leave : leaves){

                %>

                <tr>

                    <td>

                        <%=leave.getEmployeeId()%>

                    </td>

                    <td>

                        <%=leave.getType()%>

                    </td>

                    <td>

                        <%=leave.getStartDate()%>

                        <br>

                        <%=leave.getEndDate()%>

                    </td>

                    <td>

                        <%=leave.getReason()%>

                    </td>

                    <td>

                        <%

                            if(leave.getStatus()== LeaveStatus.APPROVED){

                        %>

                        <span class="badge bg-success">

                            Approved

                        </span>

                        <%

                            }

                            else if(leave.getStatus()==LeaveStatus.REJECTED){

                        %>

                        <span class="badge bg-danger">

                            Rejected

                        </span>

                        <%

                            }

                            else{

                        %>

                        <span class="badge bg-warning text-dark">

                            Pending

                        </span>

                        <%

                            }

                        %>

                    </td>

                    <td>

                        <%

                            if(leave.getStatus()==LeaveStatus.PENDING){

                        %>

                        <a href="leave?action=approve&id=<%=leave.getLeaveId()%>"
                           class="btn btn-success btn-sm">

                            Approve

                        </a>

                        <a href="leave?action=reject&id=<%=leave.getLeaveId()%>"
                           class="btn btn-danger btn-sm">

                            Reject

                        </a>

                        <%

                            }

                            else{

                        %>

                        <span class="text-muted">

                            --

                        </span>

                        <%

                            }

                        %>

                    </td>

                </tr>

                <%

                        }

                    }

                    else{

                %>

                <tr>

                    <td colspan="6"
                        class="text-center text-muted">

                        No Leave Requests Found

                    </td>

                </tr>

                <%

                    }

                %>

                </tbody>

            </table>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>