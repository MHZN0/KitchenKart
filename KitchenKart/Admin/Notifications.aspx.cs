using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace KitchenKart.Admin
{
    public partial class Notifications : System.Web.UI.Page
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
                lblAdminName.Text = Session["FullName"] != null ? Session["FullName"].ToString() : "Admin";
                CurrentFilter = "All";
                LoadNotifications();
                SetActiveTab();
            }
        }

        private bool IsAdminLoggedIn()
        {
            if (Session["UserID"] == null || Session["Role"] == null)
                return false;

            return Session["Role"].ToString().Trim().Equals("admin", StringComparison.OrdinalIgnoreCase);
        }

        private void LoadNotifications()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT NotificationID, UserID, Title, Message, Type, IsRead, CreatedAt
                        FROM Notifications
                        WHERE 1 = 1";

                    if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                    {
                        query += " AND (Title LIKE @Search OR Message LIKE @Search OR Type LIKE @Search OR CAST(UserID AS NVARCHAR(20)) LIKE @Search)";
                    }

                    if (CurrentFilter == "Unread")
                    {
                        query += " AND IsRead = 0";
                    }
                    else if (CurrentFilter == "Read")
                    {
                        query += " AND IsRead = 1";
                    }

                    query += " ORDER BY CreatedAt DESC, NotificationID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptNotifications.DataSource = dt;
                            rptNotifications.DataBind();
                            pnlNoNotifications.Visible = dt.Rows.Count == 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading notifications: " + ex.Message;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadNotifications();
            SetActiveTab();
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            CurrentFilter = "All";
            LoadNotifications();
            SetActiveTab();
        }

        protected void btnUnread_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Unread";
            LoadNotifications();
            SetActiveTab();
        }

        protected void btnArchived_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Read";
            LoadNotifications();
            SetActiveTab();
        }

        private void SetActiveTab()
        {
            string activeClass = "px-5 py-2 rounded-xl bg-blue-600 text-white font-semibold text-sm shadow-sm cursor-pointer";
            string inactiveClass = "px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer";

            btnAll.CssClass = inactiveClass;
            btnUnread.CssClass = inactiveClass;
            btnArchived.CssClass = inactiveClass;

            switch (CurrentFilter)
            {
                case "Unread":
                    btnUnread.CssClass = activeClass;
                    break;
                case "Read":
                    btnArchived.CssClass = activeClass;
                    break;
                default:
                    btnAll.CssClass = activeClass;
                    break;
            }
        }

        protected void btnMarkAllRead_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "UPDATE Notifications SET IsRead = 1 WHERE IsRead = 0";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "All notifications marked as read.";

                LoadNotifications();
                SetActiveTab();
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error marking notifications: " + ex.Message;
            }
        }

        protected void rptNotifications_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int notificationId;
            if (!int.TryParse(e.CommandArgument.ToString(), out notificationId))
                return;

            if (e.CommandName == "MarkRead")
            {
                MarkNotificationAsRead(notificationId);
            }
            else if (e.CommandName == "DeleteNotification")
            {
                DeleteNotification(notificationId);
            }

            LoadNotifications();
            SetActiveTab();
        }

        private void MarkNotificationAsRead(int notificationId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "UPDATE Notifications SET IsRead = 1 WHERE NotificationID = @NotificationID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "Notification marked as read.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating notification: " + ex.Message;
            }
        }

        private void DeleteNotification(int notificationId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "DELETE FROM Notifications WHERE NotificationID = @NotificationID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "Notification deleted successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error deleting notification: " + ex.Message;
            }
        }

        protected void btnToggleNewNotification_Click(object sender, EventArgs e)
        {
            pnlNewNotification.Visible = !pnlNewNotification.Visible;
        }

        protected void btnCancelNewNotification_Click(object sender, EventArgs e)
        {
            pnlNewNotification.Visible = false;
            ClearNotificationForm();
        }

        protected void btnCreateNotification_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string title = txtTitle.Text.Trim();
            string message = txtMessage.Text.Trim();
            string type = ddlType.SelectedValue;

            if (type != "System" && type != "Promotion")
            {
                lblMsg.Text = "Only System and Promotion notifications are allowed.";
                return;
            }

            if (string.IsNullOrWhiteSpace(title) || string.IsNullOrWhiteSpace(message))
            {
                lblMsg.Text = "Please fill in all fields.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        INSERT INTO Notifications (UserID, Title, Message, Type, IsRead, CreatedAt)
                        SELECT UserID, @Title, @Message, @Type, 0, GETDATE()
                        FROM Users
                        WHERE LOWER(Role) = 'customer' AND Status = 'Active'";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Title", title);
                        cmd.Parameters.AddWithValue("@Message", message);
                        cmd.Parameters.AddWithValue("@Type", type);

                        con.Open();
                        int count = cmd.ExecuteNonQuery();

                        lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                        lblMsg.Text = count > 0
                            ? "Notification sent to " + count + " customers successfully."
                            : "No active customers found.";
                    }
                }

                ClearNotificationForm();
                pnlNewNotification.Visible = false;
                LoadNotifications();
                SetActiveTab();
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error creating notification: " + ex.Message;
            }
        }

        private void ClearNotificationForm()
        {
            txtTitle.Text = "";
            txtMessage.Text = "";
            ddlType.SelectedIndex = 0;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}