<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Doctor Form</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            color: #E0E0E0;
            background: url('https://megacheap3d.co.nz/wp-content/uploads/2022/09/MC22997-OmniPod-scene-2-0630-FI.jpg') repeat;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card-form {
            background: rgba(255,255,255,0.08);
            border: none;
            border-radius: 15px;
            backdrop-filter: blur(10px);
            padding: 30px 25px;
            width: 400px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card-form:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.6);
        }

        h2 {
            font-weight: 700;
            font-size: 2rem;
            text-align: center;
            margin-bottom: 20px;
            color: #4F6F52 /* Deep blue */
            text-shadow: 2px 2px 8px rgba(0,0,0,0.6);
        }

        label {
            font-weight: 500;
            color: #E0E0E0;
        }

        .form-control {
            border-radius: 10px;
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.3);
            color: #fff;
        }

        .form-control:focus {
            background: rgba(255,255,255,0.25);
            color: #fff;
            border-color: #0B3D91;
            box-shadow: none;
        }

        .btn {
            border-radius: 25px;
            padding: 0.5rem 1.5rem;
            font-weight: 500;
            transition: transform 0.2s, opacity 0.2s;
        }

        .btn:hover {
            opacity: 0.9;
            transform: scale(1.05);
        }

        .btn-primary { background-color: #0B3D91; border-color: #0B3D91; color: #fff; }
        .btn-secondary { background-color: #6C757D; border-color: #6C757D; color: #fff; }

        .d-flex {
            justify-content: space-between;
        }
    </style>
</head>
<body>

<div class="card-form">
    <h2>
        ${doctor.id == null ? "Add Doctor" : "Edit Doctor"}
    </h2>

    <form method="post" action="${pageContext.request.contextPath}/doctors/save">
        <input type="hidden" name="id" value="${doctor.id}"/>

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" value="${doctor.name}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Degree</label>
            <input type="text" name="degree" value="${doctor.degree}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Specialty</label>
            <input type="text" name="specialty" value="${doctor.specialty}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Experience (years)</label>
            <input type="number" name="experience" value="${doctor.experience}" class="form-control" min="0" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Fee</label>
            <input type="number" step="0.01" name="fee" value="${doctor.fee}" class="form-control" required/>
        </div>

        <div class="d-flex mt-3">
            <a href="${pageContext.request.contextPath}/doctors" class="btn btn-secondary">Back</a>
            <button type="submit" class="btn btn-primary">Save</button>
        </div>
    </form>
</div>

</body>
</html>
