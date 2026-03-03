<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hospital Management System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('https://p.turbosquid.com/ts-thumb/vU/NK6rQV/YN/image12/png/1701466079/1920x1080/fit_q87/9e801eeb22f0e5c5c615ef2a00ef749cba04bf6f/image12.jpg') repeat;
            background-size: cover;
            animation: scrollBackground 40s linear infinite; /* Continuous scrolling */
            color: #fff;
        }

        
         /* Sticky Header */
        header {
            position: sticky;
            top: 0;
            z-index: 1000;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(6px);
            padding: 1rem;
            text-align: center;
            border-bottom: 2px solid #4F6F52;
        }

        header h1 {
            font-size: 2.2rem;
            font-weight: 800;
            margin: 0;
            letter-spacing: 2px;
            text-transform: uppercase;
            background: linear-gradient(90deg, #4F6F52, #ECE3CE);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.5);
        }

        header p {
            margin: 0;
            color: #ECE3CE;
            font-weight: 500;
            font-size: 1rem;
        }

        .dashboard-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
            justify-content: flex-start;
            gap: 3rem;
            padding: 40px 20px;
        }

        .modules {
            display: flex;
            flex-direction: row; /* horizontal layout */
            gap: 2rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .module-card {
            background: rgba(155, 155, 155, 0.1);
            border-radius: 15px;
            backdrop-filter: blur(10px);
            padding: 2rem;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            height: 220px;
            width: 250px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .module-card:hover {
            transform: scale(1.05);
            box-shadow: 0 15px 35px rgba(0,0,0,0.6), 0 0 15px #ECE3CE;
            background: rgba(255, 255, 255, 0.15);
        }

        .module-icon {
            font-size: 3rem;
            margin-bottom: 10px;
            color: #0d9488;
            transition: transform 0.3s, color 0.3s;
        }

        .module-card:hover .module-icon {
            transform: rotate(15deg) scale(1.3);
            color: #ffd700;
        }

        .module-title {
            font-size: 1.3rem;
            font-weight: 500;
            margin-bottom: 5px;
            color: #4F6F52;
        }

        .module-text {
            font-size: 0.95rem;
            margin-bottom: 15px;
            color: #ECE3CE;
        }

        .module-btn {
            border-radius: 25px;
            font-weight: 500;
            padding: 0.5rem 1.2rem;
            border: none;
            cursor: pointer;
            transition: transform 0.3s, opacity 0.3s, box-shadow 0.3s;
        }

        .btn-doctors { background-color: #4F6F52; color: #fff; }
        .btn-patients { background-color: #0d9488; color: #fff; }
        .btn-appointments { background-color: #4F6F52; color: #fff; }

        .module-btn:hover {
            opacity: 0.9;
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(0,0,0,0.4);
        }
    </style>
</head>
<body>

<!-- Sticky Header -->
<header>
    <h1>Medisphere System</h1>
    <p>Welcome! Select a module to manage</p>
</header>

<div class="dashboard-container">
    <!-- Horizontal Modules -->
    <div class="modules">
        <div class="module-card">
            <i class="fa-solid fa-user-doctor module-icon"></i>
            <div class="module-title">Doctors</div>
            <div class="module-text">Manage doctors’ details</div>
            <button onclick="location.href='${pageContext.request.contextPath}/doctors'" class="module-btn btn-doctors">Go to Doctors</button>
        </div>

        <div class="module-card">
            <i class="fa-solid fa-user-injured module-icon"></i>
            <div class="module-title">Patients</div>
            <div class="module-text">Manage patients’ records</div>
            <button onclick="location.href='${pageContext.request.contextPath}/patients'" class="module-btn btn-patients">Go to Patients</button>
        </div>

        <div class="module-card">
            <i class="fa-solid fa-calendar-check module-icon"></i>
            <div class="module-title">Appointments</div>
            <div class="module-text">Manage appointments</div>
            <button onclick="location.href='${pageContext.request.contextPath}/appointments'" class="module-btn btn-appointments">Go to Appointments</button>
        </div>
    </div>
</div>

</body>
</html>
