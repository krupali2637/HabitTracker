using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace HabitTracker
{
    public partial class Reports : Page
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
                LoadReports();
            }
        }

        private DataTable GetHabitReportData(int userId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT h.Habitname, ISNULL(c.Categoryname, 'General') AS Categoryname,
                           ISNULL(h.Targetdays, 30) AS Targetdays,
                           (SELECT COUNT(*) FROM DailyCheckIns d WHERE d.Habitid = h.Id AND d.Userid = @UserId AND d.Iscompleted = 1) AS TotalDone
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE h.UserId = @UserId
                    ORDER BY h.Id DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dt.Columns.Add("Pct", typeof(int));
                foreach (DataRow row in dt.Rows)
                {
                    int done = Convert.ToInt32(row["TotalDone"]);
                    int target = Math.Max(1, Convert.ToInt32(row["Targetdays"]));
                    row["Pct"] = Math.Min(100, (int)Math.Round((done * 100.0) / target));
                }
                return dt;
            }
        }

        private void LoadReports()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmdCheckIns = new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1", con);
                cmdCheckIns.Parameters.AddWithValue("@UserId", userId);
                int totalCheckIns = Convert.ToInt32(cmdCheckIns.ExecuteScalar());

                SqlCommand cmdDays = new SqlCommand("SELECT COUNT(DISTINCT Checkindate) FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1", con);
                cmdDays.Parameters.AddWithValue("@UserId", userId);
                int daysTracked = Convert.ToInt32(cmdDays.ExecuteScalar());

                SqlCommand cmdBest = new SqlCommand("SELECT ISNULL(MAX(Cnt), 0) FROM (SELECT COUNT(*) AS Cnt FROM DailyCheckIns WHERE Userid = @UserId AND Iscompleted = 1 GROUP BY Habitid) T", con);
                cmdBest.Parameters.AddWithValue("@UserId", userId);
                int bestStreak = Convert.ToInt32(cmdBest.ExecuteScalar());

                SqlCommand cmdHabitsCount = new SqlCommand("SELECT COUNT(*) FROM Habits WHERE UserId = @UserId", con);
                cmdHabitsCount.Parameters.AddWithValue("@UserId", userId);
                int habitCount = Convert.ToInt32(cmdHabitsCount.ExecuteScalar());

                int avgRate = (habitCount > 0 && daysTracked > 0) ? Math.Min(100, (int)Math.Round((totalCheckIns * 100.0) / (habitCount * daysTracked))) : 0;

                litTotalCheckIns.Text = totalCheckIns.ToString();
                litDaysTracked.Text = daysTracked.ToString();
                litBestStreak.Text = bestStreak + " days";
                litAvgRate.Text = avgRate + "%";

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
                        int wd = Convert.ToInt32(dr["Wd"]);
                        int idx = wd == 1 ? 6 : wd - 2;
                        dayCounts[idx] = Convert.ToInt32(dr["Cnt"]);
                    }
                }
                litTrendCompleted.Text = string.Join(",", dayCounts);
                litTrendTotal.Text = string.Format("{0},{0},{0},{0},{0},{0},{0}", habitCount);
            }

            DataTable dt = GetHabitReportData(userId);
            rptPerf.DataSource = dt;
            rptPerf.DataBind();
            rptStatsTable.DataSource = dt;
            rptStatsTable.DataBind();
        }

        protected void btnExportCSV_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            DataTable dt = GetHabitReportData(userId);

            StringBuilder sb = new StringBuilder();
            sb.AppendLine("Habit,Category,Target Days,Completed,Completion Rate (%)");
            foreach (DataRow row in dt.Rows)
            {
                sb.AppendLine(string.Format("\"{0}\",\"{1}\",{2},{3},{4}%",
                    row["Habitname"].ToString().Replace("\"", "\"\""),
                    row["Categoryname"],
                    row["Targetdays"],
                    row["TotalDone"],
                    row["Pct"]));
            }

            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=HabitTracker_Report.csv");
            Response.Charset = "";
            Response.ContentType = "application/text";
            Response.Output.Write(sb.ToString());
            Response.Flush();
            Response.End();
        }
    }
}
