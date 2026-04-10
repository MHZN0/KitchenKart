using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace KitchenKart.Admin
{
    public partial class Settings : System.Web.UI.Page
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

        private int AdminUserID
        {
            get
            {
                if (Session["UserID"] == null)
                    return 0;

                return Convert.ToInt32(Session["UserID"]);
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
                LoadAdminProfile();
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

        private void LoadAdminProfile()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT FullName, Email, PhoneNumber, DateOfBirth
                        FROM Users
                        WHERE UserID = @UserID AND Role = 'admin'";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", AdminUserID);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string fullName = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "";
                                string email = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "";
                                string phone = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";
                                string dobText = "";

                                if (reader["DateOfBirth"] != DBNull.Value)
                                {
                                    DateTime dob = Convert.ToDateTime(reader["DateOfBirth"]);
                                    dobText = dob.ToString("yyyy-MM-dd");
                                    lblSummaryDob.Text = dob.ToString("dd MMM yyyy");
                                }
                                else
                                {
                                    lblSummaryDob.Text = "Not set";
                                }

                                txtFullName.Text = fullName;
                                txtEmail.Text = email;
                                txtPhoneNumber.Text = phone;
                                txtDateOfBirth.Text = dobText;

                                lblProfileName.Text = fullName;
                                lblProfileEmail.Text = email;
                                lblSummaryPhone.Text = string.IsNullOrWhiteSpace(phone) ? "Not set" : phone;

                                string initials = GetInitials(fullName);
                                lblProfileInitials.Text = initials;
                                lblAdminInitials.Text = initials;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading profile: " + ex.Message;
            }
        }

        protected void btnSaveChanges_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim().ToLower();
            string phone = txtPhoneNumber.Text.Trim();
            string dobInput = txtDateOfBirth.Text.Trim();

            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(email))
            {
                lblMsg.Text = "Full name and email are required.";
                return;
            }

            if (!email.Contains("@") || !email.Contains("."))
            {
                lblMsg.Text = "Please enter a valid email address.";
                return;
            }

            bool wantsPasswordChange =
                !string.IsNullOrWhiteSpace(currentPassword) ||
                !string.IsNullOrWhiteSpace(newPassword) ||
                !string.IsNullOrWhiteSpace(confirmPassword);

            if (wantsPasswordChange)
            {
                if (string.IsNullOrWhiteSpace(currentPassword) ||
                    string.IsNullOrWhiteSpace(newPassword) ||
                    string.IsNullOrWhiteSpace(confirmPassword))
                {
                    lblMsg.Text = "Fill all password fields to change your password.";
                    return;
                }

                if (newPassword.Length < 6)
                {
                    lblMsg.Text = "New password must be at least 6 characters long.";
                    return;
                }

                if (!string.Equals(newPassword, confirmPassword, StringComparison.Ordinal))
                {
                    lblMsg.Text = "New password and confirm password do not match.";
                    return;
                }
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string duplicateQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email AND UserID <> @UserID";
                    using (SqlCommand duplicateCmd = new SqlCommand(duplicateQuery, con))
                    {
                        duplicateCmd.Parameters.AddWithValue("@Email", email);
                        duplicateCmd.Parameters.AddWithValue("@UserID", AdminUserID);

                        int exists = Convert.ToInt32(duplicateCmd.ExecuteScalar());
                        if (exists > 0)
                        {
                            lblMsg.Text = "That email address is already in use.";
                            return;
                        }
                    }

                    if (wantsPasswordChange)
                    {
                        string storedHash = "";
                        string getPasswordQuery = "SELECT PasswordHash FROM Users WHERE UserID = @UserID";
                        using (SqlCommand passwordCmd = new SqlCommand(getPasswordQuery, con))
                        {
                            passwordCmd.Parameters.AddWithValue("@UserID", AdminUserID);
                            object result = passwordCmd.ExecuteScalar();
                            storedHash = result != null ? result.ToString() : "";
                        }

                        if (!string.Equals(storedHash, HashPassword(currentPassword), StringComparison.OrdinalIgnoreCase))
                        {
                            lblMsg.Text = "Current password is incorrect.";
                            return;
                        }
                    }

                    string updateQuery = @"
                        UPDATE Users
                        SET FullName = @FullName,
                            Email = @Email,
                            PhoneNumber = @PhoneNumber,
                            DateOfBirth = @DateOfBirth
                        WHERE UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);

                        if (string.IsNullOrWhiteSpace(phone))
                            cmd.Parameters.AddWithValue("@PhoneNumber", DBNull.Value);
                        else
                            cmd.Parameters.AddWithValue("@PhoneNumber", phone);

                        if (string.IsNullOrWhiteSpace(dobInput))
                            cmd.Parameters.AddWithValue("@DateOfBirth", DBNull.Value);
                        else
                            cmd.Parameters.AddWithValue("@DateOfBirth", DateTime.Parse(dobInput));

                        cmd.Parameters.AddWithValue("@UserID", AdminUserID);
                        cmd.ExecuteNonQuery();
                    }

                    if (wantsPasswordChange)
                    {
                        string updatePasswordQuery = "UPDATE Users SET PasswordHash = @PasswordHash WHERE UserID = @UserID";
                        using (SqlCommand cmd = new SqlCommand(updatePasswordQuery, con))
                        {
                            cmd.Parameters.AddWithValue("@PasswordHash", HashPassword(newPassword));
                            cmd.Parameters.AddWithValue("@UserID", AdminUserID);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }

                Session["FullName"] = fullName;
                Session["Email"] = email;

                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";

                lblAdminName.Text = fullName;

                LoadAdminProfile();

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "Profile updated successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating profile: " + ex.Message;
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtCurrentPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
            lblMsg.Text = "";
            LoadAdminProfile();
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

        private string GetInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName))
                return "AD";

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