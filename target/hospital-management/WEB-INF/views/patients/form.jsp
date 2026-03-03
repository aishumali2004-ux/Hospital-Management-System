<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Form</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="text-center text-primary">Patient Form</h2>
    <form action="${pageContext.request.contextPath}/patients/save" 
          method="post" 
          class="p-4 border rounded bg-white shadow-sm">
        
        <input type="hidden" name="id" value="${patient.id}"/>

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" value="${patient.name}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Contact</label>
            <input type="text" name="phone" value="${patient.phone}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">DOB</label>
<input type="date" name="dob" value="${patient.dob}" class="form-control" required/>

        </div>

        <button type="submit" class="btn btn-success">💾 Save</button>
        <a href="${pageContext.request.contextPath}/patients" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>
