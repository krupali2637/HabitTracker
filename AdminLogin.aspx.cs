using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class AdminLogin : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HabitTrackerDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Request.QueryString["logout"] == "1")
            {
                Session.Remove("AdminId");
                Session.Remove("AdminUser");
            }
        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT Id, AdminUser FROM [Admins] WHERE AdminUser = @AdminUser AND Password = @Password";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@AdminUser", txtAdminUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtAdminPassword.Text.Trim());

                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        Session["AdminId"] = dr["Id"].ToString();
                        Session["AdminUser"] = dr["AdminUser"].ToString();
                        Response.Redirect("AdminDashboard.aspx");
                    }
                    else
                    {
                        lblError.Visible = true;
                        lblError.Text = "Invalid admin username or password.";
                    }
                }
            }
        }
    }
}
