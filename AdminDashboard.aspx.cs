using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class AdminDashboard : Page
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
                LoadAdminDashboard();
            }
        }

        private void LoadAdminDashboard()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                int totalUsers = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM [User]", con).ExecuteScalar());
                int activeUsers = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM [User] WHERE [ Status] = 'Active'", con).ExecuteScalar());
                int totalHabits = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Habits", con).ExecuteScalar());
                int totalDone = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Iscompleted = 1", con).ExecuteScalar());
                int totalLogs = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns", con).ExecuteScalar());

                int activeRate = totalUsers > 0 ? (int)Math.Round((activeUsers * 100.0) / totalUsers) : 0;
                int avgCompletion = totalLogs > 0 ? (int)Math.Round((totalDone * 100.0) / totalLogs) : 0;

                litTotalUsers.Text = totalUsers.ToString();
                litActiveUsers.Text = activeUsers.ToString();
                litActiveRate.Text = activeRate + "%";
                litTotalHabits.Text = totalHabits.ToString();
                litAvgCompletion.Text = avgCompletion + "%";

                string query = @"
                    SELECT TOP 5 u.Id, u.Fullname, u.Emailaddress, ISNULL(u.[ Status], 'Active') AS Status,
                           (SELECT COUNT(*) FROM Habits h WHERE h.UserId = u.Id) AS HabitCount
                    FROM [User] u
                    ORDER BY u.Id DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dt.Columns.Add("Initials", typeof(string));
                foreach (DataRow row in dt.Rows)
                {
                    string name = row["Fullname"].ToString().Trim();
                    string[] parts = name.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                    if (parts.Length >= 2)
                        row["Initials"] = (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                    else if (parts.Length == 1 && parts[0].Length > 0)
                        row["Initials"] = parts[0].Substring(0, Math.Min(2, parts[0].Length)).ToUpper();
                    else
                        row["Initials"] = "US";
                }

                rptRecentUsers.DataSource = dt;
                rptRecentUsers.DataBind();
                lblNoUsers.Visible = (dt.Rows.Count == 0);
            }
        }
    }
}
