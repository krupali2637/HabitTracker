using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class AdminReports : Page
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
                LoadAdminReports();
            }
        }

        private void LoadAdminReports()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                int totalCheckIns = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM DailyCheckIns WHERE Iscompleted = 1", con).ExecuteScalar());
                int totalHabits = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Habits", con).ExecuteScalar());
                int totalUsers = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM [User]", con).ExecuteScalar());
                int activeUsers = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM [User] WHERE [ Status] = 'Active'", con).ExecuteScalar());

                object topCat = new SqlCommand("SELECT TOP 1 c.Categoryname FROM Habits h JOIN Categories c ON h.CategoryId = c.Id GROUP BY c.Categoryname ORDER BY COUNT(*) DESC", con).ExecuteScalar();

                litTotalCheckIns.Text = totalCheckIns.ToString();
                litTotalHabits.Text = totalHabits.ToString();
                litTopCategory.Text = topCat != null ? topCat.ToString() : "N/A";
                litRetentionRate.Text = totalUsers > 0 ? Math.Round((activeUsers * 100.0) / totalUsers) + "%" : "0%";

                int[] dau = new int[7];
                SqlCommand cmdDau = new SqlCommand(@"
                    SELECT DATEPART(WEEKDAY, Checkindate) AS Wd, COUNT(DISTINCT Userid) AS Cnt
                    FROM DailyCheckIns
                    WHERE Checkindate >= DATEADD(DAY, -6, CAST(GETDATE() AS DATE))
                    GROUP BY DATEPART(WEEKDAY, Checkindate)", con);
                using (SqlDataReader dr = cmdDau.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        int wd = Convert.ToInt32(dr["Wd"]);
                        int idx = wd == 1 ? 6 : wd - 2;
                        dau[idx] = Convert.ToInt32(dr["Cnt"]);
                    }
                }
                litDauData.Text = string.Join(",", dau);

                SqlCommand cmdCat = new SqlCommand(@"
                    SELECT ISNULL(c.Categoryname, 'General') AS CatName, COUNT(*) AS Cnt
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    GROUP BY c.Categoryname", con);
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
