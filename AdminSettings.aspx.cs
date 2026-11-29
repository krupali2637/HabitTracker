using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HabitTracker
{
    public partial class AdminSettings : Page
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
                BindCategories();
                LoadSystemSettings();
            }
        }

        private void BindCategories()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT Id, Categoryname FROM Categories ORDER BY Id", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptCategories.DataSource = dt;
                rptCategories.DataBind();
            }
        }

        private void LoadSystemSettings()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT TOP 1 * FROM SystemSettings", con);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtSiteName.Text = dr["Sitename"].ToString();
                    txtMaxHabits.Text = dr["Maxhabitsperuser"].ToString();
                    txtDefaultReminder.Text = dr["Defaultremindertime"].ToString();
                    chkAllowReg.Checked = dr["Allowregistration"] != DBNull.Value && Convert.ToBoolean(dr["Allowregistration"]);
                    chkEmailNotifs.Checked = dr["Emailnotifsenabled"] != DBNull.Value && Convert.ToBoolean(dr["Emailnotifsenabled"]);
                    chkMaintMode.Checked = dr["Maintenancemode"] != DBNull.Value && Convert.ToBoolean(dr["Maintenancemode"]);
                    chkAllowReset.Checked = dr["Allowpasswordreset"] != DBNull.Value && Convert.ToBoolean(dr["Allowpasswordreset"]);
                }
            }
        }

        protected void btnAddCat_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("INSERT INTO Categories (Categoryname, Colorcode) VALUES (@Categoryname, '#2563eb')", con);
                    cmd.Parameters.AddWithValue("@Categoryname", txtNewCat.Text.Trim());
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblSuccess.Visible = true;
                lblSuccess.Text = "New category '" + txtNewCat.Text.Trim() + "' added successfully!";
                txtNewCat.Text = "";
                BindCategories();
            }
        }

        protected void btnUpdateCat_Click(object sender, EventArgs e)
        {
            if (Page.IsValid && !string.IsNullOrEmpty(hfEditCatId.Value))
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE Categories SET Categoryname = @Categoryname WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Categoryname", txtEditCategoryName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(hfEditCatId.Value));
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblSuccess.Visible = true;
                lblSuccess.Text = "Category updated successfully!";
                BindCategories();
            }
        }

        protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteCat")
            {
                int catId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Categories WHERE Id = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", catId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblSuccess.Visible = true;
                lblSuccess.Text = "Category deleted successfully!";
                BindCategories();
            }
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    int count = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM SystemSettings", con).ExecuteScalar());
                    SqlCommand cmd;
                    if (count > 0)
                    {
                        cmd = new SqlCommand(@"UPDATE SystemSettings 
                                               SET Sitename = @Sitename, Maxhabitsperuser = @MaxHabits, Defaultremindertime = @DefRem, 
                                                   Allowregistration = @AllowReg, Emailnotifsenabled = @EmailNotif, 
                                                   Maintenancemode = @MaintMode, Allowpasswordreset = @AllowReset, Lastupdated = GETDATE()", con);
                    }
                    else
                    {
                        cmd = new SqlCommand(@"INSERT INTO SystemSettings (Sitename, Maxhabitsperuser, Defaultremindertime, Allowregistration, Emailnotifsenabled, Maintenancemode, Allowpasswordreset, Lastupdated)
                                               VALUES (@Sitename, @MaxHabits, @DefRem, @AllowReg, @EmailNotif, @MaintMode, @AllowReset, GETDATE())", con);
                    }

                    cmd.Parameters.AddWithValue("@Sitename", txtSiteName.Text.Trim());
                    cmd.Parameters.AddWithValue("@MaxHabits", Convert.ToInt32(txtMaxHabits.Text.Trim()));
                    cmd.Parameters.AddWithValue("@DefRem", txtDefaultReminder.Text.Trim());
                    cmd.Parameters.AddWithValue("@AllowReg", chkAllowReg.Checked);
                    cmd.Parameters.AddWithValue("@EmailNotif", chkEmailNotifs.Checked);
                    cmd.Parameters.AddWithValue("@MaintMode", chkMaintMode.Checked);
                    cmd.Parameters.AddWithValue("@AllowReset", chkAllowReset.Checked);
                    cmd.ExecuteNonQuery();
                }

                lblSuccess.Visible = true;
                lblSuccess.Text = "System settings updated successfully!";
            }
        }
    }
}
