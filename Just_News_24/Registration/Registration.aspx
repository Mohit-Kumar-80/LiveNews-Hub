<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Registration.css" rel="stylesheet" type="text/css" />
</head>
<body>
  <div class="Header">
      <asp:Image ID="Image1" runat="server" />
  </div>
      <form id="form1" runat="server">
        <h2>User Registration</h2>

        <asp:Label ID="Label1" runat="server" Text="Name: "></asp:Label>
        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
            ControlToValidate="txtName" ErrorMessage="Name is Required" ForeColor="#FF3300"></asp:RequiredFieldValidator>
        <br /><br />

        <asp:Label ID="Label2" runat="server" Text="Email: "></asp:Label>
        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
            ControlToValidate="txtEmail" ErrorMessage="Email is Required" ForeColor="Red"></asp:RequiredFieldValidator>
        <br /><br />

        <asp:Label ID="Label3" runat="server" Text="Password: "></asp:Label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
            ControlToValidate="txtPassword" ErrorMessage="Password is required" 
            ForeColor="Red"></asp:RequiredFieldValidator>
        <br /><br />

        <asp:Label ID="Label4" runat="server" Text="Role: "></asp:Label>
        <asp:DropDownList ID="ddlRole" runat="server">
    <asp:ListItem Text="--Select Role--" Value=""></asp:ListItem>
    <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
    <asp:ListItem Text="Reporter" Value="Reporter"></asp:ListItem>
    <asp:ListItem Text="User" Value="User"></asp:ListItem>
</asp:DropDownList>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
            ControlToValidate="ddlRole" ErrorMessage="Select one Role" 
            ForeColor="Red"></asp:RequiredFieldValidator>
        <br /><br />

        <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click"/>
        <br /><br />

        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
    </form>
</body>
</html>
