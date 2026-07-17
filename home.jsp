<%@page import="java.util.*,dao.CityDAO,model.City" %>
<%
    CityDAO dao = new CityDAO();
    List<City> cities = dao.searchCitybyname("name");
%>
<!DOCTYPE html>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Smart City - Madhya Pradesh</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(to right, #007bff, #00c6ff);
                color: white;
            }
            header {
                background: rgba(0,0,0,0.5);
                padding: 1rem 2rem;
                backdrop-filter: blur(10px);
            }
            .hero {
                text-align: center;
                padding: 80px 20px;
            }
            .hero h1 {
                font-weight: 700;
                font-size: 3rem;
            }
            .hero p {
                font-size: 1.2rem;
            }
            .search-bar {
                max-width: 600px;
                margin: 30px auto;
            }
            footer {
                background: rgba(0,0,0,0.4);
                text-align: center;
                padding: 10px;
                position: relative;
                bottom: 0;
                width: 100%;
            }
            .btn-outline-light:hover {
                background-color: white;
                color: #007bff;
            }
        </style>
    </head>
    <body>

        <header class="d-flex justify-content-between align-items-center">

            <h3 class="m-0"> Smart City MP</h3>
            <div>
                <a href="login.jsp" class="btn btn-outline-light me-2">Login</a>
                <a href="" class="btn btn-light text-primary">Logout</a>
                <a href="admin.jsp" class="btn btn-light text-primary">Admin</a>
            </div>
        </header>

        <section class="hero">
            <h1>Welcome to Smart City Portal</h1>
            <p>Discover and explore cities of Madhya Pradesh with ease. Find information about universities, hospitals, transport, and more.</p>

            <form action="CityServlet" method="get" class="search-bar d-flex">
                <input type="text" name="search" class="form-control me-2" placeholder="Search City (e.g., Bhopal, Indore)" required list="cityList" class="form-control w-50 d-inline">
                <datalist id="cityList">
                    <% for (City c : cities) {%>
                    <option value="<%=c.getName()%>"></option>
                    <% }%>
                </datalist>

                <button type="submit" class="btn btn-light text-primary fw-bold">Search</button>
            </form>
        </section>

        <section class="container text-dark mt-5 bg-white rounded shadow p-4">
            <h2 class="text-center text-primary mb-3">About Madhya Pradesh</h2>
            <p class="text-center">
                Madhya Pradesh, known as the "Heart of India", is rich in culture, heritage, and modern development. 
                From the bustling streets of Indore to the historical charm of Khajuraho, each city represents 
                the perfect blend of tradition and technology.
            </p>

            <div class="text-center mt-4">
                <img src="images/mp.jpg" alt="Madhya Pradesh" class="img-fluid rounded shadow" style="max-height: 350px;">
            </div>
        </section>

        <footer class="mt-5">
            <p>© 2025 Smart City | contact: @gmail.com </p>
        </footer>

    </body>
</html>














