<%@ page import="java.util.List" %>
<%@ page import="college.Transport" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Bus & Transport</title>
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
        <a href="students"><i class="bi bi-people-fill me-2"></i> Student Directory</a>
        <a href="fees"><i class="bi bi-wallet2 me-2"></i> Fee Department</a>
        <a href="library"><i class="bi bi-book-half me-2"></i> Library Management</a>
        <a href="transport" class="active"><i class="bi bi-bus-front-fill me-2"></i> Bus / Transport</a>
    </nav>
</div>

<div class="content-area">
    <h2 class="fw-bold text-dark mb-4">Transport Allocation</h2>

    <div class="card shadow-sm border-0 rounded-3 mb-4">
        <div class="card-header bg-info text-dark fw-bold">Allocate Student to Route</div>
        <div class="card-body">
            <form action="transport" method="POST" class="row g-3">
                <div class="col-md-2">
                    <label class="form-label">Student ID</label>
                    <input type="number" class="form-control" name="student_id" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Route Name</label>
                    <input type="text" class="form-control" name="route_name" placeholder="e.g. City Center Route" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Pickup Point</label>
                    <input type="text" class="form-control" name="pickup_point" required>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Bus No.</label>
                    <input type="text" class="form-control" name="bus_number" required>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <button type="submit" class="btn btn-info w-100 fw-bold">Allocate</button>
                </div>
            </form>
        </div>
    </div>

    <div class="card shadow-sm border-0 rounded-3">
        <div class="card-body p-0">
            <table class="table table-hover table-striped mb-0">
                <thead class="table-dark">
                <tr>
                    <th class="ps-4">Allocation ID</th>
                    <th>Student Name</th>
                    <th>Route Name</th>
                    <th>Pickup Point</th>
                    <th>Bus Number</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Transport> routes = (List<Transport>) request.getAttribute("listRoutes");
                    if (routes != null && !routes.isEmpty()) {
                        for (Transport t : routes) {
                %>
                <tr>
                    <td class="ps-4 fw-bold"><%= t.getId() %></td>
                    <td><%= t.getStudentName() %></td>
                    <td><%= t.getRouteName() %></td>
                    <td><%= t.getPickupPoint() %></td>
                    <td><span class="badge bg-secondary"><%= t.getBusNumber() %></span></td>
                </tr>
                <% } } else { %>
                <tr><td colspan="5" class="text-center py-4">No transport allocations found.</td></tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>