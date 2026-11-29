using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class ProgressPage : Page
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
                LoadProgress();
            }
        }

        private void LoadProgress()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmdTotal = new SqlCommand("SELECT COUNT(*) FROM Habits WHERE UserId = @UserId", con);
                cmdTotal.Parameters.AddWithValue("@UserId", userId);
                int totalHabits = Convert.ToInt32(cmdTotal.ExecuteScalar());

                SqlCommand cmdBest = new SqlCommand("SELECT ISNULL(MAX(Cnt), 0) FROM (SELECT COUNT(*) AS Cnt FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 GROUP BY Habitid) T", con);
                cmdBest.Parameters.AddWithValue("@UserId", userId);
                int longestStreak = Convert.ToInt32(cmdBest.ExecuteScalar());

                SqlCommand cmdMonth = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 AND MONTH(Checkindate) = MONTH(GETDATE()) AND YEAR(Checkindate) = YEAR(GETDATE())", con);
                cmdMonth.Parameters.AddWithValue("@UserId", userId);
                int monthDone = Convert.ToInt32(cmdMonth.ExecuteScalar());
                int monthPct = totalHabits > 0 ? Math.Min(100, (int)Math.Round((monthDone * 100.0) / (totalHabits * DateTime.Now.Day))) : 0;

                SqlCommand cmdAll = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1", con);
                cmdAll.Parameters.AddWithValue("@UserId", userId);
                int allDone = Convert.ToInt32(cmdAll.ExecuteScalar());
                int allPct = totalHabits > 0 ? Math.Min(100, (int)Math.Round((allDone * 100.0) / (totalHabits * 30.0))) : 0;

                litCurrentStreak.Text = longestStreak + " days";
                litLongestStreak.Text = longestStreak + " days";
                litThisMonth.Text = monthPct + "%";
                litAllTime.Text = allPct + "%";

                // Per habit progress
                string query = @"
                    SELECT h.Habitname, ISNULL(h.Targetdays, 30) AS Targetdays,
                           (SELECT COUNT(*) FROM DailyCheckIns d WHERE d.Habitid = h.Id AND d.Userid = @UserId AND d.Iscompleted = 1) AS TotalDone
                    FROM Habits h
                    WHERE h.UserId = @UserId
                    ORDER BY h.Id DESC";
                SqlCommand cmdHabits = new SqlCommand(query, con);
                cmdHabits.Parameters.AddWithValue("@UserId", userId);
                SqlDataAdapter da = new SqlDataAdapter(cmdHabits);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dt.Columns.Add("Pct", typeof(int));
                foreach (DataRow row in dt.Rows)
                {
                    int done = Convert.ToInt32(row["TotalDone"]);
                    int target = Math.Max(1, Convert.ToInt32(row["Targetdays"]));
                    row["Pct"] = Math.Min(100, (int)Math.Round((done * 100.0) / target));
                }

                rptHabitProgress.DataSource = dt;
                rptHabitProgress.DataBind();
                lblNoProgress.Visible = (dt.Rows.Count == 0);

                // Category pie chart
                SqlCommand cmdCat = new SqlCommand(@"
                    SELECT ISNULL(c.Categoryname, 'General') AS CatName, COUNT(*) AS Cnt
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE h.UserId = @UserId
                    GROUP BY c.Categoryname", con);
                cmdCat.Parameters.AddWithValue("@UserId", userId);
                List<string> labels = new List<string>();
                List<string> counts = new List<string>();
                using (SqlDataReader dr = cmdCat.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        labels.Add("'" + dr["CatName"].ToString().Replace("'", "") + "'");
                        counts.Add(dr["Cnt"].ToString());
                    }
                }
                if (labels.Count > 0)
                {
                    litCatLabels.Text = string.Join(",", labels);
                    litCatData.Text = string.Join(",", counts);
                }

                // Last 6 months labels and completion %
                List<string> mLabels = new List<string>();
                List<string> mData = new List<string>();
                for (int i = 5; i >= 0; i--)
                {
                    DateTime m = DateTime.Now.AddMonths(-i);
                    mLabels.Add("'" + m.ToString("MMM") + "'");
                    SqlCommand cmdM = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 AND MONTH(Checkindate) = @M AND YEAR(Checkindate) = @Y", con);
                    cmdM.Parameters.AddWithValue("@UserId", userId);
                    cmdM.Parameters.AddWithValue("@M", m.Month);
                    cmdM.Parameters.AddWithValue("@Y", m.Year);
                    int cnt = Convert.ToInt32(cmdM.ExecuteScalar());
                    int pct = totalHabits > 0 ? Math.Min(100, (int)Math.Round((cnt * 100.0) / (totalHabits * 30.0))) : 0;
                    mData.Add(pct.ToString());
                }
                litMonthLabels.Text = string.Join(",", mLabels);
                litMonthData.Text = string.Join(",", mData);
            }
        }
    }
}
