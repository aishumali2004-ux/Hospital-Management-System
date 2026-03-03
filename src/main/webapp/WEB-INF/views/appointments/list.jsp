<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Appointments List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
</head>
<body class="bg-light">

<div class="container mt-4">
    <h2 class="text-center text-primary">Appointments</h2>
    <div class="text-end mb-3">
        <a href="${pageContext.request.contextPath}/appointments/new" class="btn btn-success">➕ New Appointment</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">Logout</a>
    </div>

    <table class="table table-striped table-bordered">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Doctor</th>
            <th>Patient</th>
            <th>Time</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="appt" items="${appointments}">
            <tr>
                <td>${appt.id}</td>
                <td>${appt.doctor.name}</td>
                <td>${appt.patient.name}</td>
                <td>${appt.appointmentTime}</td>
                <td>${appt.status}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/appointments/edit/${appt.id}" class="btn btn-warning btn-sm">Edit</a>
                    <a href="${pageContext.request.contextPath}/appointments/delete/${appt.id}" class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this appointment?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
