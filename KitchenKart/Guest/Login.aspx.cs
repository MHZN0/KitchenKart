using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace KitchenKart.Guest
{
    public partial class Login : System.Web.UI.Page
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
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "mt-5 block text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string email = txtEmail.Text.Trim().ToLower();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
            {
                lblMsg.Text = "Please enter both email and password.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string query = @"
                        SELECT UserID, FullName, Email, PasswordHash, Role, Status
                        FROM Users
                        WHERE Email = @Email";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (!reader.Read())
                            {
                                lblMsg.Text = "Invalid email or password.";
                                return;
                            }

                            string storedHash = reader["PasswordHash"].ToString();
                            string role = reader["Role"].ToString();
                            string status = reader["Status"].ToString();

                            if (!string.Equals(status, "Active", StringComparison.OrdinalIgnoreCase))
                            {
                                lblMsg.Text = "Your account is inactive.";
                                return;
                            }

                            string enteredHash = HashPassword(password);

                            if (!string.Equals(storedHash, enteredHash, StringComparison.OrdinalIgnoreCase))
                            {
                                lblMsg.Text = "Invalid email or password.";
                                return;
                            }

                            Session["UserID"] = reader["UserID"].ToString();
                            Session["FullName"] = reader["FullName"].ToString();
                            Session["Email"] = reader["Email"].ToString();
                            Session["Role"] = role;

                            Response.Redirect(GetRedirectPage(role), false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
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

        private string GetRedirectPage(string role)
        {
            switch (role.Trim().ToLower())
            {
                case "admin":
                    return "~/Admin/Dashboard.aspx";

                case "customer":
                    return "~/User/Profile.aspx";

                case "guest":
                    return "~/Guest/Home.aspx";

                default:
                    return "~/Guest/Home.aspx";
            }
        }
    }
}