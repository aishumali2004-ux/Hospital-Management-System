<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Doctors List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
</head>
<body class="bg-light">

<div class="container mt-5">
    <h2 class="text-center text-primary">Doctors List</h2>
    <div class="mb-3 text-end">
        <a href="${pageContext.request.contextPath}/doctors/new" class="btn btn-success">➕ Add Doctor</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">Logout</a>
    </div>

    <!-- Search Form -->
    <form class="row g-2 mb-3" method="get" action="">
        <div class="col">
            <input type="number" name="id" placeholder="Search by ID" class="form-control">
            <button type="submit" formaction="${pageContext.request.contextPath}/doctors/searchById" ...>Search</button>
        </div>
        <div class="col">
            <input type="number" name="experience" placeholder="Experience ≥" class="form-control">
            <button type="submit" formaction="${pageContext.request.contextPath}/doctors/searchByExp" ...>Search</button>
        </div>
        <div class="col">
            <input type="text" name="degree" placeholder="Degree" class="form-control">
			<button type="submit" formaction="${pageContext.request.contextPath}/doctors/searchByDegree" ...>Search</button>
        </div>
        <div class="col">
            <input type="text" name="specialty" placeholder="Specialty" class="form-control">
			<button type="submit" formaction="${pageContext.request.contextPath}/doctors/searchBySpecialty" ...>Search</button>
        </div>
    </form>

    <!-- Doctors Table -->
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Degree</th>
            <th>Specialty</th>
            <th>Experience (years)</th>
            <th>Fee</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="doc" items="${doctors}">
            <tr>
                <td>${doc.id}</td>
                <td>${doc.name}</td>
                <td>${doc.degree}</td>
                <td>${doc.specialty}</td>
                <td>${doc.experience}</td>
                <td>${doc.fee}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/doctors/edit/${doc.id}" class="btn btn-warning btn-sm">Edit</a>
                    <a href="${pageContext.request.contextPath}/doctors/delete/${doc.id}" class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this doctor?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
