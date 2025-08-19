<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Student</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>
</head>
<body class="container mt-4">
    <h2>Add Student</h2>
    <form action="StudentControllerServlet" method="post">
        <input type="hidden" name="command" value="ADD"/>

        <div class="mb-3">
            <label class="form-label">First Name</label>
            <input type="text" name="firstName" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Last Name</label>
            <input type="text" name="lastName" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required/>
        </div>

        <button type="submit" class="btn btn-success">Save</button>
        <a href="StudentControllerServlet?command=LIST" class="btn btn-secondary">Cancel</a>
    </form>
</body>
</html>
