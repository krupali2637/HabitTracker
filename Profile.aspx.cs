using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class ProfilePage : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HabitTrackerDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand("SELECT Fullname, [ Username], Emailaddress, [ Dateofbirth] FROM [User] WHERE Id = @Id", con);
                cmd.Parameters.AddWithValue("@Id", userId);
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        string fullName = dr["Fullname"].ToString().Trim();
                        string username = dr[" Username"].ToString().Trim();
                        txtFullName.Text = fullName;
                        txtUsername.Text = username;
                        txtEmail.Text = dr["Emailaddress"].ToString().Trim();
                        if (dr[" Dateofbirth"] != DBNull.Value)
                        {
                            txtDOB.Text = Convert.ToDateTime(dr[" Dateofbirth"]).ToString("yyyy-MM-dd");
                        }

                        litProfileName.Text = fullName;
                        litProfileHandle.Text = username;

                        string[] parts = fullName.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                        if (parts.Length >= 2)
                            litInitials.Text = (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                        else if (parts.Length == 1 && parts[0].Length > 0)
                            litInitials.Text = parts[0].Substring(0, Math.Min(2, parts[0].Length)).ToUpper();
                    }
                }

                SqlCommand cmdHabits = new SqlCommand("SELECT COUNT(*) FROM Habits WHERE UserId = @UserId", con);
                cmdHabits.Parameters.AddWithValue("@UserId", userId);
                int totalHabits = Convert.ToInt32(cmdHabits.ExecuteScalar());

                SqlCommand cmdBest = new SqlCommand("SELECT ISNULL(MAX(Cnt), 0) FROM (SELECT COUNT(*) AS Cnt FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 GROUP BY Habitid) T", con);
                cmdBest.Parameters.AddWithValue("@UserId", userId);
                int streak = Convert.ToInt32(cmdBest.ExecuteScalar());

                SqlCommand cmdWeek = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 AND Checkindate >= DATEADD(DAY, -6, CAST(GETDATE() AS DATE))", con);
                cmdWeek.Parameters.AddWithValue("@UserId", userId);
                int done = Convert.ToInt32(cmdWeek.ExecuteScalar());
                int rate = totalHabits > 0 ? Math.Min(100, (int)Math.Round((done * 100.0) / (totalHabits * 7.0))) : 0;

                litTotalHabits.Text = totalHabits.ToString();
                litStreak.Text = streak + " days";
                litCompRate.Text = rate + "%";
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

        protected void btnUpdateInfo_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE [User] SET Fullname = @Fullname, [ Username] = @Username, Emailaddress = @Email, [ Dateofbirth] = @DOB WHERE Id = @Id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Fullname", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    if (string.IsNullOrEmpty(txtDOB.Text.Trim()))
                        cmd.Parameters.AddWithValue("@DOB", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(txtDOB.Text.Trim()));
                    cmd.Parameters.AddWithValue("@Id", userId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                Session["Fullname"] = txtFullName.Text.Trim();
                Session["Username"] = txtUsername.Text.Trim();
                Session["Email"] = txtEmail.Text.Trim();

                LoadProfile();
                ShowMessage("Personal information updated successfully!", true);
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM [User] WHERE Id = @Id AND Password = @CurrPass", con);
                    cmdCheck.Parameters.AddWithValue("@Id", userId);
                    cmdCheck.Parameters.AddWithValue("@CurrPass", txtCurrentPassword.Text.Trim());
                    int match = Convert.ToInt32(cmdCheck.ExecuteScalar());

                    if (match == 0)
                    {
                        ShowMessage("Current password is incorrect.", false);
                        return;
                    }

                    SqlCommand cmdUpdate = new SqlCommand("UPDATE [User] SET Password = @NewPass, confirmpass = @NewPass WHERE Id = @Id", con);
                    cmdUpdate.Parameters.AddWithValue("@NewPass", txtNewPassword.Text.Trim());
                    cmdUpdate.Parameters.AddWithValue("@Id", userId);
                    cmdUpdate.ExecuteNonQuery();
                }

                ShowMessage("Password changed successfully!", true);
            }
        }

        protected void btnLogOut_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        protected void btnDeleteAccount_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmdDelCheckIns = new SqlCommand("DELETE FROM DailyCheckIns WHERE Userid = @Id", con);
                cmdDelCheckIns.Parameters.AddWithValue("@Id", userId);
                cmdDelCheckIns.ExecuteNonQuery();

                SqlCommand cmd = new SqlCommand("DELETE FROM [User] WHERE Id = @Id", con);
                cmd.Parameters.AddWithValue("@Id", userId);
                cmd.ExecuteNonQuery();
            }

            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
