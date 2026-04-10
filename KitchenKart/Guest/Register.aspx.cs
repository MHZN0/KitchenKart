using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;

namespace KitchenKart.Guest
{
    public partial class Register : System.Web.UI.Page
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

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "mt-5 block text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim().ToLower();
            string phoneNumber = txtPhoneNumber.Text.Trim();
            string dobText = txtDateOfBirth.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(fullName) ||
                string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(phoneNumber) ||
                string.IsNullOrWhiteSpace(dobText) ||
                string.IsNullOrWhiteSpace(password) ||
                string.IsNullOrWhiteSpace(confirmPassword))
            {
                lblMsg.Text = "Please fill in all required fields.";
                return;
            }

            if (!IsValidEmail(email))
            {
                lblMsg.Text = "Please enter a valid email address.";
                return;
            }

            if (!IsValidPhone(phoneNumber))
            {
                lblMsg.Text = "Please enter a valid phone number.";
                return;
            }

            if (!DateTime.TryParse(dobText, out DateTime dateOfBirth))
            {
                lblMsg.Text = "Please enter a valid date of birth.";
                return;
            }

            if (dateOfBirth > DateTime.Today)
            {
                lblMsg.Text = "Date of birth cannot be in the future.";
                return;
            }

            int age = DateTime.Today.Year - dateOfBirth.Year;
            if (dateOfBirth.Date > DateTime.Today.AddYears(-age))
            {
                age--;
            }

            if (age < 13)
            {
                lblMsg.Text = "You must be at least 13 years old to register.";
                return;
            }

            if (password.Length < 6)
            {
                lblMsg.Text = "Password must be at least 6 characters long.";
                return;
            }

            if (password != confirmPassword)
            {
                lblMsg.Text = "Passwords do not match.";
                return;
            }

            if (!chkTerms.Checked)
            {
                lblMsg.Text = "You must agree to the Terms of Service and Privacy Policy.";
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
                        int existingUser = Convert.ToInt32(checkCmd.ExecuteScalar());

                        if (existingUser > 0)
                        {
                            lblMsg.Text = "An account with this email already exists.";
                            return;
                        }
                    }

                    string hashedPassword = HashPassword(password);

                    string insertQuery = @"
                        INSERT INTO Users
                        (FullName, Email, PasswordHash, Role, Status, PhoneNumber, DateOfBirth, CreatedAt)
                        VALUES
                        (@FullName, @Email, @PasswordHash, @Role, @Status, @PhoneNumber, @DateOfBirth, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                        cmd.Parameters.AddWithValue("@Role", "Customer");
                        cmd.Parameters.AddWithValue("@Status", "Active");
                        cmd.Parameters.AddWithValue("@PhoneNumber", phoneNumber);
                        cmd.Parameters.AddWithValue("@DateOfBirth", dateOfBirth);

                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "mt-5 block text-sm font-medium text-green-600";
                lblMsg.Text = "Registration successful. Redirecting to login...";

                Response.AddHeader("REFRESH", "2;URL=Login.aspx");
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

        private bool IsValidEmail(string email)
        {
            string pattern = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";
            return Regex.IsMatch(email, pattern, RegexOptions.IgnoreCase);
        }

        private bool IsValidPhone(string phoneNumber)
        {
            string pattern = @"^[0-9+\-\s]{7,20}$";
            return Regex.IsMatch(phoneNumber, pattern);
        }
    }
}