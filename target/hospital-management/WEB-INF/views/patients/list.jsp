<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patients</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="text-center text-primary">Patients List</h2>

    <div class="mb-3 text-end">
        <form class="d-inline" action="${pageContext.request.contextPath}/patients/search" method="get">
            <input type="text" name="keyword" placeholder="Search by name/contact" 
                   class="form-control d-inline w-auto"/>
            <button class="btn btn-info">🔍 Search</button>
        </form>
        <a href="${pageContext.request.contextPath}/patients/new" class="btn btn-success">➕ Add Patient</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">🚪 Logout</a>
    </div>

    <table class="table table-bordered table-striped shadow-sm">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Dob</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="pat" items="${patients}">
            <tr>
                <td>${pat.id}</td>
                <td>${pat.name}</td>
                <td>${pat.phone}</td>
                <td>${pat.dob}</td>

                <td>
                    <a href="${pageContext.request.contextPath}/patients/${pat.id}" 
                       class="btn btn-info btn-sm">View</a>
                    <a href="${pageContext.request.contextPath}/patients/edit/${pat.id}" 
                       class="btn btn-warning btn-sm">Edit</a>
                    <a href="${pageContext.request.contextPath}/patients/delete/${pat.id}" 
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this patient?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
