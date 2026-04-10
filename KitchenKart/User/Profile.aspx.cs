using System;
using System.Configuration;
using System.Data.SqlClient;

namespace KitchenKart.User
{
    public partial class Profile : System.Web.UI.Page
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

        private void LoadProfile()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT FullName, Email, PhoneNumber, DateOfBirth
                        FROM Users
                        WHERE UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string fullName = reader["FullName"] != DBNull.Value
                                    ? reader["FullName"].ToString()
                                    : "Not set";

                                string email = reader["Email"] != DBNull.Value
                                    ? reader["Email"].ToString()
                                    : "Not set";

                                string phone = reader["PhoneNumber"] != DBNull.Value
                                    ? reader["PhoneNumber"].ToString()
                                    : "Not set";

                                string dob = "Not set";
                                if (reader["DateOfBirth"] != DBNull.Value)
                                {
                                    dob = Convert.ToDateTime(reader["DateOfBirth"]).ToString("dd MMM yyyy");
                                }

                                lblFullName.Text = fullName;
                                lblEmail.Text = email;

                                lblFullNameDetails.Text = fullName;
                                lblEmailDetails.Text = email;
                                lblPhone.Text = string.IsNullOrWhiteSpace(phone) ? "Not set" : phone;
                                lblDOB.Text = dob;
                            }
                            else
                            {
                                lblFullName.Text = "User not found";
                                lblEmail.Text = "-";
                                lblFullNameDetails.Text = "-";
                                lblEmailDetails.Text = "-";
                                lblPhone.Text = "-";
                                lblDOB.Text = "-";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblFullName.Text = "Error";
                lblEmail.Text = ex.Message;
                lblFullNameDetails.Text = "Error loading profile";
                lblEmailDetails.Text = "-";
                lblPhone.Text = "-";
                lblDOB.Text = "-";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}