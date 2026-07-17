<%@ page import="dao.CityDAO, model.City" %>
<%
    int cityId = Integer.parseInt(request.getParameter("id"));
    CityDAO dao = new CityDAO();
    City city = dao.getCityById(cityId);
%>

<html>
<head>
    <title>Edit City</title>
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
                    <h4 class="m-0">Edit City Details</h4>
                </div>
                <div class="card-body p-4">
                    <form action="EditServlet" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="cityId" value="<%= city.getCityId() %>">

                        <!-- City Name -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">City Name</label>
                            <input type="text" name="name" class="form-control" 
                                   value="<%= city.getName() %>" required>
                        </div>

                        <!-- Description -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Description</label>
                            <textarea name="description" class="form-control" rows="4" required><%= city.getDescription() %></textarea>
                        </div>

                        <!-- Current Image -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Current Image</label><br>
                            <img src="uploads/<%= city.getImage() %>" width="120" height="90" class="rounded border mb-2">
                            <div class="form-text">Leave blank if you don't want to change the image.</div>
                            <input type="file" name="image" class="form-control" accept="image/*">
                        </div>

                        <!-- Map Link -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Map Link (Google Maps URL)</label>
                            <input type="url" name="map" class="form-control" 
                                   value="<%= city.getMap() %>" required>
                        </div>

                        <!-- Submit -->
                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary btn-lg">Update City</button>
                        </div>
                    </form>
                </div>
            </div>
            <div class="text-center mt-3">
                <a href="ViewCitiesServlet" class="btn btn-outline-secondary">? Back to Cities</a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

