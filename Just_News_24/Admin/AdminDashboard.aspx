<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="AdminDashboard" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f5f6fa;
        }
        .header {
            background-color: #34495e;
            color: white;
            padding: 15px;
            text-align: center;
        }
        .sidebar {
            width: 200px;
            background-color: #2c3e50;
            position: fixed;
            top: 0;
            bottom: 0;
            padding-top: 60px;
        }
        .sidebar a {
            display: block;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
        }
        .sidebar a:hover {
            background-color: #1abc9c;
        }
        .content {
            margin-left: 200px;
            padding: 20px;
        }
        .card {
            background: white;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 5px;
            box-shadow: 0 0 5px rgba(0,0,0,0.2);
        }
        .logout-btn {
            display: inline-block;
            padding: 8px 12px;
            background-color: #e74c3c;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        .logout-btn:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>
    <div class="header">
        <h2>Welcome to Dashboard</h2>
        <p>Email: <%= Session["Email"] %> | Role: <%= Session["Role"] %></p>
        <a href="../Registration/Logout.aspx" class="logout-btn">Logout</a>
    </div>

    <div class="sidebar">
        <a href="../Home.aspx">🏠 Home</a>
        <a href="#">📰 News Manage</a>
        <a href="#">👥 Users</a>
        <a href="#">📊 Reports</a>
        <a href="#">⚙️ Settings</a>
    </div>

    <div class="content">
        <div class="card">
            <h3>Overview</h3>
            <p>This is your simple dashboard area.</p>
        </div>

        <div class="card">
            <h3>Recent Activity</h3>
            <p>Display recent user or system activity here.</p>
        </div>

        <div class="card">
            <h3>Statistics</h3>
            <p>Basic dashboard content — add charts, data, etc. later.</p>
        </div>
    </div>
</body>
</html>
