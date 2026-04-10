using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace KitchenKart.Guest
{
    public partial class ResetPassword : System.Web.UI.Page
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
            if (!IsPostBack)
            {
                lblMsg.Text = "";

                string token = Request.QueryString["token"];

                if (string.IsNullOrWhiteSpace(token))
                {
                    SetWarning("Invalid or missing reset link. Please <a href=\"ForgotPassword.aspx\">request a new one</a>.");
                    DisableForm();
                    return;
                }

                if (!IsTokenValid(token))
                {
                    SetWarning("This reset link has expired or already been used. Please <a href=\"ForgotPassword.aspx\">request a new one</a>.");
                    DisableForm();
                    return;
                }

                hfToken.Value = token;
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "";
            lblMsg.Text = "";

            string token = hfToken.Value == null ? "" : hfToken.Value.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPwd = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(token))
            {
                SetWarning("Reset token is missing. Please use the link from your email.");
                return;
            }

            if (string.IsNullOrWhiteSpace(newPassword) || string.IsNullOrWhiteSpace(confirmPwd))
            {
                SetError("Please fill in both password fields.");
                return;
            }

            if (newPassword.Length < 6)
            {
                SetError("Password must be at least 6 characters long.");
                return;
            }

            if (newPassword != confirmPwd)
            {
                SetError("Passwords do not match.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string verifyQuery = @"
                        SELECT TOP 1 ResetID, UserID
                        FROM PasswordResets
                        WHERE ResetCode = @Token
                          AND IsUsed = 0
                          AND ExpiryDate > GETDATE()
                        ORDER BY ResetID DESC";

                    int resetId = 0;
                    int userId = 0;

                    using (SqlCommand cmd = new SqlCommand(verifyQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Token", token);

                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (!dr.Read())
                            {
                                SetWarning("This reset link has expired or already been used. Please <a href=\"ForgotPassword.aspx\">request a new one</a>.");
                                DisableForm();
                                return;
                            }

                            resetId = Convert.ToInt32(dr["ResetID"]);
                            userId = Convert.ToInt32(dr["UserID"]);
                        }
                    }

                    string hashedPassword = HashPassword(newPassword);

                    using (SqlTransaction trans = con.BeginTransaction())
                    {
                        try
                        {
                            string updatePwdQuery = @"
                                UPDATE Users
                                SET PasswordHash = @Hash
                                WHERE UserID = @UserID";

                            using (SqlCommand cmd = new SqlCommand(updatePwdQuery, con, trans))
                            {
                                cmd.Parameters.AddWithValue("@Hash", hashedPassword);
                                cmd.Parameters.AddWithValue("@UserID", userId);
                                cmd.ExecuteNonQuery();
                            }

                            string markUsedQuery = @"
                                UPDATE PasswordResets
                                SET IsUsed = 1
                                WHERE ResetID = @ResetID";

                            using (SqlCommand cmd = new SqlCommand(markUsedQuery, con, trans))
                            {
                                cmd.Parameters.AddWithValue("@ResetID", resetId);
                                cmd.ExecuteNonQuery();
                            }

                            trans.Commit();
                        }
                        catch
                        {
                            trans.Rollback();
                            SetError("Something went wrong while resetting your password. Please try again.");
                            return;
                        }
                    }

                    DisableForm();
                    SetSuccess("Password reset successful! Redirecting to login...");
                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
            }
            catch
            {
                SetError("Something went wrong. Please try again.");
            }
        }

        private bool IsTokenValid(string token)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string query = @"
                        SELECT COUNT(*)
                        FROM PasswordResets
                        WHERE ResetCode = @Token
                          AND IsUsed = 0
                          AND ExpiryDate > GETDATE()";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Token", token);
                        return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
                    }
                }
            }
            catch
            {
                return false;
            }
        }

        private void DisableForm()
        {
            txtNewPassword.Enabled = false;
            txtConfirmPassword.Enabled = false;
            btnResetPassword.Enabled = false;
        }

        private void SetError(string message)
        {
            lblMsg.CssClass = "rp-msg visible error";
            lblMsg.Text = message;
        }

        private void SetSuccess(string message)
        {
            lblMsg.CssClass = "rp-msg visible success";
            lblMsg.Text = message;
        }

        private void SetWarning(string message)
        {
            lblMsg.CssClass = "rp-msg visible warning";
            lblMsg.Text = message;
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();

                foreach (byte b in bytes)
                    sb.Append(b.ToString("x2"));

                return sb.ToString();
            }
        }
    }
}