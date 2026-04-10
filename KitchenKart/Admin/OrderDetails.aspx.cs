using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.Admin
{
    public partial class OrderDetails : System.Web.UI.Page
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

        private int OrderID
        {
            get
            {
                if (ViewState["OrderID"] != null)
                    return Convert.ToInt32(ViewState["OrderID"]);
                return 0;
            }
            set
            {
                ViewState["OrderID"] = value;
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
            if (!int.TryParse(Request.QueryString["OrderID"], out int orderId))
            {
                Response.Redirect("Orders.aspx");
                return;
            }

            OrderID = orderId;
            LoadOrderDetails();
            LoadOrderItems();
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

        private void LoadOrderDetails()
        {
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
                            o.ShippingAddress,
                            o.PaymentMethod,
                            o.PaymentStatus,
                            u.UserID,
                            u.FullName,
                            u.Email,
                            u.PhoneNumber
                        FROM Orders o
                        INNER JOIN Users u ON o.UserID = u.UserID
                        WHERE o.OrderID = @OrderID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@OrderID", OrderID);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string status = reader["Status"] != DBNull.Value ? reader["Status"].ToString() : "Pending";
                                string fullName = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "Unknown Customer";
                                string email = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "-";
                                string phone = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "-";
                                string address = reader["ShippingAddress"] != DBNull.Value ? reader["ShippingAddress"].ToString() : "No shipping address available.";
                                string paymentMethod = reader["PaymentMethod"] != DBNull.Value ? reader["PaymentMethod"].ToString() : "N/A";
                                string paymentStatus = reader["PaymentStatus"] != DBNull.Value ? reader["PaymentStatus"].ToString() : "N/A";
                                decimal total = reader["TotalAmount"] != DBNull.Value ? Convert.ToDecimal(reader["TotalAmount"]) : 0m;
                                DateTime createdAt = reader["CreatedAt"] != DBNull.Value ? Convert.ToDateTime(reader["CreatedAt"]) : DateTime.Now;

                                lblBreadcrumbOrderID.Text = OrderID.ToString();
                                lblOrderID.Text = OrderID.ToString();
                                lblPlacedOn.Text = createdAt.ToString("dd MMM yyyy, hh:mm tt");

                                lblCustomerName.Text = fullName;
                                lblCustomerEmail.Text = email;
                                lblCustomerPhone.Text = phone;
                                lblCustomerInitials.Text = GetInitials(fullName);

                                lblShippingAddress.Text = address;
                                lblPaymentMethod.Text = paymentMethod;
                                lblPaymentDetail.Text = paymentMethod == "N/A" ? "No payment information" : "Payment method recorded";
                                lblPaymentStatus.Text = paymentStatus;

                                lblTotal.Text = total.ToString("0.00");

                                decimal subtotal = GetOrderSubtotal();
                                decimal shipping = 0m;
                                decimal tax = total - subtotal - shipping;
                                if (tax < 0) tax = 0m;

                                lblSubtotal.Text = subtotal.ToString("0.00");
                                lblShipping.Text = shipping.ToString("0.00");
                                lblTax.Text = tax.ToString("0.00");

                                if (ddlStatus.Items.FindByValue(status) != null)
                                {
                                    ddlStatus.SelectedValue = status;
                                }

                                SetStatusBadge(status);
                            }
                            else
                            {
                                Response.Redirect("Orders.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading order details: " + ex.Message;
            }
        }

        private void LoadOrderItems()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT 
                            oi.ProductID,
                            oi.Quantity,
                            oi.Price,
                            (oi.Quantity * oi.Price) AS Subtotal,
                            p.Name AS ProductName,
                            p.ImageURL
                        FROM OrderItems oi
                        LEFT JOIN Products p ON oi.ProductID = p.ProductID
                        WHERE oi.OrderID = @OrderID
                        ORDER BY oi.OrderItemID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@OrderID", OrderID);

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptOrderItems.DataSource = dt;
                            rptOrderItems.DataBind();

                            pnlNoItems.Visible = dt.Rows.Count == 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading order items: " + ex.Message;
            }
        }

        private decimal GetOrderSubtotal()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT ISNULL(SUM(Quantity * Price), 0) FROM OrderItems WHERE OrderID = @OrderID";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", OrderID);
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    return result != null ? Convert.ToDecimal(result) : 0m;
                }
            }
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            try
            {
                string newStatus = ddlStatus.SelectedValue;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    int userId = 0;
                    string currentStatus = "";

                    string getOrderQuery = "SELECT UserID, Status FROM Orders WHERE OrderID = @OrderID";
                    using (SqlCommand getCmd = new SqlCommand(getOrderQuery, con))
                    {
                        getCmd.Parameters.AddWithValue("@OrderID", OrderID);
                        using (SqlDataReader reader = getCmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                userId = Convert.ToInt32(reader["UserID"]);
                                currentStatus = reader["Status"].ToString();
                            }
                        }
                    }

                    if (string.IsNullOrWhiteSpace(currentStatus))
                    {
                        lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                        lblMsg.Text = "Order not found.";
                        return;
                    }

                    if (currentStatus.Equals(newStatus, StringComparison.OrdinalIgnoreCase))
                    {
                        lblMsg.CssClass = "block mb-6 text-sm font-medium text-amber-600";
                        lblMsg.Text = "Order is already in that status.";
                        return;
                    }

                    string updateQuery = "UPDATE Orders SET Status = @Status WHERE OrderID = @OrderID";
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@OrderID", OrderID);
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
                        notifyCmd.Parameters.AddWithValue("@Message", "Your order #" + OrderID + " status has been updated to " + newStatus + ".");
                        notifyCmd.Parameters.AddWithValue("@Type", "Order");
                        notifyCmd.ExecuteNonQuery();
                    }
                }

                SetStatusBadge(newStatus);
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "Order status updated successfully.";
                LoadOrderDetails();
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating order status: " + ex.Message;
            }
        }

        protected void btnCancelOrder_Click(object sender, EventArgs e)
        {
            ddlStatus.SelectedValue = "Cancelled";
            btnUpdateStatus_Click(sender, e);
        }

        private void SetStatusBadge(string status)
        {
            lblStatusBadge.Text = status;

            switch (status.Trim().ToLower())
            {
                case "pending":
                    lblStatusBadge.CssClass = "px-4 py-2 rounded-full bg-yellow-100 text-yellow-700 text-xs font-bold tracking-wider uppercase";
                    break;
                case "in progress":
                    lblStatusBadge.CssClass = "px-4 py-2 rounded-full bg-blue-100 text-blue-700 text-xs font-bold tracking-wider uppercase";
                    break;
                case "completed":
                    lblStatusBadge.CssClass = "px-4 py-2 rounded-full bg-green-100 text-green-700 text-xs font-bold tracking-wider uppercase";
                    break;
                case "cancelled":
                    lblStatusBadge.CssClass = "px-4 py-2 rounded-full bg-red-100 text-red-700 text-xs font-bold tracking-wider uppercase";
                    break;
                default:
                    lblStatusBadge.CssClass = "px-4 py-2 rounded-full bg-slate-100 text-slate-700 text-xs font-bold tracking-wider uppercase";
                    break;
            }

            if (lblPaymentStatus.Text.Trim().ToLower() == "paid")
            {
                lblPaymentStatus.CssClass = "font-bold uppercase text-green-600";
            }
            else
            {
                lblPaymentStatus.CssClass = "font-bold uppercase text-slate-600";
            }
        }

        private string GetInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName))
                return "NA";

            string[] parts = fullName.Trim().Split(' ');
            if (parts.Length == 1)
                return parts[0].Substring(0, 1).ToUpper();

            return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}