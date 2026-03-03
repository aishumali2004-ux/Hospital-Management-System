<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<html>
<head>
    <title>Doctor Form</title>
</head>
<body>
<h2>${doctor.id == null ? "Add New Doctor" : "Edit Doctor"}</h2>

<form:form method="post" modelAttribute="doctor" action="${pageContext.request.contextPath}/doctors/save">
    <form:hidden path="id"/>

    <table>
        <tr>
            <td>Name:</td>
            <td><form:input path="name"/></td>
        </tr>
        <tr>
            <td>Degree:</td>
            <td><form:input path="degree"/></td>
        </tr>
        <tr>
            <td>Specialty:</td>
            <td><form:input path="specialty"/></td>
        </tr>
        <tr>
            <td>Experience (Years):</td>
            <td><form:input path="experience"/></td>
        </tr>
        <tr>
            <td>Fee:</td>
            <td><form:input path="fee"/></td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="Save"/>
                <a href="${pageContext.request.contextPath}/doctors">Cancel</a>
            </td>
        </tr>
    </table>
</form:form>

</body>
</html>
