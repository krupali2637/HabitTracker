using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class Login : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HabitTrackerDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["logout"] == "1")
                {
                    Session.Clear();
                    Session.Abandon();
                }

                if (Request.QueryString["registered"] == "1")
                {
                    lblSuccess.Visible = true;
                    lblSuccess.Text = "Account created successfully! Please sign in.";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT Id, Fullname, [ Username], Emailaddress, [ Status] FROM [User] WHERE ([ Username] = @Username OR Emailaddress = @Username) AND Password = @Password";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        string status = dr[" Status"].ToString().Trim();
                        if (status.Equals("Inactive", StringComparison.OrdinalIgnoreCase))
                        {
                            lblError.Visible = true;
                            lblError.Text = "Your account is inactive. Please contact administrator.";
                            return;
                        }

                        Session["UserId"] = dr["Id"].ToString();
                        Session["Fullname"] = dr["Fullname"].ToString();
                        Session["Username"] = dr[" Username"].ToString();
                        Session["Email"] = dr["Emailaddress"].ToString();

                        Response.Redirect("Dashboard.aspx");
                    }
                    else
                    {
                        lblError.Visible = true;
                        lblError.Text = "Invalid username or password. Please register first if you are a new user.";
                    }
                }
            }
        }
    }
}
