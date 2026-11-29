using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HabitTracker
{
    public partial class AdminEditHabit : Page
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
                LoadDropdowns();
                string habitId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(habitId))
                {
                    LoadHabit(Convert.ToInt32(habitId));
                }
            }
        }

        private void LoadDropdowns()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlDataAdapter daUser = new SqlDataAdapter("SELECT Id, Fullname FROM [User] ORDER BY Fullname", con);
                DataTable dtUser = new DataTable();
                daUser.Fill(dtUser);
                ddlUser.DataSource = dtUser;
                ddlUser.DataTextField = "Fullname";
                ddlUser.DataValueField = "Id";
                ddlUser.DataBind();
                ddlUser.Items.Insert(0, new ListItem("-- Select User --", ""));

                SqlDataAdapter daCat = new SqlDataAdapter("SELECT Id, Categoryname FROM Categories ORDER BY Categoryname", con);
                DataTable dtCat = new DataTable();
                daCat.Fill(dtCat);
                ddlCategory.DataSource = dtCat;
                ddlCategory.DataTextField = "Categoryname";
                ddlCategory.DataValueField = "Id";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, new ListItem("-- Select Category --", ""));
            }
        }

        private void LoadHabit(int habitId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Habits WHERE Id = @Id", con);
                cmd.Parameters.AddWithValue("@Id", habitId);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtHabitName.Text = dr["Habitname"].ToString();
                    if (dr["UserId"] != DBNull.Value && ddlUser.Items.FindByValue(dr["UserId"].ToString()) != null)
                        ddlUser.SelectedValue = dr["UserId"].ToString();
                    if (dr["CategoryId"] != DBNull.Value && ddlCategory.Items.FindByValue(dr["CategoryId"].ToString()) != null)
                        ddlCategory.SelectedValue = dr["CategoryId"].ToString();
                    if (dr["Frequency"] != DBNull.Value && ddlFrequency.Items.FindByValue(dr["Frequency"].ToString()) != null)
                        ddlFrequency.SelectedValue = dr["Frequency"].ToString();
                    txtTargetDays.Text = dr["Targetdays"] != DBNull.Value ? dr["Targetdays"].ToString() : "30";
                    txtReminderTime.Text = dr["Remindertime"] != DBNull.Value ? dr["Remindertime"].ToString() : "08:00 AM";
                    string status = dr["Status"] != DBNull.Value ? dr["Status"].ToString().Trim() : "Active";
                    if (ddlStatus.Items.FindByValue(status) != null)
                        ddlStatus.SelectedValue = status;
                }
            }
        }

        protected void btnUpdateHabit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string habitId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(habitId))
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        string query = @"UPDATE Habits 
                                         SET Habitname = @Habitname, UserId = @UserId, CategoryId = @CategoryId, 
                                             Frequency = @Frequency, Targetdays = @Targetdays, Remindertime = @Remindertime, Status = @Status
                                         WHERE Id = @Id";
                        SqlCommand cmd = new SqlCommand(query, con);
                        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(habitId));
                        cmd.Parameters.AddWithValue("@Habitname", txtHabitName.Text.Trim());
                        cmd.Parameters.AddWithValue("@UserId", Convert.ToInt32(ddlUser.SelectedValue));
                        cmd.Parameters.AddWithValue("@CategoryId", Convert.ToInt32(ddlCategory.SelectedValue));
                        cmd.Parameters.AddWithValue("@Frequency", ddlFrequency.SelectedValue);
                        cmd.Parameters.AddWithValue("@Targetdays", Convert.ToInt32(txtTargetDays.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Remindertime", txtReminderTime.Text.Trim());
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("AdminHabits.aspx");
            }
        }
    }
}
