<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Appointment Form</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
</head>
<body class="bg-light">

<div class="container mt-4">
    <h2 class="text-center text-primary">${appointment.id == null ? "Book Appointment" : "Edit Appointment"}</h2>
    <form action="${pageContext.request.contextPath}/appointments/save" method="post" class="border p-4 bg-white shadow rounded">

        <input type="hidden" name="id" value="${appointment.id}"/>

        <div class="mb-3">
            <label class="form-label">Doctor</label>
            <select name="doctor.id" class="form-select" required>
                <c:forEach var="doc" items="${doctors}">
                    <option value="${doc.id}" ${appointment.doctor != null && appointment.doctor.id == doc.id ? 'selected' : ''}>
                        ${doc.name} (${doc.specialty})
                    </option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Patient</label>
            <select name="patient.id" class="form-select" required>
                <c:forEach var="pat" items="${patients}">
                    <option value="${pat.id}" ${appointment.patient != null && appointment.patient.id == pat.id ? 'selected' : ''}>
                        ${pat.name}
                    </option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Appointment Time</label>
            <input type="datetime-local" name="appointmentTime" class="form-control"
                   value="${appointment.appointmentTime}" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Status</label>
            <select name="status" class="form-select" required>
                <option value="Scheduled" ${appointment.status == 'Scheduled' ? 'selected' : ''}>Scheduled</option>
                <option value="Completed" ${appointment.status == 'Completed' ? 'selected' : ''}>Completed</option>
                <option value="Cancelled" ${appointment.status == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
            </select>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-primary">💾 Save</button>
            <a href="${pageContext.request.contextPath}/appointments" class="btn btn-secondary">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>
