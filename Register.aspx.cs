using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HabitTracker
{
    public partial class Register : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HabitTrackerDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Check if registration is allowed in SystemSettings
                    SqlCommand cmdSetting = new SqlCommand("SELECT TOP 1 Allowregistration FROM SystemSettings", con);
                    object allowObj = cmdSetting.ExecuteScalar();
                    if (allowObj != null && allowObj != DBNull.Value && !Convert.ToBoolean(allowObj))
                    {
                        lblError.Visible = true;
                        lblError.Text = "New user registration is currently disabled by admin.";
                        return;
                    }

                    // Check duplicate username or email
                    SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM [User] WHERE [ Username] = @Username OR Emailaddress = @Email", con);
                    cmdCheck.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                    cmdCheck.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    int exists = Convert.ToInt32(cmdCheck.ExecuteScalar());

                    if (exists > 0)
                    {
                        lblError.Visible = true;
                        lblError.Text = "Username or Email already exists. Please use a different one.";
                        return;
                    }

                    // Insert new user
                    string insertQuery = @"INSERT INTO [User] ([Fullname], [ Username], [Emailaddress], [Password], [confirmpass], [ Dateofbirth], [Gender], [ Status]) 
                                           VALUES (@Fullname, @Username, @Email, @Password, @ConfirmPass, @DOB, @Gender, 'Active');
                                           SELECT SCOPE_IDENTITY();";
                    SqlCommand cmd = new SqlCommand(insertQuery, con);
                    cmd.Parameters.AddWithValue("@Fullname", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                    cmd.Parameters.AddWithValue("@ConfirmPass", txtConfirmPassword.Text.Trim());
                    if (string.IsNullOrEmpty(txtDOB.Text.Trim()))
                    {
                        cmd.Parameters.AddWithValue("@DOB", DBNull.Value);
                    }
                    else
                    {
                        cmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(txtDOB.Text.Trim()));
                    }
                    cmd.Parameters.AddWithValue("@Gender", rblGender.SelectedValue);

                    int newUserId = Convert.ToInt32(cmd.ExecuteScalar());

                    // Create default UserSettings row
                    SqlCommand cmdPref = new SqlCommand("INSERT INTO UserSettings (Userid, Emailnotifications, Dailyreminder, Theme) VALUES (@UserId, 1, 1, 'Light')", con);
                    cmdPref.Parameters.AddWithValue("@UserId", newUserId);
                    cmdPref.ExecuteNonQuery();

                    Response.Redirect("Login.aspx?registered=1");
                }
            }
        }
    }
}
