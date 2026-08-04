<%@ page import="com.logger.hrms.model.Employee" %>

<%
    Employee employee = (Employee) session.getAttribute("employee");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>

</head>
<body>
<!-- Navbar -->
<jsp:include page="common/navbar.jsp"/>

<%
    if(employee != null){
%>

<h1>Welcome <%= employee.getFullName() %></h1>

<h3>Your Role : <%= employee.getRole() %></h3>

<%
    }else{
%>

<h2>No User Found in Session</h2>

<%
    }
%>

</body>
</html>