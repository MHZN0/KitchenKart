using System;
using System.Configuration;
using System.Data.SqlClient;

namespace KitchenKart.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string cs
        {
            get
            {
                var conn = ConfigurationManager.ConnectionStrings["KitchenKartDB"];
                if (conn == null)
                    throw new Exception("Connection string 'KitchenKartDB' not found in Web.config.");
                return conn.ConnectionString;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsAdminLoggedIn())
            {
                Response.Redirect("~/Guest/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (lblAdminName != null)
                {
                    lblAdminName.Text = Session["FullName"] != null ? Session["FullName"].ToString() : "Admin";
                }

                LoadPageData();
            }
        }

        private bool IsAdminLoggedIn()
        {
            if (Session["UserID"] == null || Session["Role"] == null)
                return false;

            return Session["Role"].ToString().Trim().Equals("admin", StringComparison.OrdinalIgnoreCase);
        }

        protected void LoadPageData()
        {
            LoadAdminInfo();
            LoadDashboardStats();
            LoadTopNotificationDot();
        }

        private void LoadAdminInfo()
        {
            string fullName = Session["FullName"] != null ? Session["FullName"].ToString() : "Admin";
            lblAdminName.Text = fullName;
            lblWelcomeName.Text = fullName;
        }

        private void LoadTopNotificationDot()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT COUNT(*) FROM Notifications WHERE IsRead = 0";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        int count = Convert.ToInt32(cmd.ExecuteScalar());
                        pnlTopNotifDot.Visible = count > 0;
                    }
                }
            }
            catch
            {
                pnlTopNotifDot.Visible = false;
            }
        }

        private void LoadDashboardStats()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    lblTotalUsers.Text = GetScalarValue(con, "SELECT COUNT(*) FROM Users");
                    lblTotalOrders.Text = GetScalarValue(con, "SELECT COUNT(*) FROM Orders");
                    lblPendingOrders.Text = GetScalarValue(con, "SELECT COUNT(*) FROM Orders WHERE Status = 'Pending'");
                    lblUnreadNotifications.Text = GetScalarValue(con, "SELECT COUNT(*) FROM Notifications WHERE IsRead = 0");

                    decimal totalRevenue = GetDecimalValue(con,
                        "SELECT ISNULL(SUM(TotalAmount), 0) FROM Orders WHERE Status IN ('Completed', 'Delivered', 'Paid')");

                    decimal avgOrderValue = GetDecimalValue(con,
                        "SELECT ISNULL(AVG(TotalAmount), 0) FROM Orders");

                    lblTotalRevenue.Text = totalRevenue.ToString("0.00");
                    lblAvgOrderValue.Text = avgOrderValue.ToString("0.00");
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading dashboard: " + ex.Message;
            }
        }

        private string GetScalarValue(SqlConnection con, string query)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                object result = cmd.ExecuteScalar();
                return result != null ? result.ToString() : "0";
            }
        }

        private decimal GetDecimalValue(SqlConnection con, string query)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                object result = cmd.ExecuteScalar();
                if (result == null || result == DBNull.Value)
                    return 0m;

                return Convert.ToDecimal(result);
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}