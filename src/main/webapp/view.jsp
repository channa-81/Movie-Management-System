<%@ page isELIgnored="false" %>
<%@page import="java.util.List" %>
<%@page import="movieCrud.entity.Movie" %>
<%@page language="java" contentType="text/html; charset=UTF-8" 
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movies</title>
<style>
	* {
	      margin: 0; padding: 0;
	      box-sizing: border-box;
	      font-family: "Poppins", sans-serif;
	    }
	    body {
	      background: #0d0d0d;
	      color: #fff;
	    }
	    nav {
	      background: #111;
	      padding: 15px 30px;
	      display: flex;
	      justify-content: space-between;
	      align-items: center;
	      box-shadow: 0 0 10px rgba(255, 255, 0, 0.1);
	    }
	    nav h1 {
	      color: #ffcc00;
	      font-size: 24px;
	    }
	    .nav-links a {
	      color: #bbb;
	      margin-left: 20px;
	      text-decoration: none;
	      font-weight: 500;
	      transition: color 0.3s;
	    }
	    .nav-links a:hover {
	      color: #ffcc00;
	    }
	
	    h2 {
	      text-align: center;
	      color: #ffcc00;
	      margin-top: 20px;
	      font-size: 28px;
	      letter-spacing: 1px;
	    }
	
	    .movies {
	      display: grid;
	      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	      gap: 20px;
	      margin: 40px;
	    }
	
	    .movie-card {
	      background: #1a1a1a;
	      border-radius: 10px;
	      overflow: hidden;
	      box-shadow: 0 0 15px rgba(255, 255, 0, 0.05);
	      transition: transform 0.3s, box-shadow 0.3s;
	    }
	    .movie-card:hover {
	      transform: scale(1.03);
	      box-shadow: 0 0 20px rgba(255, 255, 0, 0.1);
	    }
	
	    .movie-card img {
	      width: 100%;
	      height: 300px;
	      object-fit: cover;
	    }
	
	    .movie-info {
	      padding: 15px;
	    }
	
	    .movie-info h3 {
	      color: #ffcc00;
	      margin-bottom: 5px;
	      font-size: 1.2rem;
	    }
	
	    .movie-info p {
	      color: #aaa;
	      font-size: 0.9rem;
	      margin-bottom: 10px;
	    }
	
	    .card-buttons {
	      display: flex;
	      justify-content: space-between;
	      gap: 10px;
	    }
	
	    .card-buttons button {
	      flex: 1;
	      padding: 8px 0;
	      border: none;
	      border-radius: 6px;
	      font-weight: 600;
	      cursor: pointer;
	      transition: all 0.3s;
	    }
	
	    .edit-btn {
	      background: #3498db;
	      color: #fff;
	      width:50px;
	    }
	
	    .delete-btn {
	      background: #e74c3c;
	      color: #fff;
	      width:150px;
	    }
	
	    .edit-btn:hover {
	      background: #5dade2;
	    }
	
	    .delete-btn:hover {
	      background: #ff6b6b;
	    }
  </style>
</head>
<body>
	
  <nav>
    <h1>🎬 Movies</h1>
    <div class="nav-links">
      <a href="http://localhost:1234/movieCrud/">Home</a>
      <a href="http://localhost:1234/movieCrud/add">Add Movie</a>
      <a href="http://localhost:1234/movieCrud/manage">Manage</a>
    </div>
  </nav>

  <h2>Movies</h2>

  <div class="movies">
  <% List<Movie> movies=(List<Movie>) request.getAttribute("movies");
					for(Movie movie:movies){
				%>
    <div class="movie-card">
      <img src=<%= movie.getMovieLink() %> alt="Inception">
      <div class="movie-info">
        <h3><%= movie.getName() %></h3>
        <p><%= movie.getGeneric() %></p>
        <p><%= movie.getRating() %></p>
        <div class="card-buttons">
          <a href="edit?id=<%= movie.getId()%>"> <button class="edit-btn">Edit</button></a> 
			<a href="delete?id=<%= movie.getId()%>"> <button class="delete-btn">Delete</button></a> 
        </div>
      </div>
    </div>

   <%} %>
  </div>
<% if(request.getAttribute("msg1") != null){ %>
	<script>alert("${msg1}")</script>
	<% } %>
</body>
</html>