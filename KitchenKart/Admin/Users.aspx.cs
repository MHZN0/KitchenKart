using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KitchenKart.Admin
{
    public partial class Users : System.Web.UI.Page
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
            LoadUsers();
            SetActiveTab();
            LoadTopNotificationDot();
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

        private void LoadUsers()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT UserID, FullName, Email, Role, Status
                        FROM Users
                        WHERE 1=1";

                    string searchText = txtSearch.Text.Trim();

                    if (!string.IsNullOrWhiteSpace(searchText))
                    {
                        query += " AND (FullName LIKE @Search OR Email LIKE @Search OR Role LIKE @Search)";
                    }

                    if (CurrentFilter != "All")
                    {
                        query += " AND LOWER(Role) = @RoleFilter";
                    }

                    query += " ORDER BY UserID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrWhiteSpace(searchText))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + searchText + "%");
                        }

                        if (CurrentFilter != "All")
                        {
                            cmd.Parameters.AddWithValue("@RoleFilter", CurrentFilter.ToLower());
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            gvUsers.DataSource = dt;
                            gvUsers.DataBind();

                            pnlNoUsers.Visible = dt.Rows.Count == 0;
                            lblFooterCount.Text = "Showing " + dt.Rows.Count + " user(s)";
                            lblUserCountTop.Text = dt.Rows.Count + " users";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading users: " + ex.Message;
            }
        }

        protected void gvUsers_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string role = Convert.ToString(DataBinder.Eval(e.Row.DataItem, "Role")).Trim().ToLower();
                string status = Convert.ToString(DataBinder.Eval(e.Row.DataItem, "Status")).Trim();

                DropDownList ddlRole = (DropDownList)e.Row.FindControl("ddlRole");
                DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlStatus");

                if (ddlRole != null)
                {
                    if (role == "admin")
                        ddlRole.SelectedValue = "admin";
                    else
                        ddlRole.SelectedValue = "customer";
                }

                if (ddlStatus != null)
                {
                    if (ddlStatus.Items.FindByValue(status) != null)
                    {
                        ddlStatus.SelectedValue = status;
                    }
                    else
                    {
                        ddlStatus.SelectedValue = "Active";
                    }
                }
            }
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "UpdateUser")
            {
                int rowIndex = ((GridViewRow)((Control)e.CommandSource).NamingContainer).RowIndex;
                GridViewRow row = gvUsers.Rows[rowIndex];

                DropDownList ddlRole = (DropDownList)row.FindControl("ddlRole");
                DropDownList ddlStatus = (DropDownList)row.FindControl("ddlStatus");

                int userId = Convert.ToInt32(e.CommandArgument);
                string newRole = ddlRole.SelectedValue;
                string newStatus = ddlStatus.SelectedValue;

                UpdateUser(userId, newRole, newStatus);
                LoadUsers();
            }
            else if (e.CommandName == "DeleteUser")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                DeleteUser(userId);
                LoadUsers();
            }
            else if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("UserDetails.aspx?UserID=" + e.CommandArgument);
            }
        }

        private void UpdateUser(int userId, string role, string status)
        {
            try
            {
                if (Session["UserID"] != null && userId == Convert.ToInt32(Session["UserID"]) && status.Trim().ToLower() != "active")
                {
                    lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                    lblMsg.Text = "You cannot deactivate or suspend your own admin account.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "UPDATE Users SET Role = @Role, Status = @Status WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Role", role);
                        cmd.Parameters.AddWithValue("@Status", status);
                        cmd.Parameters.AddWithValue("@UserID", userId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-green-600";
                lblMsg.Text = "User updated successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating user: " + ex.Message;
            }
        }

        private void DeleteUser(int userId)
        {
            try
            {
                if (Session["UserID"] != null && userId == Convert.ToInt32(Session["UserID"]))
                {
                    lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                    lblMsg.Text = "You cannot delete your own admin account.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string deleteNotifications = "DELETE FROM Notifications WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteNotifications, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteReviews = "DELETE FROM Reviews WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteReviews, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deletePaymentMethods = "DELETE FROM PaymentMethods WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deletePaymentMethods, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteAddresses = "DELETE FROM Addresses WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteAddresses, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deletePasswordResets = "DELETE FROM PasswordResets WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deletePasswordResets, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteCarts = "DELETE FROM Carts WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteCarts, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteOrders = "DELETE FROM Orders WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteOrders, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteUser = "DELETE FROM Users WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteUser, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-green-600";
                lblMsg.Text = "User deleted successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error deleting user: " + ex.Message;
            }
        }

        protected void btnCreateAdmin_Click(object sender, EventArgs e)
        {
            lblAdminPopupMsg.CssClass = "block text-sm font-medium text-red-600 break-words";
            lblAdminPopupMsg.Text = "";

            string fullName = txtAdminFullName.Text.Trim();
            string email = txtAdminEmail.Text.Trim().ToLower();
            string password = txtAdminPassword.Text.Trim();
            string confirmPassword = txtAdminConfirmPassword.Text.Trim();
            string status = ddlNewAdminStatus.SelectedValue;

            if (string.IsNullOrWhiteSpace(fullName) ||
                string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password) ||
                string.IsNullOrWhiteSpace(confirmPassword))
            {
                lblAdminPopupMsg.Text = "Please fill in all fields.";
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenAddAdmin", "openAddAdminModal();", true);
                return;
            }

            if (!email.Contains("@") || !email.Contains("."))
            {
                lblAdminPopupMsg.Text = "Please enter a valid email address.";
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenAddAdmin", "openAddAdminModal();", true);
                return;
            }

            if (password.Length < 6)
            {
                lblAdminPopupMsg.Text = "Password must be at least 6 characters long.";
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenAddAdmin", "openAddAdminModal();", true);
                return;
            }

            if (!string.Equals(password, confirmPassword, StringComparison.Ordinal))
            {
                lblAdminPopupMsg.Text = "Password and confirm password do not match.";
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenAddAdmin", "openAddAdminModal();", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email);
                        int exists = Convert.ToInt32(checkCmd.ExecuteScalar());

                        if (exists > 0)
                        {
                            lblAdminPopupMsg.Text = "An account with this email already exists.";
                            ScriptManager.RegisterStartupScript(this, GetType(), "reopenAddAdmin", "openAddAdminModal();", true);
                            return;
                        }
                    }

                    string query = @"
                        INSERT INTO Users (FullName, Email, PasswordHash, Role, Status, CreatedAt)
                        VALUES (@FullName, @Email, @PasswordHash, @Role, @Status, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@PasswordHash", HashPassword(password));
                        cmd.Parameters.AddWithValue("@Role", "admin");
                        cmd.Parameters.AddWithValue("@Status", status);

                        cmd.ExecuteNonQuery();
                    }
                }

                ClearAddAdminForm();
                LoadUsers();
                SetActiveTab();
                LoadTopNotificationDot();

                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-green-600";
                lblMsg.Text = "Admin account created successfully.";

                ScriptManager.RegisterStartupScript(this, GetType(), "showSuccessAdmin", "closeAddAdminModal(); openSuccessAdminModal();", true);
            }
            catch (Exception ex)
            {
                lblAdminPopupMsg.Text = "Error creating admin: " + ex.Message;
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenAddAdmin", "openAddAdminModal();", true);
            }
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(password);
                byte[] hashBytes = sha256.ComputeHash(bytes);
                StringBuilder builder = new StringBuilder();

                foreach (byte b in hashBytes)
                {
                    builder.Append(b.ToString("x2"));
                }

                return builder.ToString();
            }
        }

        private void ClearAddAdminForm()
        {
            txtAdminFullName.Text = "";
            txtAdminEmail.Text = "";
            txtAdminPassword.Text = "";
            txtAdminConfirmPassword.Text = "";
            ddlNewAdminStatus.SelectedValue = "Active";
            lblAdminPopupMsg.Text = "";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadUsers();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadUsers();
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            CurrentFilter = "All";
            LoadUsers();
            SetActiveTab();
        }

        protected void btnCustomers_Click(object sender, EventArgs e)
        {
            CurrentFilter = "customer";
            LoadUsers();
            SetActiveTab();
        }

        protected void btnAdmins_Click(object sender, EventArgs e)
        {
            CurrentFilter = "admin";
            LoadUsers();
            SetActiveTab();
        }

        private void SetActiveTab()
        {
            string activeClass = "px-7 py-3 rounded-2xl bg-blue-600 text-white font-semibold cursor-pointer";
            string inactiveClass = "px-7 py-3 rounded-2xl bg-white border border-slate-200 text-slate-700 font-semibold hover:bg-slate-50 cursor-pointer";

            btnAll.CssClass = inactiveClass;
            btnCustomers.CssClass = inactiveClass;
            btnAdmins.CssClass = inactiveClass;

            switch (CurrentFilter)
            {
                case "customer":
                    btnCustomers.CssClass = activeClass;
                    break;
                case "admin":
                    btnAdmins.CssClass = activeClass;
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

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}