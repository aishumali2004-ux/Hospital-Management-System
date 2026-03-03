<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <title>Doctors List</title>
</head>
<body>
<h2>All Doctors</h2>

<a href="${pageContext.request.contextPath}/doctors/new">➕ Add New Doctor</a>
<br/><br/>

<table border="1" cellpadding="8">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Degree</th>
        <th>Specialty</th>
        <th>Experience (Years)</th>
        <th>Fee</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="doctor" items="${doctors}">
        <tr>
            <td>${doctor.id}</td>
            <td>${doctor.name}</td>
            <td>${doctor.degree}</td>
            <td>${doctor.specialty}</td>
            <td>${doctor.experience}</td>
            <td>${doctor.fee}</td>
            <td>
                <a href="${pageContext.request.contextPath}/doctors/edit/${doctor.id}">✏️ Edit</a> |
                <a href="${pageContext.request.contextPath}/doctors/delete/${doctor.id}" onclick="return confirm('Are you sure?')">❌ Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
