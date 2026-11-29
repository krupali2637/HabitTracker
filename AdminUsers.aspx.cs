using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HabitTracker
{
    public partial class AdminUsers : Page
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
                BindUsers();
            }
        }

        private void BindUsers()
        {
            string search = txtSearchUser.Text.Trim();
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT u.Id, u.Fullname, u.[ Username] AS Username, u.Emailaddress, u.[ Dateofbirth] AS Dob,
                           ISNULL(u.[ Status], 'Active') AS Status,
                           (SELECT COUNT(*) FROM Habits h WHERE h.UserId = u.Id) AS TotalHabits
                    FROM [User] u";

                if (!string.IsNullOrEmpty(search))
                {
                    query += " WHERE u.Fullname LIKE @Search OR u.Emailaddress LIKE @Search OR u.[ Username] LIKE @Search";
                }
                query += " ORDER BY u.Id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                if (!string.IsNullOrEmpty(search))
                {
                    cmd.Parameters.AddWithValue("@Search", "%" + search + "%");
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dt.Columns.Add("Initials", typeof(string));
                dt.Columns.Add("DobText", typeof(string));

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

                    row["DobText"] = row["Dob"] != DBNull.Value ? Convert.ToDateTime(row["Dob"]).ToString("yyyy-MM-dd") : "-";
                }

                rptUsers.DataSource = dt;
                rptUsers.DataBind();

                litUserCount.Text = dt.Rows.Count.ToString();
                litShowingCount.Text = dt.Rows.Count.ToString();
                lblNoUsers.Visible = (dt.Rows.Count == 0);
            }
        }

        protected void txtSearchUser_TextChanged(object sender, EventArgs e)
        {
            BindUsers();
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteUser")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    SqlCommand cmdCheckIns = new SqlCommand("DELETE FROM DailyCheckIns WHERE Userid = @Id", con);
                    cmdCheckIns.Parameters.AddWithValue("@Id", userId);
                    cmdCheckIns.ExecuteNonQuery();

                    SqlCommand cmd = new SqlCommand("DELETE FROM [User] WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();
                }

                BindUsers();
            }
        }
    }
}
