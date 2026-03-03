<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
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
            position: relative;
        }

        body::before {
            content: "";
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.05) 0%, transparent 70%);
            animation: moveLight 20s linear infinite;
            pointer-events: none;
            z-index: 0;
        }

        @keyframes moveLight {
            0% { transform: translate(0,0) rotate(0deg); }
            50% { transform: translate(50px,50px) rotate(45deg); }
            100% { transform: translate(0,0) rotate(0deg); }
        }

        .container {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            position: relative;
            z-index: 1;
        }

        h2 {
            font-weight: 700;
            font-size: 2.5rem;
            text-shadow: 2px 2px 10px rgba(0,0,0,0.7);
            color: #0B3D91;
        }

        p {
            font-size: 1.2rem;
            text-shadow: 1px 1px 6px rgba(0,0,0,0.6);
            color: #E0E0E0;
        }

        .modules {
            display: flex;
            flex-wrap: wrap;
            gap: 1.5rem;
            justify-content: center;
            margin-top: 40px;
        }

        .card {
            background: rgba(255, 255, 255, 0.08);
            border: none;
            border-radius: 15px;
            backdrop-filter: blur(10px);
            transition: transform 0.3s, box-shadow 0.3s;
            padding: 30px 20px;
            width: 200px;
            text-align: center;
        }

        .card:hover {
            transform: translateY(-10px) scale(1.05);
            box-shadow: 0 15px 35px rgba(0,0,0,0.5);
        }

        .card i {
            font-size: 3rem;
            margin-bottom: 15px;
            transition: transform 0.3s, color 0.3s;
        }

        .card:hover i {
            transform: rotate(15deg) scale(1.2);
            color: #FFD700;
        }

        .card-title {
            font-weight: 600;
            color: #FFD700;
        }

        .card-text {
            margin-bottom: 15px;
            color: #E0E0E0;
        }

        .card a {
            border-radius: 25px;
            padding: 0.5rem 1.5rem;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary { background-color: #0B3D91; border-color: #0B3D91; color: #fff; }
        .btn-success { background-color: #0D9488; border-color: #0D9488; color: #fff; }
        .btn-warning { background-color: #FFC107; border-color: #FFC107; color: #000; }
        .btn-danger  { background-color: #DC3545; border-color: #DC3545; color: #fff; }

        .btn:hover { opacity: 0.9; }

    </style>
</head>
<body>

<div class="container">
    <h2>Welcome, ${user} 👋</h2>
    <p>Choose a section to manage:</p>

    <div class="modules">
        <!-- Doctors -->
        <div class="card">
            <i class="fa-solid fa-user-doctor"></i>
            <h4 class="card-title">Doctors</h4>
            <p class="card-text">Manage doctors’ details</p>
            <a href="${pageContext.request.contextPath}/doctors" class="btn btn-primary">Go</a>
        </div>

        <!-- Patients -->
        <div class="card">
            <i class="fa-solid fa-user-injured"></i>
            <h4 class="card-title">Patients</h4>
            <p class="card-text">Manage patients’ records</p>
            <a href="${pageContext.request.contextPath}/patients" class="btn btn-success">Go</a>
        </div>

        <!-- Appointments -->
        <div class="card">
            <i class="fa-solid fa-calendar-check"></i>
            <h4 class="card-title">Appointments</h4>
            <p class="card-text">Manage appointments</p>
            <a href="${pageContext.request.contextPath}/appointments" class="btn btn-warning">Go</a>
        </div>

        <!-- Logout -->
        <div class="card">
            <i class="fa-solid fa-right-from-bracket"></i>
            <h4 class="card-title">Logout</h4>
            <p class="card-text">Exit the system safely</p>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">Logout</a>
        </div>
    </div>
</div>

</body>
</html>
