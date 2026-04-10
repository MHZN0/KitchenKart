using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;

namespace KitchenKart.User
{
    public partial class EditProfile : System.Web.UI.Page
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
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private int GetUserID()
        {
            return Convert.ToInt32(Session["UserID"]);
        }

        private void LoadProfile()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT FullName, Email, PhoneNumber, DateOfBirth
                                     FROM Users
                                     WHERE UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtFullName.Text = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "";
                                txtEmail.Text = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "";
                                txtPhone.Text = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";

                                if (reader["DateOfBirth"] != DBNull.Value)
                                {
                                    txtDob.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                                }
                                else
                                {
                                    txtDob.Text = "";
                                }
                            }
                            else
                            {
                                Response.Redirect("~/Guest/Login.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading profile: " + ex.Message;
            }
        }

        protected void btnSaveChanges_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim().ToLower();
            string phone = txtPhone.Text.Trim();
            string dobText = txtDob.Text.Trim();

            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(email))
            {
                lblMsg.Text = "Full name and email are required.";
                return;
            }

            if (!IsValidEmail(email))
            {
                lblMsg.Text = "Please enter a valid email address.";
                return;
            }

            DateTime? dob = null;
            if (!string.IsNullOrWhiteSpace(dobText))
            {
                if (DateTime.TryParse(dobText, out DateTime parsedDob))
                {
                    dob = parsedDob;
                }
                else
                {
                    lblMsg.Text = "Invalid date of birth.";
                    return;
                }
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string checkEmailQuery = @"SELECT COUNT(*) 
                                               FROM Users 
                                               WHERE Email = @Email AND UserID <> @UserID";

                    using (SqlCommand cmdCheck = new SqlCommand(checkEmailQuery, con))
                    {
                        cmdCheck.Parameters.AddWithValue("@Email", email);
                        cmdCheck.Parameters.AddWithValue("@UserID", GetUserID());

                        int emailCount = Convert.ToInt32(cmdCheck.ExecuteScalar());
                        if (emailCount > 0)
                        {
                            lblMsg.Text = "This email is already in use by another account.";
                            return;
                        }
                    }

                    bool changingPassword = !string.IsNullOrWhiteSpace(currentPassword) ||
                                            !string.IsNullOrWhiteSpace(newPassword) ||
                                            !string.IsNullOrWhiteSpace(confirmPassword);

                    if (changingPassword)
                    {
                        if (string.IsNullOrWhiteSpace(currentPassword) ||
                            string.IsNullOrWhiteSpace(newPassword) ||
                            string.IsNullOrWhiteSpace(confirmPassword))
                        {
                            lblMsg.Text = "Please fill in all password fields to change your password.";
                            return;
                        }

                        if (newPassword != confirmPassword)
                        {
                            lblMsg.Text = "New password and confirm password do not match.";
                            return;
                        }

                        if (newPassword.Length < 6)
                        {
                            lblMsg.Text = "New password must be at least 6 characters long.";
                            return;
                        }

                        string storedHash = "";
                        string getPasswordQuery = "SELECT PasswordHash FROM Users WHERE UserID = @UserID";

                        using (SqlCommand cmdGet = new SqlCommand(getPasswordQuery, con))
                        {
                            cmdGet.Parameters.AddWithValue("@UserID", GetUserID());
                            object result = cmdGet.ExecuteScalar();
                            storedHash = result != null ? result.ToString() : "";
                        }

                        string currentHash = HashPassword(currentPassword);
                        if (!string.Equals(storedHash, currentHash, StringComparison.OrdinalIgnoreCase))
                        {
                            lblMsg.Text = "Current password is incorrect.";
                            return;
                        }

                        string newHash = HashPassword(newPassword);

                        string updateWithPassword = @"UPDATE Users
                                                     SET FullName = @FullName,
                                                         Email = @Email,
                                                         PhoneNumber = @PhoneNumber,
                                                         DateOfBirth = @DateOfBirth,
                                                         PasswordHash = @PasswordHash
                                                     WHERE UserID = @UserID";

                        using (SqlCommand cmdUpdate = new SqlCommand(updateWithPassword, con))
                        {
                            cmdUpdate.Parameters.AddWithValue("@FullName", fullName);
                            cmdUpdate.Parameters.AddWithValue("@Email", email);
                            cmdUpdate.Parameters.AddWithValue("@PhoneNumber", string.IsNullOrWhiteSpace(phone) ? (object)DBNull.Value : phone);
                            cmdUpdate.Parameters.AddWithValue("@DateOfBirth", dob.HasValue ? (object)dob.Value : DBNull.Value);
                            cmdUpdate.Parameters.AddWithValue("@PasswordHash", newHash);
                            cmdUpdate.Parameters.AddWithValue("@UserID", GetUserID());
                            cmdUpdate.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        string updateProfileOnly = @"UPDATE Users
                                                     SET FullName = @FullName,
                                                         Email = @Email,
                                                         PhoneNumber = @PhoneNumber,
                                                         DateOfBirth = @DateOfBirth
                                                     WHERE UserID = @UserID";

                        using (SqlCommand cmdUpdate = new SqlCommand(updateProfileOnly, con))
                        {
                            cmdUpdate.Parameters.AddWithValue("@FullName", fullName);
                            cmdUpdate.Parameters.AddWithValue("@Email", email);
                            cmdUpdate.Parameters.AddWithValue("@PhoneNumber", string.IsNullOrWhiteSpace(phone) ? (object)DBNull.Value : phone);
                            cmdUpdate.Parameters.AddWithValue("@DateOfBirth", dob.HasValue ? (object)dob.Value : DBNull.Value);
                            cmdUpdate.Parameters.AddWithValue("@UserID", GetUserID());
                            cmdUpdate.ExecuteNonQuery();
                        }
                    }
                }

                Session["FullName"] = fullName;
                Session["Email"] = email;

                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "Profile updated successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error saving profile: " + ex.Message;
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

        private bool IsValidEmail(string email)
        {
            string pattern = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";
            return Regex.IsMatch(email, pattern, RegexOptions.IgnoreCase);
        }
    }
}