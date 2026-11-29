using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HabitTracker
{
    public partial class AdminHabits : Page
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
                LoadFilters();
                BindHabits();
            }
        }

        private void LoadFilters()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlDataAdapter daCat = new SqlDataAdapter("SELECT Id, Categoryname FROM Categories ORDER BY Categoryname", con);
                DataTable dtCat = new DataTable();
                daCat.Fill(dtCat);
                ddlCatFilter.DataSource = dtCat;
                ddlCatFilter.DataTextField = "Categoryname";
                ddlCatFilter.DataValueField = "Id";
                ddlCatFilter.DataBind();
                ddlCatFilter.Items.Insert(0, new ListItem("All Categories", "All"));

                SqlDataAdapter daUser = new SqlDataAdapter("SELECT Id, Fullname FROM [User] ORDER BY Fullname", con);
                DataTable dtUser = new DataTable();
                daUser.Fill(dtUser);
                ddlUserFilter.DataSource = dtUser;
                ddlUserFilter.DataTextField = "Fullname";
                ddlUserFilter.DataValueField = "Id";
                ddlUserFilter.DataBind();
                ddlUserFilter.Items.Insert(0, new ListItem("All Users", "All"));
            }
        }

        private void BindHabits()
        {
            string search = txtSearchHabit.Text.Trim();
            string catFilter = ddlCatFilter.SelectedValue;
            string userFilter = ddlUserFilter.SelectedValue;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT h.Id, h.Habitname, ISNULL(u.Fullname, 'Unknown') AS Fullname,
                           ISNULL(c.Categoryname, 'General') AS Categoryname,
                           h.Frequency, ISNULL(h.Status, 'Active') AS Status,
                           (SELECT COUNT(*) FROM DailyCheckIns d WHERE d.Habitid = h.Id AND d.Iscompleted = 1) AS TotalDone
                    FROM Habits h
                    LEFT JOIN [User] u ON h.UserId = u.Id
                    LEFT JOIN Categories c ON h.CategoryId = c.Id
                    WHERE 1=1";

                if (!string.IsNullOrEmpty(search))
                    query += " AND (h.Habitname LIKE @Search OR u.Fullname LIKE @Search)";
                if (catFilter != "All")
                    query += " AND h.CategoryId = @CatId";
                if (userFilter != "All")
                    query += " AND h.UserId = @UserId";

                query += " ORDER BY h.Id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                if (!string.IsNullOrEmpty(search))
                    cmd.Parameters.AddWithValue("@Search", "%" + search + "%");
                if (catFilter != "All")
                    cmd.Parameters.AddWithValue("@CatId", Convert.ToInt32(catFilter));
                if (userFilter != "All")
                    cmd.Parameters.AddWithValue("@UserId", Convert.ToInt32(userFilter));

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptAdminHabits.DataSource = dt;
                rptAdminHabits.DataBind();
                lblNoHabits.Visible = (dt.Rows.Count == 0);
            }
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            BindHabits();
        }

        protected void rptAdminHabits_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteHabit")
            {
                int habitId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Habits WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", habitId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                BindHabits();
            }
        }
    }
}
