<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CommonDashboard.aspx.cs" Inherits="CommonDashboard" %>
<!DOCTYPE html>
<html>
<head><title>Common Dashboard</title></head>
<body>
    <h2>Welcome to Common Dashboard</h2>
    <p>Email: <%= Session["Email"] %></p>
    <p>Role: <%= Session["Role"] %></p>
    <p>This page can be seen by all logged-in users.</p>
    <a href="./Registration/Logout.aspx">Logout</a>
</body>
</html>
