using System;
using System.IO;
using System.Web.UI;

namespace HabitTracker
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null)
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            lblAdminNavDate.Text = DateTime.Now.ToString("dddd, MMMM dd, yyyy");

            string pageName = Path.GetFileName(Request.Url.AbsolutePath).ToLower();
            if (pageName == "admindashboard.aspx") navAdminDashboard.Attributes["class"] = "active";
            else if (pageName == "adminusers.aspx" || pageName == "adminadduser.aspx") navAdminUsers.Attributes["class"] = "active";
            else if (pageName == "adminhabits.aspx" || pageName == "adminedithabit.aspx") navAdminHabits.Attributes["class"] = "active";
            else if (pageName == "adminreports.aspx") navAdminReports.Attributes["class"] = "active";
            else if (pageName == "adminsettings.aspx") navAdminSettings.Attributes["class"] = "active";
            else if (pageName == "adminprofile.aspx") navAdminProfile.Attributes["class"] = "active";
        }
    }
}
