<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>College ERP Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { min-height: 100vh; background-color: #f4f7f6; }
        .sidebar { min-height: 100vh; background-color: #2c3e50; color: white; }
        .sidebar a { color: #adb5bd; text-decoration: none; padding: 12px 20px; display: block; border-radius: 5px; margin-bottom: 5px; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background-color: #34495e; color: #fff; }
        .content-area { padding: 30px; width: 100%; }
    </style>
</head>
<body class="d-flex">

<div class="sidebar p-3" style="width: 280px;">
    <h4 class="text-center text-white fw-bold mb-4 mt-2">Campus Portal</h4>
    <hr class="border-secondary">
    <nav class="nav flex-column">
        <a href="dashboard.jsp" class="active"><i class="bi bi-grid-1x2-fill me-2"></i> Dashboard</a>
        <a href="students"><i class="bi bi-people-fill me-2"></i> Student Directory</a>
        <a href="fees-section.jsp"><i class="bi bi-wallet2 me-2"></i> Fee Department</a>
        <a href="library-section.jsp"><i class="bi bi-book-half me-2"></i> Library Management</a>
        <a href="transport-section.jsp"><i class="bi bi-bus-front-fill me-2"></i> Bus / Transport</a>
        <a href="labs-section.jsp"><i class="bi bi-pc-display me-2"></i> Lab Allocation</a>
    </nav>
</div>

<div class="content-area">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark">Quick Registration</h2>
        <div class="text-muted">Logged in as Admin</div>
    </div>

    <div class="card shadow-sm border-0 rounded-3">
        <div class="card-body p-4">
            <form action="students" method="POST" class="row g-3">

                <div class="col-md-12 mb-2">
                    <h5 class="text-primary border-bottom pb-2">Personal Details</h5>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-bold">Full Name</label>
                    <input type="text" class="form-control" name="name" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-bold">Age</label>
                    <input type="number" class="form-control" name="age" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-bold">Email</label>
                    <input type="email" class="form-control" name="email" required>
                </div>

                <div class="col-md-12 mt-4 mb-2">
                    <h5 class="text-primary border-bottom pb-2">Academic Details</h5>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-bold">College / Institute Name</label>
                    <input type="text" class="form-control" name="college_name" value="Bansal Institute of Science and Technology" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-bold">Department</label>
                    <select class="form-select" name="department">
                        <option value="Computer Science">Computer Science</option>
                        <option value="Information Technology">Information Technology</option>
                        <option value="Mechanical">Mechanical</option>
                        <option value="Civil">Civil</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-bold">Semester</label>
                    <select class="form-select" name="semester">
                        <option value="Semester VI">Semester VI</option>
                        <option value="Semester VII">Semester VII</option>
                        <option value="Semester VIII">Semester VIII</option>
                    </select>
                </div>

                <div class="col-12 mt-4 text-end">
                    <button type="submit" class="btn btn-primary px-5 py-2 fw-bold">Register Student</button>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>