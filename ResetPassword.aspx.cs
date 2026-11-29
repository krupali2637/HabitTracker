using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class ResetPassword : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HabitTrackerDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendReset_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    SqlCommand cmdCheckSetting = new SqlCommand("SELECT TOP 1 Allowpasswordreset FROM SystemSettings", con);
                    object allowReset = cmdCheckSetting.ExecuteScalar();
                    if (allowReset != null && allowReset != DBNull.Value && !Convert.ToBoolean(allowReset))
                    {
                        lblMessage.Visible = true;
                        lblMessage.Attributes["style"] = "display:block; padding:10px 14px; background:#fee2e2; border:1px solid #fecaca; color:#b91c1c; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;";
                        lblMessage.Text = "Password reset is currently disabled by admin.";
                        return;
                    }

                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM [User] WHERE Emailaddress = @Email", con);
                    cmd.Parameters.AddWithValue("@Email", txtResetEmail.Text.Trim());
                    int count = Convert.ToInt32(cmd.ExecuteScalar());

                    if (count > 0)
                    {
                        lblMessage.Visible = true;
                        lblMessage.Attributes["style"] = "display:block; padding:10px 14px; background:#dcfce7; border:1px solid #bbf7d0; color:#166534; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;";
                        lblMessage.Text = "Reset instructions sent! You can now sign in or contact admin to update your password.";
                    }
                    else
                    {
                        lblMessage.Visible = true;
                        lblMessage.Attributes["style"] = "display:block; padding:10px 14px; background:#fee2e2; border:1px solid #fecaca; color:#b91c1c; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;";
                        lblMessage.Text = "No account found with this email address.";
                    }
                }
            }
        }
    }
}
