using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HabitTracker
{
    public partial class MyHabits : Page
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
                BindHabits();
            }
        }

        private void BindHabits()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string search = txtSearchHabits.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT h.Id, h.Habitname, ISNULL(c.Categoryname, 'General') AS Categoryname,
                           h.Frequency, ISNULL(h.Targetdays, 30) AS Targetdays, ISNULL(h.Remindertime, '08:00 AM') AS Remindertime,
                           (SELECT COUNT(*) FROM DailyCheckIns d WHERE d.Habitid = h.Id AND d.Userid = @UserId AND d.Iscompleted = 1) AS TotalDone
                    FROM Habits h
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE h.UserId = @UserId";

                if (!string.IsNullOrEmpty(search))
                {
                    query += " AND (h.Habitname LIKE @Search OR c.Categoryname LIKE @Search)";
                }
                query += " ORDER BY h.Id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                if (!string.IsNullOrEmpty(search))
                {
                    cmd.Parameters.AddWithValue("@Search", "%" + search + "%");
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptHabits.DataSource = dt;
                rptHabits.DataBind();
                lblNoHabits.Visible = (dt.Rows.Count == 0);
            }
        }

        protected void txtSearchHabits_TextChanged(object sender, EventArgs e)
        {
            BindHabits();
        }

        protected void rptHabits_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteHabit")
            {
                int habitId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Habits WHERE Id = @Id AND UserId = @UserId", con);
                    cmd.Parameters.AddWithValue("@Id", habitId);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                BindHabits();
            }
        }
    }
}
