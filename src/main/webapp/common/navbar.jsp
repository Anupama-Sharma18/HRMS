<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">

    <div class="container-fluid">

        <!-- Logo -->
        <a class="navbar-brand fw-bold" href="dashboard.jsp">
            HRMS
        </a>

        <!-- Toggle Button (Mobile) -->
        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <!-- Menu -->
        <div class="collapse navbar-collapse justify-content-end"
             id="navbarNav">

            <ul class="navbar-nav">

                <li class="nav-item">
                    <a class="nav-link" href="dashboard.jsp">
                        Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="leave">
                        Leave
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="documents">
                        Documents
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="employees">
                        Employees
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link text-danger" href="logout">
                        Sign Out
                    </a>
                </li>

            </ul>

        </div>

    </div>

</nav>