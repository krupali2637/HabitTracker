using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class Dashboard : Page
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
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string fullName = Session["Fullname"] != null ? Session["Fullname"].ToString() : "User";
            litUserName.Text = fullName.Split(' ')[0];
            litTodayDate.Text = DateTime.Now.ToString("dddd, MMMM dd, yyyy");

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // 1. Total active habits
                SqlCommand cmdTotal = new SqlCommand("SELECT COUNT(*) FROM Habits WHERE UserId = @UserId AND Status = 'Active'", con);
                cmdTotal.Parameters.AddWithValue("@UserId", userId);
                int totalHabits = Convert.ToInt32(cmdTotal.ExecuteScalar());

                // 2. Completed today
                SqlCommand cmdComp = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Checkindate = CAST(GETDATE() AS DATE) AND Iscompleted = 1", con);
                cmdComp.Parameters.AddWithValue("@UserId", userId);
                int completedToday = Convert.ToInt32(cmdComp.ExecuteScalar());

                // 3. Best / Current streak from total completed checkins
                SqlCommand cmdBest = new SqlCommand("SELECT ISNULL(MAX(Cnt), 0) FROM (SELECT COUNT(*) AS Cnt FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 GROUP BY Habitid) T", con);
                cmdBest.Parameters.AddWithValue("@UserId", userId);
                int bestStreak = Convert.ToInt32(cmdBest.ExecuteScalar());

                // 4. Weekly completion rate
                SqlCommand cmdWeek = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 AND Checkindate >= DATEADD(DAY, -6, CAST(GETDATE() AS DATE))", con);
                cmdWeek.Parameters.AddWithValue("@UserId", userId);
                int weekDone = Convert.ToInt32(cmdWeek.ExecuteScalar());
                int rate = totalHabits > 0 ? Math.Min(100, (int)Math.Round((weekDone * 100.0) / (totalHabits * 7.0))) : 0;

                litTotalHabits.Text = totalHabits.ToString();
                litTotalHabitsSub.Text = totalHabits.ToString();
                litCompletedToday.Text = completedToday.ToString();
                litCurrentStreak.Text = bestStreak + " days";
                litBestStreak.Text = bestStreak + " days";
                litCompletionRate.Text = rate + "%";

                // 5. Today's Habits list
                string listQuery = @"
                    SELECT h.Id, h.Habitname, ISNULL(c.Categoryname, 'General') AS Categoryname, h.Frequency, ISNULL(h.Targetdays, 30) AS Targetdays,
                           ISNULL((SELECT TOP 1 d.Iscompleted FROM DailyCheckIns d WHERE d.Habitid = h.Id AND d.Userid = @UserId AND d.Checkindate = CAST(GETDATE() AS DATE)), 0) AS IsCompleted,
                           (SELECT COUNT(*) FROM DailyCheckIns d2 WHERE d2.Habitid = h.Id AND d2.Userid = @UserId AND d2.Iscompleted = 1) AS TotalDone
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE h.UserId = @UserId AND h.Status = 'Active'
                    ORDER BY h.Id DESC";
                SqlCommand cmdList = new SqlCommand(listQuery, con);
                cmdList.Parameters.AddWithValue("@UserId", userId);
                SqlDataAdapter da = new SqlDataAdapter(cmdList);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptTodayHabits.DataSource = dt;
                    rptTodayHabits.DataBind();
                    lblNoHabits.Visible = false;
                }
                else
                {
                    lblNoHabits.Visible = true;
                }

                // 6. Weekly bar chart data (Mon..Sun of current week or last 7 days)
                int[] dayCounts = new int[7];
                SqlCommand cmdBar = new SqlCommand(@"
                    SELECT DATEPART(WEEKDAY, Checkindate) AS Wd, COUNT(*) AS Cnt
                    FROM DailyCheckIns
                    WHERE Userid = @UserId AND Iscompleted = 1 AND Checkindate >= DATEADD(DAY, -6, CAST(GETDATE() AS DATE))
                    GROUP BY DATEPART(WEEKDAY, Checkindate)", con);
                cmdBar.Parameters.AddWithValue("@UserId", userId);
                using (SqlDataReader dr = cmdBar.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        int wd = Convert.ToInt32(dr["Wd"]); // 1=Sun, 2=Mon..7=Sat
                        int idx = wd == 1 ? 6 : wd - 2;
                        dayCounts[idx] = Convert.ToInt32(dr["Cnt"]);
                    }
                }
                litWeeklyData.Text = string.Join(",", dayCounts);

                // 7. Category Doughnut data
                SqlCommand cmdCat = new SqlCommand(@"
                    SELECT ISNULL(c.Categoryname, 'General') AS CatName, COUNT(*) AS Cnt
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE h.UserId = @UserId AND h.Status = 'Active'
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
            }
        }
    }
}
