using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class AdminAddUser : Page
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
                string userId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(userId))
                {
                    LoadUser(Convert.ToInt32(userId));
                }
            }
        }

        private void LoadUser(int userId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM [User] WHERE Id = @Id", con);
                cmd.Parameters.AddWithValue("@Id", userId);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtFullName.Text = dr["Fullname"].ToString().Trim();
                    txtUsername.Text = dr[" Username"].ToString().Trim();
                    txtEmail.Text = dr["Emailaddress"].ToString().Trim();
                    if (dr[" Dateofbirth"] != DBNull.Value)
                    {
                        txtDOB.Text = Convert.ToDateTime(dr[" Dateofbirth"]).ToString("yyyy-MM-dd");
                    }
                    string status = dr[" Status"] != DBNull.Value ? dr[" Status"].ToString().Trim() : "Active";
                    if (ddlStatus.Items.FindByValue(status) != null)
                    {
                        ddlStatus.SelectedValue = status;
                    }
                    string pass = dr["Password"].ToString().Trim();
                    txtPassword.Attributes["value"] = pass;
                    txtConfirmPassword.Attributes["value"] = pass;
                }
            }
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string userId = Request.QueryString["id"];

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    if (!string.IsNullOrEmpty(userId))
                    {
                        string updateQuery = @"UPDATE [User] 
                                               SET Fullname = @Fullname, [ Username] = @Username, Emailaddress = @Email, 
                                                   [ Dateofbirth] = @DOB, [ Status] = @Status, Password = @Password, confirmpass = @ConfirmPass
                                               WHERE Id = @Id";
                        SqlCommand cmd = new SqlCommand(updateQuery, con);
                        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(userId));
                        cmd.Parameters.AddWithValue("@Fullname", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        if (string.IsNullOrEmpty(txtDOB.Text.Trim()))
                            cmd.Parameters.AddWithValue("@DOB", DBNull.Value);
                        else
                            cmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(txtDOB.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@ConfirmPass", txtConfirmPassword.Text.Trim());
                        cmd.ExecuteNonQuery();
                    }
                    else
                    {
                        string insertQuery = @"INSERT INTO [User] ([Fullname], [ Username], [Emailaddress], [Password], [confirmpass], [ Dateofbirth], [ Status])
                                               VALUES (@Fullname, @Username, @Email, @Password, @ConfirmPass, @DOB, @Status);
                                               SELECT SCOPE_IDENTITY();";
                        SqlCommand cmd = new SqlCommand(insertQuery, con);
                        cmd.Parameters.AddWithValue("@Fullname", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@ConfirmPass", txtConfirmPassword.Text.Trim());
                        if (string.IsNullOrEmpty(txtDOB.Text.Trim()))
                            cmd.Parameters.AddWithValue("@DOB", DBNull.Value);
                        else
                            cmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(txtDOB.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                        int newUserId = Convert.ToInt32(cmd.ExecuteScalar());

                        SqlCommand cmdPref = new SqlCommand("INSERT INTO UserSettings (Userid, Emailnotifications, Dailyreminder, Theme) VALUES (@UserId, 1, 1, 'Light')", con);
                        cmdPref.Parameters.AddWithValue("@UserId", newUserId);
                        cmdPref.ExecuteNonQuery();
                    }
                }

                Response.Redirect("AdminUsers.aspx");
            }
        }
    }
}
