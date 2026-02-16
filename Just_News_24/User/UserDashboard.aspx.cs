using System;

public partial class UserDashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Email"] == null || Session["Role"].ToString() != "User")
        {
            Response.Redirect("Login.aspx");
        }
    }
}
