
<%@page import="java.util.*,dao.CityDAO,model.City" %>
<%
   
    CityDAO dao = new CityDAO();
    List<City> cities = dao.getAllCities();
    
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Smart City</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-info-subtle">

<header class="bg-primary text-white p-3 d-flex justify-content-between align-items-center">
    <h3 class="m-0">Smart City - Madhya Pradesh</h3>
    <div>
        <a href="home.jsp" class="btn btn-outline-light">Home</a>
        <a href="LogoutServlet" class="btn btn-outline-light">Logout</a>
    </div>
</header>
    

<div class="container mt-4">
    <div class="text-center mb-4"> <%for(City c : cities){ %>
        <h2 ><%=c.getName() %></h2>
        <img src="images/<%=c.getImage()%>" class="img-fluid rounded shadow w-75 mb-3">
   
    </div>

    <div class="row">
        <div class="container mt-4 mx-0">
            <h4>About <%= c.getName() %></h4>
            <p><%= c.getDescription() %></p>
            
            
        <div class="mt-4 mx-0">
            <h5 >Quick Links</h5>
            <ul class="list-group">
                <li class="list-group-item"><a href="#">Education</a></li>
                <li class="list-group-item"><a href="#">Hospitals</a></li>
                <li class="list-group-item"><a href="#">Transport</a></li>
                <li class="list-group-item"><a href="#">Temples</a></li>
                <li class="list-group-item"><a href="#">Markets</a></li>
                <li class="list-group-item"><a href="#">Hotels</a></li>
            </ul>
        </div>

            <h5 class="mt-4">Map</h5>
            <iframe src="<%=c.getMap()%>" width="100%" height="300" style="border:0;" allowfullscreen=""></iframe>

            <h5 class="mt-4 mx-0">Feedback</h5>
            <form id="feedbackForm" action="FeedbackServlet" method="post" class="border p-3 rounded bg-white shadow-sm">
                <input type="hidden" name="cityId" value="<%=c.getCityId()%>">
                <label class="form-label">Rate (1 to 5 Stars):</label>
                <input type="number" name="rating" min="1" max="5" class="form-control w-25 mb-2" required>
                <textarea name="message" placeholder="Your feedback..." class="form-control mb-2" required></textarea>
                <button class="btn btn-primary">Submit Feedback</button>
            </form>

            <h5 class="mt-4 mx-0">Comments</h5>
            <form id="commentForm" action="CommentServlet" method="post" class="border p-3 rounded bg-white shadow-sm">
                <input type="hidden" name="cityId" value="<%=c.getCityId()%>">
                <textarea name="message" placeholder="Write your comment..." class="form-control mb-2" required></textarea>
                <button class="btn btn-success">Post Comment</button>
            </form>

            <div id="commentList" class="mt-3">
                <jsp:include page="loadComments.jsp">
                    <jsp:param name="cityId" value="<%=c.getCityId()%>" />
                </jsp:include>
            </div>
                
                
           
        </div>
                
                <%}%>

    </div>
</div>

<footer class="bg-dark text-white text-center p-2 mt-4">
    © 2025 Smart City | @gmail.com
</footer>

<script>
// ----------- AJAX: Post Comment ----------
document.querySelector("#commentForm").addEventListener("submit", function(e) {
    e.preventDefault();
    const formData = new FormData(this);

    fetch("CommentServlet", {
        method: "POST",
        body: formData
    })
    .then(res => res.text())
    .then(html => {
        document.querySelector("#commentList").innerHTML = html;
        this.reset();
    });
});

// ----------- AJAX: Feedback -----------
document.querySelector("#feedbackForm").addEventListener("submit", function(e) {
    e.preventDefault();
    const formData = new FormData(this);

    fetch("FeedbackServlet", {
        method: "POST",
        body: formData
    })
    .then(() => {
        alert("Thank you for your feedback!");
        this.reset();
    });
});
</script>
</body>
</html>

