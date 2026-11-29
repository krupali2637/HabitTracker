using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class AdminProfile : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HabitTrackerDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null)
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadAdminProfile();
            }
        }

        private void LoadAdminProfile()
        {
            int adminId = Convert.ToInt32(Session["AdminId"]);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT AdminUser FROM Admins WHERE Id = @Id", con);
                cmd.Parameters.AddWithValue("@Id", adminId);
                con.Open();
                object user = cmd.ExecuteScalar();
                if (user != null)
                {
                    txtAdminUser.Text = user.ToString();
                    txtAdminFullName.Text = "System Administrator";
                    txtAdminEmail.Text = "admin@habittracker.com";
                    litAdminName.Text = user.ToString();
                }
            }
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Visible = true;
            lblMessage.Text = msg;
            if (isSuccess)
                lblMessage.Attributes["style"] = "display:block; padding:12px 16px; background:#dcfce7; border:1px solid #bbf7d0; color:#166534; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:20px;";
            else
                lblMessage.Attributes["style"] = "display:block; padding:12px 16px; background:#fee2e2; border:1px solid #fecaca; color:#b91c1c; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:20px;";
        }

        protected void btnUpdateAdminInfo_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int adminId = Convert.ToInt32(Session["AdminId"]);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE Admins SET AdminUser = @AdminUser WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@AdminUser", txtAdminUser.Text.Trim());
                    cmd.Parameters.AddWithValue("@Id", adminId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                Session["AdminUser"] = txtAdminUser.Text.Trim();
                litAdminName.Text = txtAdminUser.Text.Trim();
                ShowMessage("Admin profile updated successfully!", true);
            }
        }

        protected void btnChangeAdminPass_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int adminId = Convert.ToInt32(Session["AdminId"]);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM Admins WHERE Id = @Id AND Password = @CurrPass", con);
                    cmdCheck.Parameters.AddWithValue("@Id", adminId);
                    cmdCheck.Parameters.AddWithValue("@CurrPass", txtAdminCurrPass.Text.Trim());
                    int match = Convert.ToInt32(cmdCheck.ExecuteScalar());

                    if (match == 0)
                    {
                        ShowMessage("Current password is incorrect.", false);
                        return;
                    }

                    SqlCommand cmdUpdate = new SqlCommand("UPDATE Admins SET Password = @NewPass WHERE Id = @Id", con);
                    cmdUpdate.Parameters.AddWithValue("@NewPass", txtAdminNewPass.Text.Trim());
                    cmdUpdate.Parameters.AddWithValue("@Id", adminId);
                    cmdUpdate.ExecuteNonQuery();
                }

                ShowMessage("Admin password changed successfully!", true);
            }
        }

        protected void btnAdminLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("AdminId");
            Session.Remove("AdminUser");
            Response.Redirect("AdminLogin.aspx");
        }
    }
}
