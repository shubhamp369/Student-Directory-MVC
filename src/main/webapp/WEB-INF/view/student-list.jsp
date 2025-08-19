<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>   
    <title>Student Directory</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>
</head>
<body class="container mt-4">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Student Directory</h2>
        <!-- ✅ Logout Button -->
        <a href="LogoutServlet" class="btn btn-danger">Logout</a>
    </div>

    <!-- Add Student button calls servlet command -->
    <a href="StudentControllerServlet?command=SHOW_ADD_FORM" class="btn btn-primary mb-3">Add Student</a>

    <table class="table table-bordered table-striped">
        <thead>
        <tr>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="tempStudent" items="${STUDENT_LIST}">
            <tr>
                <td>${tempStudent.firstName}</td>
                <td>${tempStudent.lastName}</td>
                <td>${tempStudent.email}</td>
                <td>
                    <a href="StudentControllerServlet?command=LOAD&studentId=${tempStudent.id}"
                       class="btn btn-warning btn-sm">Edit</a>
                    <a href="StudentControllerServlet?command=DELETE&studentId=${tempStudent.id}"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</body>
</html>
