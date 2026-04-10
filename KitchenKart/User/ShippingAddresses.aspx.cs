using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace KitchenKart.User
{
    public partial class ShippingAddresses : System.Web.UI.Page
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
                LoadAddresses();
            }
        }

        private int GetUserID()
        {
            return Convert.ToInt32(Session["UserID"]);
        }

        private void LoadAddresses()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT AddressID, AddressLabel, RecipientName, StreetAddress, CityRegion, PhoneNumber, IsDefault
                                     FROM Addresses
                                     WHERE UserID = @UserID
                                     ORDER BY IsDefault DESC, AddressID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            rptAddresses.DataSource = dt;
                            rptAddresses.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading addresses: " + ex.Message;
            }
        }

        protected void btnSaveAddress_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            string label = txtLabel.Text.Trim();
            string recipient = txtRecipient.Text.Trim();
            string street = txtStreet.Text.Trim();
            string city = txtCity.Text.Trim();
            string phone = txtPhone.Text.Trim();
            bool isDefault = chkDefault.Checked;

            if (label == "" || recipient == "" || street == "" || city == "" || phone == "")
            {
                lblMsg.Text = "Please fill in all address fields.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    if (isDefault)
                    {
                        string clearDefault = "UPDATE Addresses SET IsDefault = 0 WHERE UserID = @UserID";
                        using (SqlCommand cmdClear = new SqlCommand(clearDefault, con))
                        {
                            cmdClear.Parameters.AddWithValue("@UserID", GetUserID());
                            cmdClear.ExecuteNonQuery();
                        }
                    }

                    if (string.IsNullOrEmpty(hfAddressID.Value))
                    {
                        string insertQuery = @"INSERT INTO Addresses
                            (UserID, AddressLabel, RecipientName, StreetAddress, CityRegion, PhoneNumber, IsDefault)
                            VALUES
                            (@UserID, @AddressLabel, @RecipientName, @StreetAddress, @CityRegion, @PhoneNumber, @IsDefault)";

                        using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                        {
                            cmd.Parameters.AddWithValue("@UserID", GetUserID());
                            cmd.Parameters.AddWithValue("@AddressLabel", label);
                            cmd.Parameters.AddWithValue("@RecipientName", recipient);
                            cmd.Parameters.AddWithValue("@StreetAddress", street);
                            cmd.Parameters.AddWithValue("@CityRegion", city);
                            cmd.Parameters.AddWithValue("@PhoneNumber", phone);
                            cmd.Parameters.AddWithValue("@IsDefault", isDefault);
                            cmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        string updateQuery = @"UPDATE Addresses
                            SET AddressLabel = @AddressLabel,
                                RecipientName = @RecipientName,
                                StreetAddress = @StreetAddress,
                                CityRegion = @CityRegion,
                                PhoneNumber = @PhoneNumber,
                                IsDefault = @IsDefault
                            WHERE AddressID = @AddressID AND UserID = @UserID";

                        using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                        {
                            cmd.Parameters.AddWithValue("@AddressID", Convert.ToInt32(hfAddressID.Value));
                            cmd.Parameters.AddWithValue("@UserID", GetUserID());
                            cmd.Parameters.AddWithValue("@AddressLabel", label);
                            cmd.Parameters.AddWithValue("@RecipientName", recipient);
                            cmd.Parameters.AddWithValue("@StreetAddress", street);
                            cmd.Parameters.AddWithValue("@CityRegion", city);
                            cmd.Parameters.AddWithValue("@PhoneNumber", phone);
                            cmd.Parameters.AddWithValue("@IsDefault", isDefault);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }

                ClearForm();
                LoadAddresses();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error saving address: " + ex.Message;
            }
        }

        protected void rptAddresses_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int addressId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteAddress")
            {
                DeleteAddress(addressId);
            }
            else if (e.CommandName == "SetDefault")
            {
                SetDefaultAddress(addressId);
            }
            else if (e.CommandName == "EditAddress")
            {
                LoadAddressForEdit(addressId);
            }
        }

        private void DeleteAddress(int addressId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "DELETE FROM Addresses WHERE AddressID = @AddressID AND UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@AddressID", addressId);
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                LoadAddresses();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error deleting address: " + ex.Message;
            }
        }

        private void SetDefaultAddress(int addressId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string clearQuery = "UPDATE Addresses SET IsDefault = 0 WHERE UserID = @UserID";
                    using (SqlCommand cmdClear = new SqlCommand(clearQuery, con))
                    {
                        cmdClear.Parameters.AddWithValue("@UserID", GetUserID());
                        cmdClear.ExecuteNonQuery();
                    }

                    string setQuery = "UPDATE Addresses SET IsDefault = 1 WHERE AddressID = @AddressID AND UserID = @UserID";
                    using (SqlCommand cmdSet = new SqlCommand(setQuery, con))
                    {
                        cmdSet.Parameters.AddWithValue("@AddressID", addressId);
                        cmdSet.Parameters.AddWithValue("@UserID", GetUserID());
                        cmdSet.ExecuteNonQuery();
                    }
                }

                LoadAddresses();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error setting default address: " + ex.Message;
            }
        }

        private void LoadAddressForEdit(int addressId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT AddressID, AddressLabel, RecipientName, StreetAddress, CityRegion, PhoneNumber, IsDefault
                                     FROM Addresses
                                     WHERE AddressID = @AddressID AND UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@AddressID", addressId);
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                hfAddressID.Value = reader["AddressID"].ToString();
                                txtLabel.Text = reader["AddressLabel"].ToString();
                                txtRecipient.Text = reader["RecipientName"].ToString();
                                txtStreet.Text = reader["StreetAddress"].ToString();
                                txtCity.Text = reader["CityRegion"].ToString();
                                txtPhone.Text = reader["PhoneNumber"].ToString();
                                chkDefault.Checked = Convert.ToBoolean(reader["IsDefault"]);
                            }
                        }
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "openModal", "openEditAddressModal();", true);
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading address: " + ex.Message;
            }
        }

        private void ClearForm()
        {
            hfAddressID.Value = "";
            txtLabel.Text = "";
            txtRecipient.Text = "";
            txtStreet.Text = "";
            txtCity.Text = "";
            txtPhone.Text = "";
            chkDefault.Checked = false;
        }
    }
}