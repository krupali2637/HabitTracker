using System;
using System.IO;
using System.Web.UI;

namespace HabitTracker
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            lblNavDate.Text = DateTime.Now.ToString("dddd, MMMM dd, yyyy");

            if (Session["Fullname"] != null)
            {
                string name = Session["Fullname"].ToString().Trim();
                string[] parts = name.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (parts.Length >= 2)
                {
                    litUserInitials.Text = (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                }
                else if (parts.Length == 1 && parts[0].Length > 0)
                {
                    litUserInitials.Text = parts[0].Substring(0, Math.Min(2, parts[0].Length)).ToUpper();
                }
            }

            string pageName = Path.GetFileName(Request.Url.AbsolutePath).ToLower();
            if (pageName == "dashboard.aspx") navDashboard.Attributes["class"] = "active";
            else if (pageName == "myhabits.aspx" || pageName == "edithabit.aspx") navMyHabits.Attributes["class"] = "active";
            else if (pageName == "dailycheckin.aspx") navDailyCheckIn.Attributes["class"] = "active";
            else if (pageName == "progress.aspx") navProgress.Attributes["class"] = "active";
            else if (pageName == "goalsreminders.aspx") navGoals.Attributes["class"] = "active";
            else if (pageName == "reports.aspx") navReports.Attributes["class"] = "active";
            else if (pageName == "profile.aspx") navProfile.Attributes["class"] = "active";
        }
    }
}
