using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HabitTracker
{
    public partial class DailyCheckIn : Page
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
                BindCheckIns();
            }
        }

        private void BindCheckIns()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            litDateToday.Text = DateTime.Now.ToString("dddd, MMMM dd");

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT h.Id, h.Habitname, ISNULL(c.Categoryname, 'General') AS Categoryname,
                           ISNULL(h.Targetdays, 30) AS Targetdays, ISNULL(h.Remindertime, '08:00 AM') AS Remindertime,
                           ISNULL((SELECT TOP 1 d.Iscompleted FROM DailyCheckIns d WHERE d.Habitid = h.Id AND d.Userid = @UserId AND d.Checkindate = CAST(GETDATE() AS DATE)), 0) AS IsCompleted,
                           (SELECT COUNT(*) FROM DailyCheckIns d2 WHERE d2.Habitid = h.Id AND d2.Userid = @UserId AND d2.Iscompleted = 1) AS TotalDone
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE h.UserId = @UserId AND h.Status = 'Active'
                    ORDER BY h.Id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptCheckIns.DataSource = dt;
                rptCheckIns.DataBind();
                lblNoCheckIns.Visible = (dt.Rows.Count == 0);

                int total = dt.Rows.Count;
                int completed = 0;
                foreach (DataRow row in dt.Rows)
                {
                    if (Convert.ToBoolean(row["IsCompleted"]))
                        completed++;
                }
                int remaining = total - completed;
                int pct = total > 0 ? (int)Math.Round((completed * 100.0) / total) : 0;

                litCompletedCount.Text = completed.ToString();
                litRemainingCount.Text = remaining.ToString();
                litProgressPct.Text = pct + "%";
                litProgressPct2.Text = pct + "%";
                litProgressSummary.Text = completed + " of " + total + " habits";
                divProgressFill.Style["width"] = pct + "%";
            }
        }

        protected void chkDone_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chk = (CheckBox)sender;
            RepeaterItem item = (RepeaterItem)chk.NamingContainer;
            HiddenField hf = (HiddenField)item.FindControl("hfHabitId");

            int habitId = Convert.ToInt32(hf.Value);
            int userId = Convert.ToInt32(Session["UserId"]);
            bool isCompleted = chk.Checked;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Habitid = @HabitId AND Userid = @UserId AND Checkindate = CAST(GETDATE() AS DATE)", con);
                cmdCheck.Parameters.AddWithValue("@HabitId", habitId);
                cmdCheck.Parameters.AddWithValue("@UserId", userId);
                int count = Convert.ToInt32(cmdCheck.ExecuteScalar());

                if (count > 0)
                {
                    SqlCommand cmdUpdate = new SqlCommand("UPDATE DailyCheckIns SET Iscompleted = @Iscompleted WHERE Habitid = @HabitId AND Userid = @UserId AND Checkindate = CAST(GETDATE() AS DATE)", con);
                    cmdUpdate.Parameters.AddWithValue("@Iscompleted", isCompleted);
                    cmdUpdate.Parameters.AddWithValue("@HabitId", habitId);
                    cmdUpdate.Parameters.AddWithValue("@UserId", userId);
                    cmdUpdate.ExecuteNonQuery();
                }
                else
                {
                    SqlCommand cmdInsert = new SqlCommand("INSERT INTO DailyCheckIns (Habitid, Userid, Checkindate, Iscompleted) VALUES (@HabitId, @UserId, CAST(GETDATE() AS DATE), @Iscompleted)", con);
                    cmdInsert.Parameters.AddWithValue("@HabitId", habitId);
                    cmdInsert.Parameters.AddWithValue("@UserId", userId);
                    cmdInsert.Parameters.AddWithValue("@Iscompleted", isCompleted);
                    cmdInsert.ExecuteNonQuery();
                }
            }

            BindCheckIns();
        }
    }
}
