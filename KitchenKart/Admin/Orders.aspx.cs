using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KitchenKart.Admin
{
    public partial class Orders : System.Web.UI.Page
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

        private string CurrentFilter
        {
            get
            {
                return ViewState["CurrentFilter"] != null
                    ? ViewState["CurrentFilter"].ToString()
                    : "All";
            }
            set
            {
                ViewState["CurrentFilter"] = value;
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
            CurrentFilter = "All";
            LoadOrders();
            SetActiveTab();
            LoadTopNotificationDot();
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

        private void LoadOrders()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT 
                            o.OrderID,
                            o.TotalAmount,
                            o.Status,
                            o.CreatedAt,
                            u.FullName
                        FROM Orders o
                        INNER JOIN Users u ON o.UserID = u.UserID
                        WHERE 1=1";

                    if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                    {
                        query += " AND (CAST(o.OrderID AS NVARCHAR) LIKE @Search OR u.FullName LIKE @Search)";
                    }

                    if (CurrentFilter != "All")
                    {
                        query += " AND o.Status = @Status";
                    }

                    query += " ORDER BY o.OrderID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
                        }

                        if (CurrentFilter != "All")
                        {
                            cmd.Parameters.AddWithValue("@Status", CurrentFilter);
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            gvOrders.DataSource = dt;
                            gvOrders.DataBind();

                            pnlNoOrders.Visible = dt.Rows.Count == 0;
                            lblFooterCount.Text = "Showing " + dt.Rows.Count + " order(s)";
                            lblOrderCountTop.Text = dt.Rows.Count + " orders";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading orders: " + ex.Message;
            }
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStatus")
            {
                int rowIndex = ((GridViewRow)((Control)e.CommandSource).NamingContainer).RowIndex;
                GridViewRow row = gvOrders.Rows[rowIndex];
                DropDownList ddlStatus = (DropDownList)row.FindControl("ddlStatus");

                int orderId = Convert.ToInt32(e.CommandArgument);
                string newStatus = ddlStatus.SelectedValue;

                UpdateOrderStatus(orderId, newStatus);
                LoadOrders();
            }
            else if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("OrderDetails.aspx?OrderID=" + e.CommandArgument);
            }
        }

        private void UpdateOrderStatus(int orderId, string newStatus)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    int userId = 0;
                    string currentStatus = "";

                    string getOrderQuery = "SELECT UserID, Status FROM Orders WHERE OrderID = @OrderID";
                    using (SqlCommand getCmd = new SqlCommand(getOrderQuery, con))
                    {
                        getCmd.Parameters.AddWithValue("@OrderID", orderId);
                        using (SqlDataReader reader = getCmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                userId = Convert.ToInt32(reader["UserID"]);
                                currentStatus = reader["Status"].ToString();
                            }
                            else
                            {
                                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                                lblMsg.Text = "Order not found.";
                                return;
                            }
                        }
                    }

                    if (currentStatus.Equals(newStatus, StringComparison.OrdinalIgnoreCase))
                    {
                        lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-amber-600";
                        lblMsg.Text = "Order is already in that status.";
                        return;
                    }

                    string updateQuery = "UPDATE Orders SET Status = @Status WHERE OrderID = @OrderID";
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                    }

                    string notificationQuery = @"
                        INSERT INTO Notifications
                        (UserID, Title, Message, Type, IsRead, CreatedAt)
                        VALUES
                        (@UserID, @Title, @Message, @Type, 0, GETDATE())";

                    using (SqlCommand notifyCmd = new SqlCommand(notificationQuery, con))
                    {
                        notifyCmd.Parameters.AddWithValue("@UserID", userId);
                        notifyCmd.Parameters.AddWithValue("@Title", "Order Status Updated");
                        notifyCmd.Parameters.AddWithValue("@Message", "Your order #" + orderId + " status has been updated to " + newStatus + ".");
                        notifyCmd.Parameters.AddWithValue("@Type", "Order");
                        notifyCmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-green-600";
                lblMsg.Text = "Order status updated successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating order status: " + ex.Message;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadOrders();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadOrders();
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            CurrentFilter = "All";
            LoadOrders();
            SetActiveTab();
        }

        protected void btnPending_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Pending";
            LoadOrders();
            SetActiveTab();
        }

        protected void btnInProgress_Click(object sender, EventArgs e)
        {
            CurrentFilter = "In Progress";
            LoadOrders();
            SetActiveTab();
        }

        protected void btnCompleted_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Completed";
            LoadOrders();
            SetActiveTab();
        }

        protected void btnCancelled_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Cancelled";
            LoadOrders();
            SetActiveTab();
        }

        private void SetActiveTab()
        {
            string activeClass = "px-5 py-2 rounded-xl bg-blue-600 text-white font-semibold text-sm shadow-sm cursor-pointer";
            string inactiveClass = "px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer";

            btnAll.CssClass = inactiveClass;
            btnPending.CssClass = inactiveClass;
            btnInProgress.CssClass = inactiveClass;
            btnCompleted.CssClass = inactiveClass;
            btnCancelled.CssClass = inactiveClass;

            switch (CurrentFilter)
            {
                case "Pending":
                    btnPending.CssClass = activeClass;
                    break;
                case "In Progress":
                    btnInProgress.CssClass = activeClass;
                    break;
                case "Completed":
                    btnCompleted.CssClass = activeClass;
                    break;
                case "Cancelled":
                    btnCancelled.CssClass = activeClass;
                    break;
                default:
                    btnAll.CssClass = activeClass;
                    break;
            }
        }

        protected string GetInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName))
                return "NA";

            string[] parts = fullName.Trim().Split(' ');
            if (parts.Length == 1)
                return parts[0].Substring(0, 1).ToUpper();

            return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
        }

        protected string GetStatusBadgeClass(string status)
        {
            switch (status.Trim().ToLower())
            {
                case "pending":
                    return "inline-flex items-center px-3 py-1 rounded-full bg-yellow-100 text-yellow-700 text-xs font-semibold";
                case "in progress":
                    return "inline-flex items-center px-3 py-1 rounded-full bg-blue-100 text-blue-700 text-xs font-semibold";
                case "completed":
                    return "inline-flex items-center px-3 py-1 rounded-full bg-green-100 text-green-700 text-xs font-semibold";
                case "cancelled":
                    return "inline-flex items-center px-3 py-1 rounded-full bg-red-100 text-red-700 text-xs font-semibold";
                default:
                    return "inline-flex items-center px-3 py-1 rounded-full bg-slate-100 text-slate-700 text-xs font-semibold";
            }
        }

        protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();
                DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlStatus");

                if (ddlStatus != null && ddlStatus.Items.FindByValue(status) != null)
                {
                    ddlStatus.SelectedValue = status;
                }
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