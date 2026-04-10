using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text.RegularExpressions;

namespace KitchenKart.Guest
{
    public partial class ForgotPassword : System.Web.UI.Page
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
                lblMsg.Text = "";
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "";
            lblMsg.Text = "";

            string email = txtEmail.Text.Trim().ToLower();

            if (string.IsNullOrWhiteSpace(email))
            {
                SetError("Email is required.");
                return;
            }

            if (!IsValidEmail(email))
            {
                SetError("Please enter a valid email address.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    int userId = 0;
                    string fullName = "";

                    string getUserQuery = @"
                        SELECT TOP 1 UserID, FullName
                        FROM Users
                        WHERE Email = @Email";

                    using (SqlCommand cmd = new SqlCommand(getUserQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);

                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (!dr.Read())
                            {
                                SetSuccess("If that email is registered, a reset link has been sent.");
                                return;
                            }

                            userId = Convert.ToInt32(dr["UserID"]);
                            fullName = dr["FullName"] == DBNull.Value ? "User" : dr["FullName"].ToString();
                        }
                    }

                    string expireOldTokensQuery = @"
                        UPDATE PasswordResets
                        SET IsUsed = 1
                        WHERE UserID = @UserID AND IsUsed = 0";

                    using (SqlCommand cmd = new SqlCommand(expireOldTokensQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.ExecuteNonQuery();
                    }

                    string token = GenerateSecureToken();
                    DateTime expiry = DateTime.Now.AddMinutes(30);

                    string insertQuery = @"
                        INSERT INTO PasswordResets (UserID, ResetCode, ExpiryDate, IsUsed, CreatedAt)
                        VALUES (@UserID, @ResetCode, @ExpiryDate, 0, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@ResetCode", token);
                        cmd.Parameters.AddWithValue("@ExpiryDate", expiry);
                        cmd.ExecuteNonQuery();
                    }

                    string appPath = Request.ApplicationPath;
                    if (appPath == "/")
                        appPath = "";

                    string resetLink = string.Format(
                        "{0}://{1}{2}/Guest/ResetPassword.aspx?token={3}",
                        Request.Url.Scheme,
                        Request.Url.Authority,
                        appPath,
                        Uri.EscapeDataString(token)
                    );

                    try
                    {
                        SendResetEmail(email, fullName, resetLink);
                    }
                    catch (SmtpException ex)
                    {
                        SetError("Could not send the reset email. SMTP Error: " + ex.Message);
                        return;
                    }
                    catch (Exception ex)
                    {
                        SetError("Could not send the reset email. " + ex.Message);
                        return;
                    }

                    SetSuccess("If that email is registered, a reset link has been sent.");
                }
            }
            catch (SqlException ex)
            {
                SetError("Database error: " + ex.Message);
            }
            catch (Exception ex)
            {
                SetError("Something went wrong: " + ex.Message);
            }
        }

        private string GenerateSecureToken()
        {
            using (var rng = RandomNumberGenerator.Create())
            {
                byte[] bytes = new byte[48];
                rng.GetBytes(bytes);
                return BitConverter.ToString(bytes).Replace("-", "").ToLower();
            }
        }

        private void SendResetEmail(string toEmail, string fullName, string resetLink)
        {
            string fromEmail = ConfigurationManager.AppSettings["GmailEmail"];
            string appPassword = ConfigurationManager.AppSettings["GmailAppPassword"];

            if (string.IsNullOrWhiteSpace(fromEmail) || string.IsNullOrWhiteSpace(appPassword))
                throw new InvalidOperationException("Email credentials are not configured in Web.config.");

            fromEmail = fromEmail.Trim();
            appPassword = appPassword.Trim().Replace(" ", "");

            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(fromEmail, "KitchenKart");
                mail.To.Add(toEmail);
                mail.Subject = "KitchenKart - Reset Your Password";
                mail.IsBodyHtml = true;
                mail.Body = BuildEmailHtml(fullName, resetLink);

                using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.EnableSsl = true;
                    smtp.UseDefaultCredentials = false;
                    smtp.Credentials = new NetworkCredential(fromEmail, appPassword);
                    smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                    smtp.Timeout = 20000;
                    smtp.Send(mail);
                }
            }
        }

        private string BuildEmailHtml(string fullName, string resetLink)
        {
            return string.Format(@"
<!DOCTYPE html>
<html lang='en'>
<head>
  <meta charset='UTF-8'/>
  <meta name='viewport' content='width=device-width,initial-scale=1'/>
  <title>Reset Password</title>
</head>
<body style='margin:0;padding:0;background:#f8fafc;font-family:Arial,sans-serif;'>
  <table role='presentation' width='100%' cellpadding='0' cellspacing='0' style='background:#f8fafc;padding:40px 16px;'>
    <tr>
      <td align='center'>
        <table role='presentation' width='100%' cellpadding='0' cellspacing='0' style='max-width:560px;'>
          <tr>
            <td align='center' style='padding-bottom:22px;'>
              <div style='font-size:28px;font-weight:700;color:#0f172a;'>KitchenKart</div>
            </td>
          </tr>

          <tr>
            <td style='background:#ffffff;border:1px solid #e2e8f0;border-radius:20px;padding:36px 32px;box-shadow:0 10px 30px rgba(15,23,42,0.06);'>
              <h1 style='margin:0 0 14px;font-size:26px;line-height:1.3;color:#0f172a;'>Reset your password</h1>

              <p style='margin:0 0 10px;font-size:15px;line-height:1.8;color:#334155;'>
                Hello <strong>{0}</strong>,
              </p>

              <p style='margin:0 0 24px;font-size:15px;line-height:1.8;color:#334155;'>
                We received a request to reset your KitchenKart account password. Click the button below to create a new password.
              </p>

              <table role='presentation' cellpadding='0' cellspacing='0' border='0' style='margin:0 auto 24px;'>
                <tr>
                  <td align='center' bgcolor='#0f172a' style='border-radius:12px;'>
                    <a href='{1}' style='display:inline-block;padding:14px 28px;font-size:15px;font-weight:600;color:#ffffff;text-decoration:none;border-radius:12px;'>
                      Reset My Password
                    </a>
                  </td>
                </tr>
              </table>

              <p style='margin:0 0 8px;font-size:13px;line-height:1.7;color:#64748b;'>
                If the button does not work, copy and paste this link into your browser:
              </p>

              <p style='margin:0 0 20px;font-size:12px;line-height:1.8;color:#2563eb;word-break:break-all;'>
                {1}
              </p>

              <div style='margin-top:14px;padding:14px 16px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:12px;'>
                <p style='margin:0;font-size:13px;line-height:1.7;color:#475569;'>
                  This reset link will expire in <strong>30 minutes</strong>. If you did not request a password reset, you can safely ignore this email.
                </p>
              </div>
            </td>
          </tr>

          <tr>
            <td align='center' style='padding-top:16px;font-size:12px;color:#94a3b8;'>
              © KitchenKart
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</body>
</html>", fullName, resetLink);
        }

        private void SetError(string message)
        {
            lblMsg.CssClass = "fp-msg visible error";
            lblMsg.Text = message;
        }

        private void SetSuccess(string message)
        {
            lblMsg.CssClass = "fp-msg visible success";
            lblMsg.Text = message;
        }

        private bool IsValidEmail(string email)
        {
            return Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$", RegexOptions.IgnoreCase);
        }
    }
}