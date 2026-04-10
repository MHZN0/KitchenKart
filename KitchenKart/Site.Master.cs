using System;
using System.Configuration;
using System.Data.SqlClient;

namespace KitchenKart
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetupNavbar();
            }
        }

        private void SetupNavbar()
        {
            bool isLoggedIn = Session["UserID"] != null && Session["Role"] != null;

            lnkCart.NavigateUrl = ResolveUrl(isLoggedIn
                ? "~/User/ShoppingCart.aspx"
                : "~/Guest/Login.aspx");

            if (isLoggedIn)
            {
                string fullName = Session["FullName"] != null
                    ? Session["FullName"].ToString()
                    : "User";

                string role = Session["Role"].ToString().Trim().ToLower();

                // Desktop panels
                pnlGuestLinks.Visible = false;
                pnlUserLinks.Visible = true;

                // Mobile panels
                pnlGuestLinksMobile.Visible = false;
                pnlUserLinksMobile.Visible = true;

                // User name
                lblUserName.Text = "Hi, " + fullName;
                lblUserNameMobile.Text = "Hi, " + fullName;

                switch (role)
                {
                    case "admin":
                        lnkDashboard.Text = "My Account";
                        lnkDashboard.NavigateUrl = ResolveUrl("~/Admin/Dashboard.aspx");

                        lnkDashboardMobile.Text = "My Account";
                        lnkDashboardMobile.NavigateUrl = ResolveUrl("~/Admin/Dashboard.aspx");
                        break;

                    case "customer":
                        lnkDashboard.Text = "My Account";
                        lnkDashboard.NavigateUrl = ResolveUrl("~/User/Profile.aspx");

                        lnkDashboardMobile.Text = "My Account";
                        lnkDashboardMobile.NavigateUrl = ResolveUrl("~/User/Profile.aspx");
                        break;

                    case "guest":
                        lnkDashboard.Text = "My Account";
                        lnkDashboard.NavigateUrl = ResolveUrl("~/Guest/Home.aspx");

                        lnkDashboardMobile.Text = "My Account";
                        lnkDashboardMobile.NavigateUrl = ResolveUrl("~/Guest/Home.aspx");
                        break;

                    default:
                        lnkDashboard.Text = "My Account";
                        lnkDashboard.NavigateUrl = ResolveUrl("~/User/Profile.aspx");

                        lnkDashboardMobile.Text = "My Account";
                        lnkDashboardMobile.NavigateUrl = ResolveUrl("~/User/Profile.aspx");
                        break;
                }

                lnkNotifications.NavigateUrl = ResolveUrl("~/User/Notification.aspx");
                lnkNotificationsMobile.NavigateUrl = ResolveUrl("~/User/Notification.aspx");

                LoadNotificationCount();
            }
            else
            {
                // Desktop panels
                pnlGuestLinks.Visible = true;
                pnlUserLinks.Visible = false;

                // Mobile panels
                pnlGuestLinksMobile.Visible = true;
                pnlUserLinksMobile.Visible = false;
            }
        }

        private void LoadNotificationCount()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                using (SqlConnection con = new SqlConnection(
                    ConfigurationManager.ConnectionStrings["KitchenKartDB"].ConnectionString))
                {
                    string query = "SELECT COUNT(*) FROM Notifications WHERE UserID = @UserID AND IsRead = 0";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);

                        con.Open();
                        int count = Convert.ToInt32(cmd.ExecuteScalar());

                        if (count > 0)
                        {
                            lblNotificationCount.Text = count.ToString();
                            lblNotificationCount.Visible = true;

                            // Optional for mobile text
                            lnkNotificationsMobile.Text = "Notifications (" + count + ")";
                        }
                        else
                        {
                            lblNotificationCount.Visible = false;
                            lnkNotificationsMobile.Text = "Notifications";
                        }
                    }
                }
            }
            catch
            {
                lblNotificationCount.Visible = false;
                lnkNotificationsMobile.Text = "Notifications";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect(ResolveUrl("~/Guest/Login.aspx"));
        }
    }
}