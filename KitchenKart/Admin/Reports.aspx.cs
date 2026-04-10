using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.Admin
{
    public partial class Reports : System.Web.UI.Page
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
                lblAdminName.Text = Session["FullName"] != null ? Session["FullName"].ToString() : "Admin";
                LoadReports();
                LoadTopNotificationDot();
            }
        }

        private bool IsAdminLoggedIn()
        {
            if (Session["UserID"] == null || Session["Role"] == null)
                return false;

            return Session["Role"].ToString().Trim().Equals("admin", StringComparison.OrdinalIgnoreCase);
        }

        private void LoadTopNotificationDot()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT COUNT(*) FROM Notifications WHERE IsRead = 0 AND UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));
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

        private void LoadReports()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    DateTime fromDate;
                    DateTime toDate;
                    bool hasFrom = DateTime.TryParse(txtFromDate.Text.Trim(), out fromDate);
                    bool hasTo = DateTime.TryParse(txtToDate.Text.Trim(), out toDate);

                    LoadSummaryCards(con, hasFrom, hasTo, fromDate, toDate);
                    LoadOrderStatusSummary(con, hasFrom, hasTo, fromDate, toDate);
                    LoadSystemSummary(con);
                    LoadTopProducts(con, hasFrom, hasTo, fromDate, toDate);
                    LoadRecentUsers(con, hasFrom, hasTo, fromDate, toDate);
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading reports: " + ex.Message;
            }
        }

        private void LoadSummaryCards(SqlConnection con, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            string revenueQuery = @"
                SELECT ISNULL(SUM(TotalAmount), 0)
                FROM Orders
                WHERE Status = 'Completed'";

            if (hasFrom)
                revenueQuery += " AND CreatedAt >= @FromDate";
            if (hasTo)
                revenueQuery += " AND CreatedAt < DATEADD(DAY, 1, @ToDate)";

            lblTotalRevenue.Text = GetDecimalValue(con, revenueQuery, hasFrom, hasTo, fromDate, toDate).ToString("0.00");

            lblTotalOrders.Text = GetIntValue(con,
                BuildDateFilteredQuery("SELECT COUNT(*) FROM Orders", "CreatedAt", hasFrom, hasTo),
                hasFrom, hasTo, fromDate, toDate).ToString();

            lblTotalUsers.Text = GetIntValue(con,
                BuildDateFilteredQuery("SELECT COUNT(*) FROM Users", "CreatedAt", hasFrom, hasTo),
                hasFrom, hasTo, fromDate, toDate).ToString();

            lblTotalProducts.Text = GetIntValue(con,
                BuildDateFilteredQuery("SELECT COUNT(*) FROM Products", "CreatedAt", hasFrom, hasTo),
                hasFrom, hasTo, fromDate, toDate).ToString();

            lblTotalNotifications.Text = GetIntValue(con,
                BuildDateFilteredQuery("SELECT COUNT(*) FROM Notifications", "CreatedAt", hasFrom, hasTo),
                hasFrom, hasTo, fromDate, toDate).ToString();
        }

        private void LoadOrderStatusSummary(SqlConnection con, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            lblPendingOrders.Text = GetStatusCount(con, "Pending", hasFrom, hasTo, fromDate, toDate).ToString();
            lblInProgressOrders.Text = GetStatusCount(con, "In Progress", hasFrom, hasTo, fromDate, toDate).ToString();
            lblCompletedOrders.Text = GetStatusCount(con, "Completed", hasFrom, hasTo, fromDate, toDate).ToString();
            lblCancelledOrders.Text = GetStatusCount(con, "Cancelled", hasFrom, hasTo, fromDate, toDate).ToString();
        }

        private void LoadSystemSummary(SqlConnection con)
        {
            lblActiveUsers.Text = GetIntValue(con,
                "SELECT COUNT(*) FROM Users WHERE Status = 'Active'",
                false, false, DateTime.MinValue, DateTime.MinValue).ToString();

            lblInactiveUsers.Text = GetIntValue(con,
                "SELECT COUNT(*) FROM Users WHERE Status IN ('Inactive','Suspended')",
                false, false, DateTime.MinValue, DateTime.MinValue).ToString();

            lblUnreadNotifications.Text = GetIntValue(con,
                "SELECT COUNT(*) FROM Notifications WHERE IsRead = 0",
                false, false, DateTime.MinValue, DateTime.MinValue).ToString();
        }

        private void LoadTopProducts(SqlConnection con, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            string query = @"
                SELECT TOP 5
                    p.Name AS ProductName,
                    SUM(oi.Quantity) AS TotalSold,
                    SUM(oi.Quantity * oi.Price) AS Revenue
                FROM OrderItems oi
                INNER JOIN Orders o ON oi.OrderID = o.OrderID
                INNER JOIN Products p ON oi.ProductID = p.ProductID
                WHERE o.Status = 'Completed'";

            if (hasFrom)
                query += " AND o.CreatedAt >= @FromDate";
            if (hasTo)
                query += " AND o.CreatedAt < DATEADD(DAY, 1, @ToDate)";

            query += @"
                GROUP BY p.Name
                ORDER BY SUM(oi.Quantity) DESC, SUM(oi.Quantity * oi.Price) DESC";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (hasFrom)
                    cmd.Parameters.AddWithValue("@FromDate", fromDate.Date);
                if (hasTo)
                    cmd.Parameters.AddWithValue("@ToDate", toDate.Date);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvTopProducts.DataSource = dt;
                    gvTopProducts.DataBind();
                    pnlNoTopProducts.Visible = dt.Rows.Count == 0;
                }
            }
        }

        private void LoadRecentUsers(SqlConnection con, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            string query = @"
                SELECT TOP 5 FullName, Email, CreatedAt
                FROM Users
                WHERE 1=1";

            if (hasFrom)
                query += " AND CreatedAt >= @FromDate";
            if (hasTo)
                query += " AND CreatedAt < DATEADD(DAY, 1, @ToDate)";

            query += " ORDER BY CreatedAt DESC";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (hasFrom)
                    cmd.Parameters.AddWithValue("@FromDate", fromDate.Date);
                if (hasTo)
                    cmd.Parameters.AddWithValue("@ToDate", toDate.Date);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvRecentUsers.DataSource = dt;
                    gvRecentUsers.DataBind();
                    pnlNoRecentUsers.Visible = dt.Rows.Count == 0;
                }
            }
        }

        private int GetStatusCount(SqlConnection con, string status, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            string query = "SELECT COUNT(*) FROM Orders WHERE Status = @Status";
            if (hasFrom)
                query += " AND CreatedAt >= @FromDate";
            if (hasTo)
                query += " AND CreatedAt < DATEADD(DAY, 1, @ToDate)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Status", status);
                if (hasFrom)
                    cmd.Parameters.AddWithValue("@FromDate", fromDate.Date);
                if (hasTo)
                    cmd.Parameters.AddWithValue("@ToDate", toDate.Date);

                object result = cmd.ExecuteScalar();
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }

        private string BuildDateFilteredQuery(string baseQuery, string dateColumn, bool hasFrom, bool hasTo)
        {
            string query = baseQuery + " WHERE 1=1";

            if (hasFrom)
                query += " AND " + dateColumn + " >= @FromDate";

            if (hasTo)
                query += " AND " + dateColumn + " < DATEADD(DAY, 1, @ToDate)";

            return query;
        }

        private int GetIntValue(SqlConnection con, string query, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (hasFrom)
                    cmd.Parameters.AddWithValue("@FromDate", fromDate.Date);
                if (hasTo)
                    cmd.Parameters.AddWithValue("@ToDate", toDate.Date);

                object result = cmd.ExecuteScalar();
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }

        private decimal GetDecimalValue(SqlConnection con, string query, bool hasFrom, bool hasTo, DateTime fromDate, DateTime toDate)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (hasFrom)
                    cmd.Parameters.AddWithValue("@FromDate", fromDate.Date);
                if (hasTo)
                    cmd.Parameters.AddWithValue("@ToDate", toDate.Date);

                object result = cmd.ExecuteScalar();
                return result != null ? Convert.ToDecimal(result) : 0m;
            }
        }

        protected void btnApplyFilter_Click(object sender, EventArgs e)
        {
            LoadReports();
        }

        protected void btnClearFilter_Click(object sender, EventArgs e)
        {
            txtFromDate.Text = "";
            txtToDate.Text = "";
            LoadReports();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}