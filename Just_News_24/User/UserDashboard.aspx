<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserDashboard.aspx.cs" Inherits="UserDashboard" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; background-color: #f0f3f4; }
        .header { background: #16a085; color: white; padding: 15px; text-align: center; }
        .sidebar { width: 200px; background: #1abc9c; position: fixed; top: 0; bottom: 0; padding-top: 60px; }
        .sidebar a { color: white; display: block; padding: 12px 20px; text-decoration: none; }
        .sidebar a:hover { background: #27ae60; }
        .content { margin-left: 200px; padding: 20px; }
        .card { background: white; padding: 15px; margin-bottom: 15px; border-radius: 5px; box-shadow: 0 0 5px rgba(0,0,0,0.2); }
        .logout-btn { background: #e74c3c; color: white; padding: 8px 12px; border-radius: 4px; text-decoration: none; }
        .logout-btn:hover { background: #c0392b; }
    </style>
</head>
<body>
    <div class="header">
        <h2>User Dashboard</h2>
        <p>Welcome, <%= Session["Email"] %></p>
        <a href="~/Registration/Logout.aspx" class="logout-btn">Logout</a>
    </div>

    <div class="sidebar">
        <a href="UserDashboard.aspx">🏠 Home</a>
        <a href="#">📰 View News</a>
        <a href="#">⭐ Saved Articles</a>
        <a href="#">⚙️ Profile</a>
    </div>

    <div class="content">
        <div class="card">
            <h3>Welcome to News Portal</h3>
            <p>Here you can explore and read the latest news articles.</p>
        </div>
    </div>
</body>
</html>
