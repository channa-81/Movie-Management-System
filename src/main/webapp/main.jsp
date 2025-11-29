<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
  <title>Movie Manager | Home</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Poppins", sans-serif; }
    body { background: #0d0d0d; color: #fff; }
    nav {
      background: #111; padding: 15px 30px; display: flex;
      justify-content: space-between; align-items: center; box-shadow: 0 0 10px rgba(255, 255, 0, 0.1);
    }
    nav h1 { color: #ffcc00; font-size: 24px; }
    .nav-links a {
      color: #bbb; margin-left: 20px; text-decoration: none; font-weight: 500;
    }
    .nav-links a:hover { color: #ffcc00; }

    .home {
      text-align: center; min-height: 80vh; display: flex;
      flex-direction: column; justify-content: center;
      background: radial-gradient(circle at center, #1a1a1a, #000);
    }
    .home h1 { font-size: 3rem; color: #ffcc00; animation: pulse 3s infinite; }
    @keyframes pulse {
      0%, 100% { transform: scale(1); } 50% { transform: scale(1.05); }
    }
    .home p { color: #bbb; margin: 15px 0 30px; font-size: 1.1rem; }
    .home-buttons button {
      background: #ffcc00; border: none; color: #000; padding: 12px 30px;
      border-radius: 8px; margin: 10px; font-size: 1rem; cursor: pointer;
      transition: all 0.3s;
    }
    .home-buttons button:hover {
      background: #ffdb4d; transform: scale(1.05);
    }
    @media (max-width: 600px) {
      .home h1 { font-size: 2.2rem; }
    }
  </style>
</head>
<body>
	
	<nav>
    <h1>MovieManager</h1>
    <div class="nav-links">
      <a href="http://localhost:1234/movieCrud/">Home</a>
      <a href="http://localhost:1234/movieCrud/add">Add Movie</a>
      <a href="http://localhost:1234/movieCrud/manage">Manage</a>
    </div>
  </nav>

  <div class="home">
    <h1>Welcome to Movie Manager</h1>
    <p>Manage your favorite movies Add, Edit, and Organize them easily!</p>
    <div class="home-buttons">
      <a href="add"> <button>Add Movies</button> </a>
	<a href="manage"> <button>Manage Movies</button> </a>
    </div>
  </div>
	
	<% if(request.getAttribute("msg") != null){ %>
	<script>alert("${msg}")</script>
	<% } %>
</body>
</html>