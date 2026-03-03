<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <!-- Font Awesome for optional icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            position: relative;
            min-height: 100vh;
            color: #fff;
           background: url('https://megacheap3d.co.nz/wp-content/uploads/2022/09/MC22997-OmniPod-scene-2-0630-FI.jpg') repeat;
            background-size: cover;
            overflow-x: hidden;
        }

        /* Moving light overlay */
        body::before {
            content: "";
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.08) 0%, transparent 70%);
            animation: moveLight 20s linear infinite;
            pointer-events: none;
            z-index: 0;
        }

        @keyframes moveLight {
            0% { transform: translate(0, 0) rotate(0deg); }
            50% { transform: translate(50px, 50px) rotate(45deg); }
            100% { transform: translate(0, 0) rotate(0deg); }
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
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
            margin-bottom: 2rem;
        }

        form {
            background: rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 2rem;
            backdrop-filter: blur(15px);
            width: 100%;
            max-width: 400px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            opacity: 0;
            transform: translateY(30px);
            animation: fadeInUp 0.8s forwards 0.3s;
        }

        label {
            font-weight: 500;
        }

        .form-control {
            border-radius: 10px;
            background: rgba(255,255,255,0.2);
            color: #fff;
            border: none;
        }

        .form-control:focus {
            background: rgba(255,255,255,0.3);
            box-shadow: none;
            color: #fff;
        }

        .btn {
            border-radius: 25px;
            font-weight: 600;
            padding: 0.5rem 1.5rem;
        }

        .text-danger {
            font-weight: 500;
        }

        /* Fade-in animation */
        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Login</h2>
    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="mb-3">
            <label>Username:</label>
            <input type="text" name="username" class="form-control" required/>
        </div>
        <div class="mb-3">
            <label>Password:</label>
            <input type="password" name="password" class="form-control" required/>
        </div>
        <div class="mb-3">
            <label>Role:</label>
            <select name="role" class="form-control">
                <option value="doctor">Doctor</option>
                <option value="patient">Patient</option>
                <option value="appointment">Appointment</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary w-100">Login</button>
        <c:if test="${not empty error}">
            <p class="text-danger mt-2">${error}</p>
        </c:if>
    </form>
</div>

</body>
</html>
