<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f7f6;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .hero-card {
            padding: 50px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            background: white;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="hero-card">
    <h1 class="text-primary fw-bold mb-3">Student Management System</h1>
    <p class="text-muted mb-4 fs-5">Securely manage and view your student directory.</p>
    <div class="d-grid gap-3 d-sm-flex justify-content-sm-center">
        <a href="students" class="btn btn-primary btn-lg px-4 shadow-sm">View Directory</a>
        <a href="student-form.jsp" class="btn btn-outline-secondary btn-lg px-4 shadow-sm">Add New Student</a>
    </div>
</div>
</body>
</html>