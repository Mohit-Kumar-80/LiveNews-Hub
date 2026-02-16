using System;
using System.Data.SqlClient;

public partial class Login : System.Web.UI.Page
{
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();

        string cs = "Data Source=.\\SQLEXPRESS;Initial Catalog=NewsDB;Integrated Security=True";

        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT Role FROM Users WHERE Email=@Email AND Password=@Password";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Password", password);
            con.Open();
            object roleObj = cmd.ExecuteScalar();

            if (roleObj != null)
            {
                string role = roleObj.ToString();
                Session["Email"] = email;
                Session["Role"] = role;

                // Role-based redirect
                if (role == "Admin")
                    Response.Redirect("~/Admin/AdminDashboard.aspx");
                else if (role == "Reporter")
                    Response.Redirect("~/Reporter/ReporterDashboard.aspx");
                else
                    Response.Redirect("~/User/UserDashboard.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid Email or Password!";
            }
        }
    }
}
