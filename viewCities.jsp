
<%@page import="dao.CityDAO"%>
<%@ page import="java.util.*,model.City" %>


<html>
<head>
    <title>All Cities</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h3 class="mb-4 text-center">Cities List</h3>
    <table class="table table-bordered table-striped">
        <thead class="table-primary text-center">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Description</th>
                <th>Image</th>
                <th>Map</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <% City c=(City)request.getAttribute("city"); %>
                <td><%= c.getCityId() %></td>
                <td><%= c.getName() %></td>
                <td><%= c.getDescription() %></td>
                <td><img src="uploads/<%= c.getImage() %>" width="100" height="70"></td>
                <td><a href="<%= c.getMap() %>" target="_blank">View Map</a></td>
                <td class="text-center">
                    <a href="editCityForm.jsp?cityId=<%= c.getCityId() %>" class="btn btn-sm btn-warning">Edit</a>
                    <a href="DeleteCityServlet?cityId=<%= c.getCityId() %>" class="btn btn-sm btn-danger">Delete</a>
                </td>
            </tr>
       
        </tbody>
    </table>
</div>

</body>
</html>
