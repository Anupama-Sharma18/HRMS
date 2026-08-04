<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

    <title>HRMS Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

<div class="container">

    <div class="row justify-content-center mt-5">

        <div class="col-md-4">

            <div class="card shadow">

                <div class="card-header text-center">

                    <h3>HRMS Login</h3>

                </div>

                <div class="card-body">

                    <form action="login" method="post">

                        <div class="mb-3">

                            <label>Email</label>

                            <input type="email"
                                   class="form-control"
                                   name="email"
                                   required>

                        </div>

                        <div class="mb-3">

                            <label>Password</label>

                            <input type="password"
                                   class="form-control"
                                   name="password"
                                   required>

                        </div>

                        <button class="btn btn-primary w-100">

                            Login

                        </button>

                    </form>

                    <br>

                    <%
                    String error = (String) request.getAttribute("error");
                    if(error != null){
                    %>

                    <p style="color:red"><%= error %></p>

                    <%
                    }
                    %>

                </div>

            </div>

        </div>

    </div>

</div>

</body>

</html>