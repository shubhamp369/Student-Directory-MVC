<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Edit Student</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>
</head>
<body class="container mt-4">
    <h2>Edit Student</h2>
    <form action="StudentControllerServlet" method="post">
        <input type="hidden" name="command" value="UPDATE"/>
        <input type="hidden" name="studentId" value="${THE_STUDENT.id}"/>

        <div class="mb-3">
            <label class="form-label">First Name</label>
            <input type="text" name="firstName" value="${THE_STUDENT.firstName}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Last Name</label>
            <input type="text" name="lastName" value="${THE_STUDENT.lastName}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" value="${THE_STUDENT.email}" class="form-control" required/>
        </div>

        <button type="submit" class="btn btn-primary">Save Changes</button>
        <a href="StudentControllerServlet?command=LIST" class="btn btn-secondary">Cancel</a>
    </form>
</body>
</html>
