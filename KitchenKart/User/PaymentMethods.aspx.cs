using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace KitchenKart.User
{
    public partial class PaymentMethods : System.Web.UI.Page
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
                LoadPaymentMethods();
            }
        }

        private int GetUserID()
        {
            return Convert.ToInt32(Session["UserID"]);
        }

        private void LoadPaymentMethods()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT PaymentMethodID, PaymentType, HolderName, PaymentIdentifier, IsDefault
                                     FROM PaymentMethods
                                     WHERE UserID = @UserID
                                     ORDER BY IsDefault DESC, PaymentMethodID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            rptPaymentMethods.DataSource = dt;
                            rptPaymentMethods.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading payment methods: " + ex.Message;
            }
        }

        protected void btnSavePaymentMethod_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            string paymentType = ddlPaymentType.SelectedValue;
            string holderName = txtHolderName.Text.Trim();
            string paymentIdentifier = txtPaymentIdentifier.Text.Trim();
            bool isDefault = chkDefaultPayment.Checked;

            if (string.IsNullOrWhiteSpace(paymentType))
            {
                lblMsg.Text = "Please select a payment type.";
                return;
            }

            if (paymentType == "eSewa")
            {
                if (string.IsNullOrWhiteSpace(holderName) || string.IsNullOrWhiteSpace(paymentIdentifier))
                {
                    lblMsg.Text = "Please fill in the holder name and eSewa ID.";
                    return;
                }
            }
            else if (paymentType == "CashOnDelivery")
            {
                if (string.IsNullOrWhiteSpace(holderName))
                {
                    holderName = "Cash on Delivery";
                }

                if (string.IsNullOrWhiteSpace(paymentIdentifier))
                {
                    paymentIdentifier = "Pay when your order arrives";
                }
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    if (isDefault)
                    {
                        string clearDefault = "UPDATE PaymentMethods SET IsDefault = 0 WHERE UserID = @UserID";
                        using (SqlCommand cmdClear = new SqlCommand(clearDefault, con))
                        {
                            cmdClear.Parameters.AddWithValue("@UserID", GetUserID());
                            cmdClear.ExecuteNonQuery();
                        }
                    }

                    if (string.IsNullOrEmpty(hfPaymentMethodID.Value))
                    {
                        string insertQuery = @"INSERT INTO PaymentMethods
                            (UserID, PaymentType, HolderName, PaymentIdentifier, IsDefault)
                            VALUES
                            (@UserID, @PaymentType, @HolderName, @PaymentIdentifier, @IsDefault)";

                        using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                        {
                            cmd.Parameters.AddWithValue("@UserID", GetUserID());
                            cmd.Parameters.AddWithValue("@PaymentType", paymentType == "CashOnDelivery" ? "Cash on Delivery" : "eSewa");
                            cmd.Parameters.AddWithValue("@HolderName", holderName);
                            cmd.Parameters.AddWithValue("@PaymentIdentifier", paymentIdentifier);
                            cmd.Parameters.AddWithValue("@IsDefault", isDefault);
                            cmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        string updateQuery = @"UPDATE PaymentMethods
                            SET PaymentType = @PaymentType,
                                HolderName = @HolderName,
                                PaymentIdentifier = @PaymentIdentifier,
                                IsDefault = @IsDefault
                            WHERE PaymentMethodID = @PaymentMethodID AND UserID = @UserID";

                        using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                        {
                            cmd.Parameters.AddWithValue("@PaymentMethodID", Convert.ToInt32(hfPaymentMethodID.Value));
                            cmd.Parameters.AddWithValue("@UserID", GetUserID());
                            cmd.Parameters.AddWithValue("@PaymentType", paymentType == "CashOnDelivery" ? "Cash on Delivery" : "eSewa");
                            cmd.Parameters.AddWithValue("@HolderName", holderName);
                            cmd.Parameters.AddWithValue("@PaymentIdentifier", paymentIdentifier);
                            cmd.Parameters.AddWithValue("@IsDefault", isDefault);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }

                ClearForm();
                LoadPaymentMethods();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error saving payment method: " + ex.Message;
            }
        }

        protected void rptPaymentMethods_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int paymentMethodId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteMethod")
            {
                DeletePaymentMethod(paymentMethodId);
            }
            else if (e.CommandName == "SetDefault")
            {
                SetDefaultPaymentMethod(paymentMethodId);
            }
            else if (e.CommandName == "EditMethod")
            {
                LoadPaymentMethodForEdit(paymentMethodId);
            }
        }

        private void DeletePaymentMethod(int paymentMethodId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "DELETE FROM PaymentMethods WHERE PaymentMethodID = @PaymentMethodID AND UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@PaymentMethodID", paymentMethodId);
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                LoadPaymentMethods();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error deleting payment method: " + ex.Message;
            }
        }

        private void SetDefaultPaymentMethod(int paymentMethodId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string clearQuery = "UPDATE PaymentMethods SET IsDefault = 0 WHERE UserID = @UserID";
                    using (SqlCommand cmdClear = new SqlCommand(clearQuery, con))
                    {
                        cmdClear.Parameters.AddWithValue("@UserID", GetUserID());
                        cmdClear.ExecuteNonQuery();
                    }

                    string setQuery = "UPDATE PaymentMethods SET IsDefault = 1 WHERE PaymentMethodID = @PaymentMethodID AND UserID = @UserID";
                    using (SqlCommand cmdSet = new SqlCommand(setQuery, con))
                    {
                        cmdSet.Parameters.AddWithValue("@PaymentMethodID", paymentMethodId);
                        cmdSet.Parameters.AddWithValue("@UserID", GetUserID());
                        cmdSet.ExecuteNonQuery();
                    }
                }

                LoadPaymentMethods();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error setting default payment method: " + ex.Message;
            }
        }

        private void LoadPaymentMethodForEdit(int paymentMethodId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT PaymentMethodID, PaymentType, HolderName, PaymentIdentifier, IsDefault
                                     FROM PaymentMethods
                                     WHERE PaymentMethodID = @PaymentMethodID AND UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@PaymentMethodID", paymentMethodId);
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                hfPaymentMethodID.Value = reader["PaymentMethodID"].ToString();

                                string paymentType = reader["PaymentType"].ToString();
                                ddlPaymentType.SelectedValue = paymentType == "Cash on Delivery" ? "CashOnDelivery" : "eSewa";

                                txtHolderName.Text = reader["HolderName"].ToString();
                                txtPaymentIdentifier.Text = reader["PaymentIdentifier"].ToString();
                                chkDefaultPayment.Checked = Convert.ToBoolean(reader["IsDefault"]);
                            }
                        }
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "openPaymentModal", "openPaymentModal('edit');", true);
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading payment method: " + ex.Message;
            }
        }

        private void ClearForm()
        {
            hfPaymentMethodID.Value = "";
            ddlPaymentType.SelectedIndex = 0;
            txtHolderName.Text = "";
            txtPaymentIdentifier.Text = "";
            chkDefaultPayment.Checked = false;
        }
    }
}