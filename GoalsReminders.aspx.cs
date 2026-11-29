using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class GoalsReminders : Page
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
                LoadPreferences();
            }
        }

        private void LoadPreferences()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            txtDailyTarget.Text = "5";
            txtDailyGoalPct.Text = "80";
            txtFocusTime.Text = "60";
            txtWeeklyStreakTarget.Text = "5";
            txtWeeklyHabitsLimit.Text = "10";
            txtReviewDay.Text = "Sunday";
            txtMorningReminder.Text = "07:00 AM";
            txtEveningReminder.Text = "08:00 PM";
            txtStreakAlert.Text = "09:00 PM";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmdSys = new SqlCommand("SELECT TOP 1 Maxhabitsperuser, Defaultremindertime FROM SystemSettings", con);
                using (SqlDataReader drSys = cmdSys.ExecuteReader())
                {
                    if (drSys.Read())
                    {
                        if (drSys["Maxhabitsperuser"] != DBNull.Value)
                            txtWeeklyHabitsLimit.Text = drSys["Maxhabitsperuser"].ToString();
                        if (drSys["Defaultremindertime"] != DBNull.Value)
                            txtMorningReminder.Text = drSys["Defaultremindertime"].ToString();
                    }
                }

                SqlCommand cmd = new SqlCommand("SELECT Emailnotifications, Dailyreminder FROM UserSettings WHERE Userid = @UserId", con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        chkEmailReminders.Checked = dr["Emailnotifications"] != DBNull.Value && Convert.ToBoolean(dr["Emailnotifications"]);
                        chkPushNotifs.Checked = dr["Dailyreminder"] != DBNull.Value && Convert.ToBoolean(dr["Dailyreminder"]);
                    }
                }
            }
        }

        protected void btnSaveGoals_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM UserSettings WHERE Userid = @UserId", con);
                    cmdCheck.Parameters.AddWithValue("@UserId", userId);
                    int exists = Convert.ToInt32(cmdCheck.ExecuteScalar());

                    if (exists > 0)
                    {
                        SqlCommand cmdUpdate = new SqlCommand("UPDATE UserSettings SET Emailnotifications = @EmailNotif, Dailyreminder = @DailyRem WHERE Userid = @UserId", con);
                        cmdUpdate.Parameters.AddWithValue("@EmailNotif", chkEmailReminders.Checked);
                        cmdUpdate.Parameters.AddWithValue("@DailyRem", chkPushNotifs.Checked);
                        cmdUpdate.Parameters.AddWithValue("@UserId", userId);
                        cmdUpdate.ExecuteNonQuery();
                    }
                    else
                    {
                        SqlCommand cmdInsert = new SqlCommand("INSERT INTO UserSettings (Userid, Emailnotifications, Dailyreminder, Theme) VALUES (@UserId, @EmailNotif, @DailyRem, 'Light')", con);
                        cmdInsert.Parameters.AddWithValue("@UserId", userId);
                        cmdInsert.Parameters.AddWithValue("@EmailNotif", chkEmailReminders.Checked);
                        cmdInsert.Parameters.AddWithValue("@DailyRem", chkPushNotifs.Checked);
                        cmdInsert.ExecuteNonQuery();
                    }
                }

                lblMessage.Visible = true;
                lblMessage.Text = "Goals and reminder preferences saved to database!";
            }
        }

        protected void btnResetGoals_Click(object sender, EventArgs e)
        {
            txtDailyTarget.Text = "5";
            txtDailyGoalPct.Text = "80";
            txtFocusTime.Text = "60";
            txtWeeklyStreakTarget.Text = "5";
            txtWeeklyHabitsLimit.Text = "10";
            txtReviewDay.Text = "Sunday";
            txtMorningReminder.Text = "07:00 AM";
            txtEveningReminder.Text = "08:00 PM";
            txtStreakAlert.Text = "09:00 PM";
            chkEmailReminders.Checked = true;
            chkPushNotifs.Checked = true;
            chkDailySummary.Checked = true;
            chkWeeklyDigest.Checked = false;
            chkStreakAlerts.Checked = true;
            chkSound.Checked = true;

            lblMessage.Visible = true;
            lblMessage.Text = "Goals & reminders reset to default values.";
        }
    }
}
