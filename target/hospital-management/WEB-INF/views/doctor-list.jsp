<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Doctors</title>
</head>
<body>
<h2>Doctor List</h2>
<a href="doctors/new">Add Doctor</a>
<table border="1">
    <tr>
        <th>ID</th><th>Name</th><th>Degree</th><th>Specialization</th><th>Actions</th>
    </tr>
    <c:forEach var="doc" items="${doctors}">
        <tr>
            <td>${doc.id}</td>
            <td>${doc.name}</td>
            <td>${doc.degree}</td>
            <td>${doc.specialization}</td>
            <td>
                <a href="doctors/edit/${doc.id}">Edit</a> |
                <a href="doctors/delete/${doc.id}">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
