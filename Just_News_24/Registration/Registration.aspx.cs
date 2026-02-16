using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnRegister_Click(object sender, EventArgs e)
    {
  
        string name = txtName.Text;
        string email = txtEmail.Text;
        string password = txtPassword.Text;
        string roleValue = ddlRole.SelectedValue;

        string roleText = ddlRole.SelectedItem != null ? ddlRole.SelectedItem.Text : "";

        if (string.IsNullOrEmpty(roleValue))
        {
            lblMessage.Text = "Please select a role.";
            return;
        }


        string connectionString = "Data Source=.\\sqlexpress;Initial Catalog=NewsDB;Integrated Security=True";
        SqlConnection con = new SqlConnection(connectionString);

        try
        {
            con.Open();
            string query = "INSERT INTO Users (FullName, Email, Password, Role) VALUES (@FullName, @Email, @Password, @Role)";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@FullName", name);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Password", password);
            cmd.Parameters.AddWithValue("@Role", roleValue);

            int rows = cmd.ExecuteNonQuery();

            if (rows > 0)
            {
                lblMessage.Text = "User Registered Successfully!";
            }
            else
            {
                lblMessage.Text = "Registration Failed!";
            }
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
        }
        finally
        {
            con.Close();
        }
    }
}

    
