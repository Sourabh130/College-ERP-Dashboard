<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Add New Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card shadow border-0 rounded-3">
                <div class="card-header bg-primary text-white text-center py-3">
                    <h4 class="mb-0">Add a New Student</h4>
                </div>
                <div class="card-body p-4">
                    <form id="studentForm" action="students" method="POST">
                        <div class="mb-3">
                            <label for="name" class="form-label fw-bold">Full Name</label>
                            <input type="text" class="form-control form-control-lg" name="name" id="name" placeholder="e.g. John Doe" required>
                        </div>
                        <div class="mb-3">
                            <label for="age" class="form-label fw-bold">Age</label>
                            <input type="number" class="form-control form-control-lg" name="age" id="age" placeholder="e.g. 21" required>
                        </div>
                        <div class="mb-4">
                            <label for="emailField" class="form-label fw-bold">Email Address</label>
                            <input type="text" class="form-control form-control-lg" name="email" id="emailField" placeholder="student@example.com" required>
                            <div class="invalid-feedback">Please enter a valid email address format.</div>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-success btn-lg">Save Student</button>
                        </div>
                    </form>
                </div>
                <div class="card-footer text-center bg-white py-3">
                    <a href="index.jsp" class="text-decoration-none text-secondary">← Back to Home Dashboard</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.getElementById("studentForm").addEventListener("submit", function(event) {
        const emailField = document.getElementById("emailField");
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!emailRegex.test(emailField.value)) {
            emailField.classList.add("is-invalid"); // Triggers Bootstrap's red styling
            event.preventDefault(); // Halts the HTTP POST request
        } else {
            emailField.classList.remove("is-invalid");
        }
    });
</script>
</body>
</html>