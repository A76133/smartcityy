<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Dashboard - Smart City Management</title>
    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">Smart City Admin</a>
        <div class="d-flex">
            <a href="addcity.jsp" class="btn btn-warning me-2 fw-semibold">+ Add City</a>
            <a href="LogoutServlet" class="btn btn-danger fw-semibold">Logout</a>
        </div>
    </div>
</nav>

<div class="container my-4">
    <h2 class="text-center text-primary mb-4">Admin Dashboard</h2>

    <!-- REGISTER TABLE -->
    <div class="card mb-4 shadow-sm">
        <div class="card-header bg-secondary text-white">Registered Users</div>
        <div class="card-body table-responsive">
            <table class="table table-striped table-bordered align-middle">
                <thead class="table-primary text-center">
                    <tr>
                        <th>User ID</th><th>Name</th><th>Email</th><th>Password</th><th>Phone</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/smartcity", "root", "yourpassword");
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("SELECT * FROM register");
                        while(rs.next()){
                %>
                    <tr>
                        <td><%= rs.getInt("userId") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("password") %></td>
                        <td><%= rs.getString("phone") %></td>
                        <td class="text-center">
                            <button class="btn btn-info btn-sm">View</button>
                            <button class="btn btn-success btn-sm">Edit</button>
                            <button class="btn btn-danger btn-sm">Delete</button>
                        </td>
                    </tr>
                <%
                        }
                        con.close();
                    } catch(Exception e){ out.println(e); }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- FEEDBACK TABLE -->
    <div class="card mb-4 shadow-sm">
        <div class="card-header bg-secondary text-white">Feedbacks</div>
        <div class="card-body table-responsive">
            <table class="table table-striped table-bordered align-middle">
                <thead class="table-primary text-center">
                    <tr>
                        <th>Feedback ID</th><th>User ID</th><th>City ID</th><th>Rating</th><th>Message</th><th>Date</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/smartcity", "root", "yourpassword");
                        Statement st2 = con2.createStatement();
                        ResultSet rs2 = st2.executeQuery("SELECT * FROM feedback");
                        while(rs2.next()){
                %>
                    <tr>
                        <td><%= rs2.getInt("feedbackId") %></td>
                        <td><%= rs2.getInt("userId") %></td>
                        <td><%= rs2.getInt("cityId") %></td>
                        <td><%= rs2.getInt("rating") %></td>
                        <td><%= rs2.getString("message") %></td>
                        <td><%= rs2.getDate("date") %></td>
                        <td class="text-center">
                            <button class="btn btn-info btn-sm">View</button>
                            <button class="btn btn-success btn-sm">Edit</button>
                            <button class="btn btn-danger btn-sm">Delete</button>
                        </td>
                    </tr>
                <%
                        }
                        con2.close();
                    } catch(Exception e){ out.println(e); }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- COMMENTS TABLE -->
    <div class="card mb-4 shadow-sm">
        <div class="card-header bg-secondary text-white">Comments</div>
        <div class="card-body table-responsive">
            <table class="table table-striped table-bordered align-middle">
                <thead class="table-primary text-center">
                    <tr>
                        <th>Comment ID</th><th>User ID</th><th>City ID</th><th>Message</th><th>Timestamp</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/smartcity", "root","");
                        Statement st3 = con3.createStatement();
                        ResultSet rs3 = st3.executeQuery("SELECT * FROM comment");
                        while(rs3.next()){
                %>
                    <tr>
                        <td><%= rs3.getInt("commentsId") %></td>
                        <td><%= rs3.getInt("userId") %></td>
                        <td><%= rs3.getInt("cityId") %></td>
                        <td><%= rs3.getString("message") %></td>
                        <td><%= rs3.getTimestamp("timestamp") %></td>
                        <td class="text-center">
                            <button class="btn btn-info btn-sm">View</button>
                            <button class="btn btn-success btn-sm">Edit</button>
                            <button class="btn btn-danger btn-sm">Delete</button>
                        </td>
                    </tr>
                <%
                        }
                        con3.close();
                    } catch(Exception e){ out.println(e); }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- CITIES TABLE -->
    <div class="card mb-4 shadow-sm">
        <div class="card-header bg-secondary text-white">Cities</div>
        <div class="card-body table-responsive">
            <table class="table table-striped table-bordered align-middle">
                <thead class="table-primary text-center">
                    <tr>
                        <th>City ID</th><th>Name</th><th>Description</th><th>Image</th><th>Map</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con4 = DriverManager.getConnection("jdbc:mysql://localhost:3306/smartcity","root","");
                        Statement st4 = con4.createStatement();
                        ResultSet rs4 = st4.executeQuery("SELECT * FROM cities");
                        while(rs4.next()){
                %>
                    <tr>
                        <td><%= rs4.getInt("cityId") %></td>
                        <td><%= rs4.getString("name") %></td>
                        <td><%= rs4.getString("description") %></td>
                        <td><img src="<%= rs4.getString("image") %>" class="img-thumbnail" width="100"></td>
                        <td><a href="<%= rs4.getString("map") %>" target="_blank">View Map</a></td>
                        <td class="text-center">
                            <button class="btn btn-info btn-sm"><a class="btn btn-info btn-sm" href="ViewServlet?id=<%=rs4.getInt("cityId")%>">View</a></button>
                            <button class="btn btn-success btn-sm"><a class="btn btn-success btn-sm" href="editcity.jsp?id=<%=rs4.getInt("cityId")%>">Edit</a></button>
                            <button class="btn btn-danger btn-sm"><a class="btn btn-danger btn-sm" href="DeleteServlet?id=<%=rs4.getInt("cityId")%>">Delete</a></button>
                        </td>
                    </tr>
                <%
                        }
                        con4.close();
                    } catch(Exception e){ out.println(e); }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

