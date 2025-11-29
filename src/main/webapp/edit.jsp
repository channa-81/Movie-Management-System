<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie Management</title>
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Poppins", sans-serif; }
    body { background: #0d0d0d; color: #fff; }
    nav {
      background: #111; padding: 15px 30px; display: flex;
      justify-content: space-between; align-items: center;
      box-shadow: 0 0 10px rgba(255, 255, 0, 0.1);
    }
    nav h1 { color: #ffcc00; font-size: 24px; }
    .nav-links a {
      color: #bbb; margin-left: 20px; text-decoration: none; font-weight: 500;
    }
    .nav-links a:hover { color: #ffcc00; }

    .form-container {
      max-width: 500px; background: #1a1a1a;
      margin: 60px auto; padding: 30px;
      border-radius: 12px; box-shadow: 0 0 20px rgba(255, 255, 0, 0.05);
    }
    .form-container h2 {
      text-align: center; color: #ffcc00; margin-bottom: 20px;
    }
    .form-container input {
      width: 100%; padding: 10px; margin: 10px 0;
      background: #111; border: 1px solid #333;
      border-radius: 6px; color: #fff;
    }
    .form-container button {
      width: 100%; padding: 12px; background: #ffcc00; color: #000;
      font-weight: 600; border: none; border-radius: 8px;
      margin-top: 10px; cursor: pointer; transition: background 0.3s;
    }
    .form-container button:hover {
      background: #ffdb4d;
    }
  </style>
</head>
<body>	
	<nav>
    <h1>🎬 MovieManager</h1>
    <div class="nav-links">
      <a href="http://localhost:1234/movieCrud/">Home</a>
      <a href="http://localhost:1234/movieCrud/add">Add Movie</a>
      <a href="http://localhost:1234/movieCrud/manage">Manage</a>
    </div>
  </nav>

  <div class="form-container">
    <h2>Edit Movie</h2>
    <form action="update" method="post">
    	<input type="hidden" name="id" value="${movie.id}">
	    <label for="movieName">Name:</label>
	    <input type="text" id="movieName" placeholder="Movie Name" name="name" value="${movie.name}" required>
	    <label for="movieGenre">Genre:</label>
	    <input type="text" id="movieGenre" placeholder="Genre" name="generic" required value="${movie.generic}">
	    <label for="movieRating">Rating:</label>
	    <input type="number" id="movieRating" placeholder="Rating (1-10)" min="1" max="10" name="rating" required value="${movie.rating}">
	    <label for="movieImage">Image Link:</label>
	    <input type="text" id="movieImage" placeholder="Image URL" name="movieLink" required value="${movie.movieLink}">
	    <button type="submit">Update</button>
    </form>
  </div>
	
	
</body>
</html>