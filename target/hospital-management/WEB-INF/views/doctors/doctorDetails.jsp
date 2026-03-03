<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Doctor Details</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #ECE3CE; /* soft cream */
            min-height: 100vh;
            padding-top: 50px;
            color: #333;
            background: url('https://megacheap3d.co.nz/wp-content/uploads/2022/09/MC22997-OmniPod-scene-2-0630-FI.jpg') repeat;
            background-size: cover;
        }

        h3 {
            color: #4F6F52; /* deep green */
            font-weight: 700;
            margin-bottom: 20px;
        }

        .card {
            background: #ffffffcc; /* semi-transparent white */
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 8px 20px rgba(79,111,82,0.2);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(79,111,82,0.3);
        }

        p strong {
            color: #4F6F52; /* highlight field names */
        }

        .btn-primary {
            background-color: #4F6F52; /* deep green button */
            border: none;
            border-radius: 25px;
            font-weight: 600;
            padding: 0.5rem 1.5rem;
            transition: transform 0.2s, opacity 0.2s;
        }

        .btn-primary:hover {
            opacity: 0.9;
            transform: scale(1.05);
        }

        .alert-danger {
            border-radius: 15px;
            background-color: #f8d7da;
            color: #842029;
        }
    </style>
</head>
<body>
<div class="container">

    <!-- Error message if doctor not found -->
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <!-- Doctor details -->
    <c:if test="${not empty doctor}">
        <div class="card mb-3">
            <h3>Doctor Details</h3>
            <p><strong>ID:</strong> ${doctor.id}</p>
            <p><strong>Name:</strong> ${doctor.name}</p>
            <p><strong>Degree:</strong> ${doctor.degree}</p>
            <p><strong>Specialty:</strong> ${doctor.specialty}</p>
            <p><strong>Experience (years):</strong> ${doctor.experience}</p>
            <p><strong>Fee:</strong> ₹${doctor.fee}</p>
        </div>
    </c:if>

    <a href="${pageContext.request.contextPath}/doctors" class="btn btn-primary">Back to Doctor List</a>

</div>
</body>
</html>
