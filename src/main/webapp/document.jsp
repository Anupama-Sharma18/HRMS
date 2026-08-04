<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.logger.hrms.model.Document" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <title>Documents</title>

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

        .table th{
            font-weight:600;
        }

        .table td{
            vertical-align:middle;
        }

    </style>

</head>

<body>

<jsp:include page="common/navbar.jsp"/>

<div class="container mt-4">

    <h2 class="fw-bold mb-4">

        My Documents

    </h2>

    <!-- Upload Card -->

    <div class="card shadow">

        <div class="card-body">

            <h4 class="mb-4">

                Upload

            </h4>

            <form action="documents"
                  method="post"
                  enctype="multipart/form-data">

                <div class="mb-3">

                    <input
                            type="file"
                            class="form-control"
                            name="document"
                            required>

                </div>

                <button
                        type="submit"
                        class="btn btn-primary btn-sm">

                    Upload

                </button>

                <p class="text-muted mt-3">

                    PDF, JPG, PNG up to 5 MB

                </p>

            </form>

        </div>

    </div>

    <!-- Document List -->

    <div class="card shadow mt-4">

        <div class="card-body">

            <table class="table table-hover">

                <thead class="table-light">

                <tr>

                    <th>File</th>

                    <th>Type</th>

                    <th>Size</th>

                    <th>Action</th>

                </tr>

                </thead>

                <tbody>

                <%

                    List<Document> documents =
                            (List<Document>) request.getAttribute("documents");

                    if(documents!=null && !documents.isEmpty()){

                        for(Document doc : documents){

                %>

                <tr>

                    <td>

                        <%=doc.getFileName()%>

                    </td>

                    <td>

                        <%=doc.getFileType()%>

                    </td>

                    <td>

                        <%=doc.getFileSize()%> bytes

                    </td>

                    <td>

                        <a href="download?id=<%=doc.getDocumentId()%>"
                           class="btn btn-link">

                            Download

                        </a>

                    </td>

                </tr>

                <%

                        }

                    }

                    else{

                %>

                <tr>

                    <td colspan="4"
                        class="text-center text-muted">

                        No Documents Uploaded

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