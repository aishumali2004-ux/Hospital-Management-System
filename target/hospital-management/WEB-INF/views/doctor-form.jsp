<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Doctor Form</title>
</head>
<body>
<h2>Doctor Form</h2>
<form action="/doctors" method="post">
    <input type="hidden" name="id" value="${doctor.id}"/>
    Name: <input type="text" name="name" value="${doctor.name}"/><br/>
    Degree: <input type="text" name="degree" value="${doctor.degree}"/><br/>
    Specialization: <input type="text" name="specialization" value="${doctor.specialization}"/><br/>
    Experience: <input type="number" name="experience" value="${doctor.experience}"/><br/>
    Fee: <input type="number" name="fee" value="${doctor.fee}"/><br/>
    <input type="submit" value="Save"/>
</form>
</body>
</html>
