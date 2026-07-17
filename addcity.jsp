<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add City - Smart City Management</title>
    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="adminDashboard.jsp">Smart City Admin</a>
        <div class="d-flex">
            <a href="adminDashboard.jsp" class="btn btn-light fw-semibold me-2">Dashboard</a>
            <a href="logout.jsp" class="btn btn-danger fw-semibold">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card shadow-lg">
                <div class="card-header bg-secondary text-white text-center">
                    <h4 class="m-0">Add New City</h4>
                </div>
                <div class="card-body p-4">
                    <form action="AddCityServlet" method="post" enctype="multipart/form-data">

                        <!-- City Name -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">City Name</label>
                            <input type="text" name="name" class="form-control" placeholder="Enter city name" required>
                        </div>

                        <!-- Description -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Description</label>
                            <textarea name="description" class="form-control" rows="4" placeholder="Enter city description" required></textarea>
                        </div>

                        <!-- Image Upload -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">City Image</label>
                            <input type="file" name="image" class="form-control" accept="image/*" required>
                            <div class="form-text">Upload an image of the city (JPEG, PNG, etc.)</div>
                        </div>

                        <!-- Map Link -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Map Link (Google Maps URL)</label>
                            <input type="url" name="map" class="form-control" placeholder="https://maps.google.com/..." required>
                        </div>

                        <!-- Submit Button -->
                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary btn-lg">Add City</button>
                        </div>

                    </form>
                </div>
            </div>
            <div class="text-center mt-3">
                <a href="adminDashboard.jsp" class="btn btn-outline-secondary">← Back to Dashboard</a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

