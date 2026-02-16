<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReporterDashboard.aspx.cs" Inherits="ReporterDashboard" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reporter Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; background-color: #f9f9f9; }
        .header { background: #2980b9; color: white; padding: 15px; text-align: center; }
        .sidebar { width: 200px; background: #3498db; position: fixed; top: 0; bottom: 0; padding-top: 60px; }
        .sidebar a { color: white; display: block; padding: 12px 20px; text-decoration: none; }
        .sidebar a:hover { background: #1abc9c; }
        .content { margin-left: 200px; padding: 20px; }
        .card { background: white; padding: 15px; margin-bottom: 15px; border-radius: 5px; box-shadow: 0 0 5px rgba(0,0,0,0.2); }
        .logout-btn { background: #e74c3c; color: white; padding: 8px 12px; border-radius: 4px; text-decoration: none; }
        .logout-btn:hover { background: #c0392b; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Reporter Dashboard</h2>
        <p>Welcome, <%= Session["Email"] %></p>
        <a href="~/Registration/Logout.aspx" class="logout-btn">Logout</a>
    </div>

    <div class="sidebar">
        <a href="ReporterDashboard.aspx">🏠 Home</a>
        <a href="#">✍️ Add News</a>
        <a href="#">📰 My Articles</a>
        <a href="#">📅 Schedule</a>
    </div>

    <div class="content">
        <div class="card">
            <h3>Your Work Area</h3>
            <p>Here you can create and manage your news articles.</p>
        </div>
    </div>
</body>
</html>
