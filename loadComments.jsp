<%@ page import="java.util.*, dao.CommentDAO, model.Comment" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add City - Smart City Management</title>
    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<% 
    
     int cityId = Integer.parseInt(request.getParameter("cityId"));
      CommentDAO dao = new CommentDAO();
    List<Comment> c = dao.getCommentsByCity(cityId);
     
%>
<div class="mt-3">
<% if(c != null && c.isEmpty()) { 
     for(Comment c1: c){%>
     
     <div class="comment-box">
         <p>
             <b><%=c1.getCityId()%></b>
             <b><%=c1.getMessage() %></b>
             
             
         </p>
         
         
     </div>
   <%
             }}
else{ %> 
             <p>no comment found .</p>
  <%}%>


</div>
  </body>
</html>

