<%@ page import="java.util.List" %>
<%@ page import="college.Student" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Student Directory</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { min-height: 100vh; background-color: #f4f7f6; }
        .sidebar { min-height: 100vh; background-color: #2c3e50; color: white; width: 280px; position: fixed;}
        .sidebar a { color: #adb5bd; text-decoration: none; padding: 12px 20px; display: block; border-radius: 5px; margin-bottom: 5px; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background-color: #34495e; color: #fff; }
        .content-area { padding: 30px; margin-left: 280px; width: calc(100% - 280px); }
    </style>
</head>
<body class="d-flex">

<div class="sidebar p-3">
    <h4 class="text-center text-white fw-bold mb-4 mt-2">Campus Portal</h4>
    <hr class="border-secondary">
    <nav class="nav flex-column">
        <a href="dashboard.jsp"><i class="bi bi-grid-1x2-fill me-2"></i> Dashboard</a>
        <a href="students" class="active"><i class="bi bi-people-fill me-2"></i> Student Directory</a>
        <a href="fees"><i class="bi bi-wallet2 me-2"></i> Fee Department</a>
        <a href="library-section.jsp"><i class="bi bi-book-half me-2"></i> Library Management</a>
        <a href="transport-section.jsp"><i class="bi bi-bus-front-fill me-2"></i> Bus / Transport</a>
    </nav>
</div>

<div class="content-area">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark">Student Directory</h2>
    </div>

    <div class="card shadow-sm border-0 rounded-3 overflow-hidden">
        <div class="card-body p-0 overflow-auto">
            <table class="table table-hover table-striped mb-0 text-nowrap">
                <thead class="table-dark">
                <tr>
                    <th class="ps-4">ID</th>
                    <th>Full Name</th>
                    <th>Age</th>
                    <th>Email Address</th>
                    <th>College</th>
                    <th>Department</th>
                    <th>Semester</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Student> students = (List<Student>) request.getAttribute("listStudent");
                    if (students != null && !students.isEmpty()) {
                        // Automatically sorts the list alphabetically by Name
                        students.sort((s1, s2) -> s1.getName().compareToIgnoreCase(s2.getName()));

                        for (Student s : students) {
                %>
                <tr>
                    <td class="ps-4 fw-bold text-muted"><%= s.getId() %></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getAge() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getCollegeName() != null ? s.getCollegeName() : "-" %></td>
                    <td><%= s.getDepartment() != null ? s.getDepartment() : "-" %></td>
                    <td><%= s.getSemester() != null ? s.getSemester() : "-" %></td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="7" class="text-center text-muted py-5">
                        <h5 class="fw-normal">No students found in the database.</h5>
                    </td>
                </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>