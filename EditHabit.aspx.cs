using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace HabitTracker
{
    public partial class EditHabit : Page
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
                LoadCategories();
                string habitId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(habitId))
                {
                    LoadHabit(Convert.ToInt32(habitId));
                }
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT Id, Categoryname FROM Categories ORDER BY Categoryname", con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "Categoryname";
                ddlCategory.DataValueField = "Id";
                ddlCategory.DataBind();
            }
        }

        private void LoadHabit(int habitId)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Habits WHERE Id = @Id AND UserId = @UserId", con);
                cmd.Parameters.AddWithValue("@Id", habitId);
                cmd.Parameters.AddWithValue("@UserId", userId);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtHabitName.Text = dr["Habitname"].ToString();
                    if (dr["CategoryId"] != DBNull.Value && ddlCategory.Items.FindByValue(dr["CategoryId"].ToString()) != null)
                    {
                        ddlCategory.SelectedValue = dr["CategoryId"].ToString();
                    }
                    if (dr["Frequency"] != DBNull.Value && ddlFrequency.Items.FindByValue(dr["Frequency"].ToString()) != null)
                    {
                        ddlFrequency.SelectedValue = dr["Frequency"].ToString();
                    }
                    txtGoalTarget.Text = dr["Targetdays"] != DBNull.Value ? dr["Targetdays"].ToString() : "30";
                    txtReminderTime.Text = dr["Remindertime"] != DBNull.Value ? dr["Remindertime"].ToString() : "08:00 AM";
                    chkHabitActive.Checked = dr["Status"].ToString().Equals("Active", StringComparison.OrdinalIgnoreCase);
                }
            }
        }

        protected void btnSaveHabit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                string habitId = Request.QueryString["id"];

                int targetDays = 30;
                Match m = Regex.Match(txtGoalTarget.Text.Trim(), @"\d+");
                if (m.Success)
                {
                    int.TryParse(m.Value, out targetDays);
                }
                if (targetDays <= 0) targetDays = 30;

                int categoryId = 0;
                int.TryParse(ddlCategory.SelectedValue, out categoryId);

                string status = chkHabitActive.Checked ? "Active" : "Inactive";

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    SqlCommand cmd;

                    if (!string.IsNullOrEmpty(habitId))
                    {
                        string updateQuery = @"UPDATE Habits 
                                               SET Habitname = @Habitname, CategoryId = @CategoryId, Frequency = @Frequency, 
                                                   Targetdays = @Targetdays, Remindertime = @Remindertime, Status = @Status 
                                               WHERE Id = @Id AND UserId = @UserId";
                        cmd = new SqlCommand(updateQuery, con);
                        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(habitId));
                    }
                    else
                    {
                        string insertQuery = @"INSERT INTO Habits (UserId, CategoryId, Habitname, Frequency, Targetdays, Remindertime, Status, Createdat) 
                                               VALUES (@UserId, @CategoryId, @Habitname, @Frequency, @Targetdays, @Remindertime, @Status, GETDATE())";
                        cmd = new SqlCommand(insertQuery, con);
                    }

                    cmd.Parameters.AddWithValue("@UserId", userId);
                    if (categoryId > 0)
                        cmd.Parameters.AddWithValue("@CategoryId", categoryId);
                    else
                        cmd.Parameters.AddWithValue("@CategoryId", DBNull.Value);

                    cmd.Parameters.AddWithValue("@Habitname", txtHabitName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Frequency", ddlFrequency.SelectedValue);
                    cmd.Parameters.AddWithValue("@Targetdays", targetDays);
                    cmd.Parameters.AddWithValue("@Remindertime", txtReminderTime.Text.Trim());
                    cmd.Parameters.AddWithValue("@Status", status);

                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("MyHabits.aspx");
            }
        }
    }
}
