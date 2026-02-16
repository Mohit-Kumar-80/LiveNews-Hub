using System;

public partial class ReporterDashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Email"] == null || Session["Role"].ToString() != "Reporter")
        {
            Response.Redirect("Registration/Login.aspx");
        }
    }
}
