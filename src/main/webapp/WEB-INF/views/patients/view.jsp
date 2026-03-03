<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Details</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="text-center text-primary">Patient Details</h2>
    <div class="card p-4 shadow-sm">
        <p><strong>ID:</strong> ${patient.id}</p>
        <p><strong>Name:</strong> ${patient.name}</p>
        <p><strong>Phone:</strong> ${patient.phone}</p>
        <p><strong>DOB:</strong> ${patient.dob}</p>

    </div>
    <div class="mt-3">
        <a href="${pageContext.request.contextPath}/patients" class="btn btn-secondary">⬅ Back</a>
    </div>
</div>
</body>
</html>
