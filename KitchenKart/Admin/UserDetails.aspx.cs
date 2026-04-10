using System;
using System.Configuration;
using System.Data.SqlClient;

namespace KitchenKart.Admin
{
    public partial class UserDetails : System.Web.UI.Page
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

        private int TargetUserID
        {
            get
            {
                if (ViewState["TargetUserID"] != null)
                    return Convert.ToInt32(ViewState["TargetUserID"]);
                return 0;
            }
            set
            {
                ViewState["TargetUserID"] = value;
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
            if (!int.TryParse(Request.QueryString["UserID"], out int userId))
            {
                Response.Redirect("Users.aspx");
                return;
            }

            TargetUserID = userId;
            LoadUserDetails();
            LoadUserStats();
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

        private void LoadUserDetails()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT 
                            UserID,
                            FullName,
                            Email,
                            Role,
                            Status,
                            PhoneNumber,
                            DateOfBirth,
                            CreatedAt
                        FROM Users
                        WHERE UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string fullName = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "Unknown";
                                string email = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "-";
                                string role = reader["Role"] != DBNull.Value ? reader["Role"].ToString() : "-";
                                string status = reader["Status"] != DBNull.Value ? reader["Status"].ToString() : "-";
                                string phone = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "Not set";
                                string dob = reader["DateOfBirth"] != DBNull.Value ? Convert.ToDateTime(reader["DateOfBirth"]).ToString("dd MMM yyyy") : "Not set";
                                string createdAt = reader["CreatedAt"] != DBNull.Value ? Convert.ToDateTime(reader["CreatedAt"]).ToString("dd MMM yyyy") : "-";

                                lblFullName.Text = fullName;
                                lblEmail.Text = email;
                                lblDetailFullName.Text = fullName;
                                lblDetailEmail.Text = email;
                                lblPhoneNumber.Text = phone;
                                lblDateOfBirth.Text = dob;
                                lblCreatedAt.Text = createdAt;

                                lblInitials.Text = GetInitials(fullName);
                                lblCurrentRole.Text = role;
                                lblCurrentStatus.Text = status;

                                if (ddlRole.Items.FindByValue(role.Trim().ToLower()) != null)
                                {
                                    ddlRole.SelectedValue = role.Trim().ToLower();
                                }

                                if (ddlStatus.Items.FindByValue(status) != null)
                                {
                                    ddlStatus.SelectedValue = status;
                                }
                            }
                            else
                            {
                                Response.Redirect("Users.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading user details: " + ex.Message;
            }
        }

        private void LoadUserStats()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    lblTotalOrders.Text = GetCount(con, "SELECT COUNT(*) FROM Orders WHERE UserID = @UserID").ToString();
                    lblTotalReviews.Text = GetCount(con, "SELECT COUNT(*) FROM Reviews WHERE UserID = @UserID").ToString();
                    lblTotalNotifications.Text = GetCount(con, "SELECT COUNT(*) FROM Notifications WHERE UserID = @UserID").ToString();
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading user statistics: " + ex.Message;
            }
        }

        private int GetCount(SqlConnection con, string query)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                object result = cmd.ExecuteScalar();
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
        {
            try
            {
                if (Session["UserID"] != null &&
                    Convert.ToInt32(Session["UserID"]) == TargetUserID &&
                    ddlStatus.SelectedValue.Trim().ToLower() != "active")
                {
                    lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                    lblMsg.Text = "You cannot deactivate or suspend your own admin account.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "UPDATE Users SET Role = @Role, Status = @Status WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "User updated successfully.";

                LoadUserDetails();
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating user: " + ex.Message;
            }
        }

        protected void btnDeleteUser_Click(object sender, EventArgs e)
        {
            try
            {
                if (Session["UserID"] != null && Convert.ToInt32(Session["UserID"]) == TargetUserID)
                {
                    lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                    lblMsg.Text = "You cannot delete your own admin account.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string deleteNotifications = "DELETE FROM Notifications WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteNotifications, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteReviews = "DELETE FROM Reviews WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteReviews, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deletePaymentMethods = "DELETE FROM PaymentMethods WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deletePaymentMethods, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteAddresses = "DELETE FROM Addresses WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteAddresses, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deletePasswordResets = "DELETE FROM PasswordResets WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deletePasswordResets, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteCarts = "DELETE FROM Carts WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteCarts, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteOrders = "DELETE FROM Orders WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteOrders, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteUser = "DELETE FROM Users WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(deleteUser, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", TargetUserID);
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Users.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error deleting user: " + ex.Message;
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