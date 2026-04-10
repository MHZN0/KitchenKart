using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace KitchenKart.User
{
    public partial class Checkout : System.Web.UI.Page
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
                LoadCheckoutSummary();
                LoadUserInfo();
                LoadSavedAddresses();
                LoadSavedPaymentMethods();
            }
        }

        private int GetUserID()
        {
            return Convert.ToInt32(Session["UserID"]);
        }

        private int GetOrCreateCartID(SqlConnection con, SqlTransaction transaction = null)
        {
            string selectQuery = "SELECT CartID FROM Carts WHERE UserID = @UserID";
            using (SqlCommand cmd = new SqlCommand(selectQuery, con, transaction))
            {
                cmd.Parameters.AddWithValue("@UserID", GetUserID());
                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                    return Convert.ToInt32(result);
            }

            string insertQuery = "INSERT INTO Carts (UserID) VALUES (@UserID); SELECT CAST(SCOPE_IDENTITY() AS INT);";
            using (SqlCommand cmd = new SqlCommand(insertQuery, con, transaction))
            {
                cmd.Parameters.AddWithValue("@UserID", GetUserID());
                object result = cmd.ExecuteScalar();

                if (result == null || result == DBNull.Value)
                    throw new Exception("Cart could not be created.");

                return Convert.ToInt32(result);
            }
        }

        private void LoadUserInfo()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT FullName, PhoneNumber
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
                                txtPhoneNumber.Text = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";
                            }
                        }
                    }
                }
            }
            catch
            {
            }
        }

        private void LoadSavedAddresses()
        {
            ddlAddress.Items.Clear();
            ddlAddress.Items.Add(new ListItem("Select Address", ""));

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT 
                            AddressID,
                            AddressLabel,
                            RecipientName,
                            StreetAddress,
                            CityRegion,
                            PhoneNumber,
                            IsDefault
                        FROM Addresses
                        WHERE UserID = @UserID
                        ORDER BY IsDefault DESC, AddressID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string addressId = reader["AddressID"].ToString();

                                string label = reader["AddressLabel"] != DBNull.Value ? reader["AddressLabel"].ToString() : "";
                                string recipient = reader["RecipientName"] != DBNull.Value ? reader["RecipientName"].ToString() : "";
                                string street = reader["StreetAddress"] != DBNull.Value ? reader["StreetAddress"].ToString() : "";
                                string city = reader["CityRegion"] != DBNull.Value ? reader["CityRegion"].ToString() : "";
                                string phone = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";

                                string fullAddress = BuildAddressDisplay(label, recipient, street, city, phone);

                                ddlAddress.Items.Add(new ListItem(fullAddress, addressId));
                            }
                        }
                    }
                }

                if (ddlAddress.Items.Count > 1)
                {
                    ddlAddress.SelectedIndex = 1;
                    txtSelectedAddress.Text = ddlAddress.SelectedItem.Text;
                }
                else
                {
                    txtSelectedAddress.Text = "";
                    lblMsg.CssClass = "block mb-8 text-sm font-medium text-amber-600";
                    lblMsg.Text = "No saved address found. Please add an address in your profile first.";
                }
            }
            catch (Exception ex)
            {
                txtSelectedAddress.Text = "";
                lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading addresses: " + ex.Message;
            }
        }

        private void LoadSavedPaymentMethods()
        {
            ddlPaymentMethod.Items.Clear();
            ddlPaymentMethod.Items.Add(new ListItem("Select Payment Method", ""));

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT 
                            PaymentMethodID,
                            PaymentType,
                            HolderName,
                            PaymentIdentifier,
                            IsDefault
                        FROM PaymentMethods
                        WHERE UserID = @UserID
                        ORDER BY IsDefault DESC, PaymentMethodID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string id = reader["PaymentMethodID"].ToString();
                                string type = reader["PaymentType"] != DBNull.Value ? reader["PaymentType"].ToString() : "";
                                string identifier = reader["PaymentIdentifier"] != DBNull.Value ? reader["PaymentIdentifier"].ToString() : "";

                                string display = type;
                                if (!string.IsNullOrWhiteSpace(identifier))
                                    display += " - " + identifier;

                                ddlPaymentMethod.Items.Add(new ListItem(display, id));
                            }
                        }
                    }
                }

                if (ddlPaymentMethod.Items.Count > 1)
                {
                    ddlPaymentMethod.SelectedIndex = 1;
                    LoadSelectedPaymentMethod();
                }
                else
                {
                    LoadManualPaymentFallback();

                    if (string.IsNullOrWhiteSpace(lblMsg.Text))
                    {
                        lblMsg.CssClass = "block mb-8 text-sm font-medium text-amber-600";
                        lblMsg.Text = "No saved payment methods found. Using manual payment options.";
                    }
                }
            }
            catch (Exception ex)
            {
                LoadManualPaymentFallback();

                lblMsg.CssClass = "block mb-8 text-sm font-medium text-amber-600";
                lblMsg.Text = "Saved payment methods could not be loaded. Using manual payment options. " + ex.Message;
            }
        }

        private void LoadManualPaymentFallback()
        {
            ddlPaymentMethod.Items.Clear();
            ddlPaymentMethod.Items.Add(new ListItem("Select Payment Method", ""));
            ddlPaymentMethod.Items.Add(new ListItem("Cash on Delivery", "COD"));
            ddlPaymentMethod.Items.Add(new ListItem("eSewa", "ESEWA"));
            ddlPaymentMethod.Items.Add(new ListItem("Khalti", "KHALTI"));
            ddlPaymentMethod.Items.Add(new ListItem("Bank Transfer", "BANK"));

            pnlSelectedPayment.Visible = false;
            pnlOnlinePayment.Visible = false;
            lblSelectedPaymentMethod.Text = "";
            txtAccountName.Text = "";
            txtAccountNumber.Text = "";
        }

        private void LoadSelectedPaymentMethod()
        {
            pnlSelectedPayment.Visible = false;
            pnlOnlinePayment.Visible = false;
            lblSelectedPaymentMethod.Text = "";
            txtAccountName.Text = "";
            txtAccountNumber.Text = "";

            if (string.IsNullOrWhiteSpace(ddlPaymentMethod.SelectedValue))
                return;

            if (ddlPaymentMethod.SelectedValue == "COD" ||
                ddlPaymentMethod.SelectedValue == "ESEWA" ||
                ddlPaymentMethod.SelectedValue == "KHALTI" ||
                ddlPaymentMethod.SelectedValue == "BANK")
            {
                string paymentType = "";

                switch (ddlPaymentMethod.SelectedValue)
                {
                    case "COD":
                        paymentType = "Cash on Delivery";
                        break;
                    case "ESEWA":
                        paymentType = "eSewa";
                        break;
                    case "KHALTI":
                        paymentType = "Khalti";
                        break;
                    case "BANK":
                        paymentType = "Bank Transfer";
                        break;
                }

                lblSelectedPaymentMethod.Text = paymentType;
                pnlSelectedPayment.Visible = true;

                if (paymentType == "eSewa" || paymentType == "Khalti" || paymentType == "Bank Transfer")
                {
                    pnlOnlinePayment.Visible = true;
                }

                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT PaymentType, HolderName, PaymentIdentifier
                        FROM PaymentMethods
                        WHERE PaymentMethodID = @PaymentMethodID
                          AND UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@PaymentMethodID", Convert.ToInt32(ddlPaymentMethod.SelectedValue));
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string type = reader["PaymentType"] != DBNull.Value ? reader["PaymentType"].ToString() : "";
                                string holder = reader["HolderName"] != DBNull.Value ? reader["HolderName"].ToString() : "";
                                string identifier = reader["PaymentIdentifier"] != DBNull.Value ? reader["PaymentIdentifier"].ToString() : "";

                                lblSelectedPaymentMethod.Text = type +
                                    (string.IsNullOrWhiteSpace(identifier) ? "" : " - " + identifier);

                                txtAccountName.Text = holder;
                                txtAccountNumber.Text = identifier;

                                pnlSelectedPayment.Visible = true;

                                if (type.Equals("eSewa", StringComparison.OrdinalIgnoreCase) ||
                                    type.Equals("Khalti", StringComparison.OrdinalIgnoreCase) ||
                                    type.Equals("Bank Transfer", StringComparison.OrdinalIgnoreCase))
                                {
                                    pnlOnlinePayment.Visible = true;
                                }
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading payment method: " + ex.Message;
            }
        }

        private void LoadCheckoutSummary()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    int cartId = GetOrCreateCartID(con);

                    string query = @"
                        SELECT 
                            ci.CartItemID,
                            ci.Quantity,
                            p.Name AS ProductName,
                            p.Price,
                            (ci.Quantity * p.Price) AS ItemTotal
                        FROM CartItems ci
                        INNER JOIN Products p ON ci.ProductID = p.ProductID
                        WHERE ci.CartID = @CartID
                        ORDER BY ci.CartItemID DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CartID", cartId);

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptOrderSummary.DataSource = dt;
                            rptOrderSummary.DataBind();

                            pnlEmptyCheckout.Visible = dt.Rows.Count == 0;
                            CalculateSummary(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading checkout: " + ex.Message;
            }
        }

        private void CalculateSummary(DataTable dt)
        {
            decimal subtotal = 0m;

            foreach (DataRow row in dt.Rows)
            {
                subtotal += Convert.ToDecimal(row["ItemTotal"]);
            }

            decimal shipping = 0m;
            decimal tax = Math.Round(subtotal * 0.01m, 2);
            decimal total = subtotal + shipping + tax;

            lblSubtotal.Text = "Rs. " + subtotal.ToString("0.00");
            lblShipping.Text = "Rs. " + shipping.ToString("0.00");
            lblTax.Text = "Rs. " + tax.ToString("0.00");
            lblTotal.Text = "Rs. " + total.ToString("0.00");
        }

        protected void ddlAddress_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(ddlAddress.SelectedValue))
                txtSelectedAddress.Text = "";
            else
                txtSelectedAddress.Text = ddlAddress.SelectedItem.Text;
        }

        protected void ddlPaymentMethod_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadSelectedPaymentMethod();
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string fullName = txtFullName.Text.Trim();
            string phone = txtPhoneNumber.Text.Trim();
            string address = txtSelectedAddress.Text.Trim();

            if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(phone))
            {
                lblMsg.Text = "Please fill in your profile information.";
                return;
            }

            if (string.IsNullOrWhiteSpace(address))
            {
                lblMsg.Text = "Please select a shipping address.";
                return;
            }

            if (string.IsNullOrWhiteSpace(ddlPaymentMethod.SelectedValue))
            {
                lblMsg.Text = "Please select a payment method.";
                return;
            }

            string paymentMethodName = ddlPaymentMethod.SelectedItem.Text;
            string paymentStatus = "Pending";

            if (paymentMethodName.Contains("eSewa") ||
                paymentMethodName.Contains("Khalti") ||
                paymentMethodName.Contains("Bank Transfer"))
            {
                if (string.IsNullOrWhiteSpace(txtTransactionReference.Text.Trim()))
                {
                    lblMsg.Text = "Please enter the transaction reference.";
                    return;
                }

                paymentStatus = "Paid";
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    using (SqlTransaction transaction = con.BeginTransaction())
                    {
                        try
                        {
                            int cartId = GetOrCreateCartID(con, transaction);

                            DataTable cartItems = new DataTable();

                            string cartQuery = @"
                                SELECT 
                                    ci.ProductID,
                                    ci.Quantity,
                                    p.Price,
                                    (ci.Quantity * p.Price) AS ItemTotal
                                FROM CartItems ci
                                INNER JOIN Products p ON ci.ProductID = p.ProductID
                                WHERE ci.CartID = @CartID";

                            using (SqlCommand cartCmd = new SqlCommand(cartQuery, con, transaction))
                            {
                                cartCmd.Parameters.AddWithValue("@CartID", cartId);

                                using (SqlDataAdapter da = new SqlDataAdapter())
                                {
                                    da.SelectCommand = cartCmd;
                                    da.Fill(cartItems);
                                }
                            }

                            if (cartItems.Rows.Count == 0)
                            {
                                transaction.Rollback();
                                lblMsg.Text = "Your cart is empty.";
                                return;
                            }

                            decimal subtotal = 0m;
                            foreach (DataRow row in cartItems.Rows)
                            {
                                subtotal += Convert.ToDecimal(row["ItemTotal"]);
                            }

                            decimal shipping = 0m;
                            decimal tax = Math.Round(subtotal * 0.01m, 2);
                            decimal total = subtotal + shipping + tax;

                            int orderId;

                            string insertOrderQuery = @"
                                INSERT INTO Orders
                                (
                                    UserID,
                                    TotalAmount,
                                    Status,
                                    ShippingAddress,
                                    PaymentMethod,
                                    PaymentStatus,
                                    CreatedAt
                                )
                                VALUES
                                (
                                    @UserID,
                                    @TotalAmount,
                                    @Status,
                                    @ShippingAddress,
                                    @PaymentMethod,
                                    @PaymentStatus,
                                    GETDATE()
                                );
                                SELECT CAST(SCOPE_IDENTITY() AS INT);";

                            using (SqlCommand orderCmd = new SqlCommand(insertOrderQuery, con, transaction))
                            {
                                orderCmd.Parameters.AddWithValue("@UserID", GetUserID());
                                orderCmd.Parameters.AddWithValue("@TotalAmount", total);
                                orderCmd.Parameters.AddWithValue("@Status", "Pending");
                                orderCmd.Parameters.AddWithValue("@ShippingAddress", address);
                                orderCmd.Parameters.AddWithValue("@PaymentMethod", paymentMethodName);
                                orderCmd.Parameters.AddWithValue("@PaymentStatus", paymentStatus);

                                object result = orderCmd.ExecuteScalar();

                                if (result == null || result == DBNull.Value)
                                    throw new Exception("Order could not be created.");

                                orderId = Convert.ToInt32(result);
                            }

                            foreach (DataRow row in cartItems.Rows)
                            {
                                string insertOrderItemQuery = @"
                                    INSERT INTO OrderItems
                                    (
                                        OrderID,
                                        ProductID,
                                        Quantity,
                                        Price
                                    )
                                    VALUES
                                    (
                                        @OrderID,
                                        @ProductID,
                                        @Quantity,
                                        @Price
                                    )";

                                using (SqlCommand itemCmd = new SqlCommand(insertOrderItemQuery, con, transaction))
                                {
                                    itemCmd.Parameters.AddWithValue("@OrderID", orderId);
                                    itemCmd.Parameters.AddWithValue("@ProductID", Convert.ToInt32(row["ProductID"]));
                                    itemCmd.Parameters.AddWithValue("@Quantity", Convert.ToInt32(row["Quantity"]));
                                    itemCmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(row["Price"]));
                                    itemCmd.ExecuteNonQuery();
                                }
                            }

                            SendAdminNotifications(con, transaction, orderId, total);
                            SendCustomerNotification(
                                con,
                                transaction,
                                GetUserID(),
                                "Order Placed Successfully",
                                "Your order #" + orderId + " has been placed successfully. Current status: Pending.",
                                "Order"
                            );

                            string clearCartQuery = "DELETE FROM CartItems WHERE CartID = @CartID";
                            using (SqlCommand clearCmd = new SqlCommand(clearCartQuery, con, transaction))
                            {
                                clearCmd.Parameters.AddWithValue("@CartID", cartId);
                                clearCmd.ExecuteNonQuery();
                            }

                            transaction.Commit();

                            Response.Redirect("~/User/ShoppingCart.aspx?paid=1", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        catch (Exception exInner)
                        {
                            try
                            {
                                transaction.Rollback();
                            }
                            catch
                            {
                            }

                            lblMsg.Text = "Error confirming payment: " + exInner.Message;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error confirming payment: " + ex.Message;
            }
        }

        private string BuildAddressDisplay(string label, string recipient, string street, string city, string phone)
        {
            string result = "";

            if (!string.IsNullOrWhiteSpace(label))
                result += label + " - ";

            if (!string.IsNullOrWhiteSpace(recipient))
                result += recipient + ", ";

            result += street;

            if (!string.IsNullOrWhiteSpace(city))
                result += ", " + city;

            if (!string.IsNullOrWhiteSpace(phone))
                result += " (" + phone + ")";

            return result.Trim().Trim(',');
        }

        private void SendAdminNotifications(SqlConnection con, SqlTransaction transaction, int orderId, decimal amount)
        {
            string adminQuery = "SELECT UserID FROM Users WHERE Role = 'admin'";

            using (SqlCommand cmd = new SqlCommand(adminQuery, con, transaction))
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                var adminIds = new System.Collections.Generic.List<int>();

                while (reader.Read())
                {
                    adminIds.Add(Convert.ToInt32(reader["UserID"]));
                }

                reader.Close();

                foreach (int adminId in adminIds)
                {
                    string insertNotif = @"
                        INSERT INTO Notifications
                        (UserID, Title, Message, Type, IsRead, CreatedAt)
                        VALUES
                        (@UserID, @Title, @Message, @Type, 0, GETDATE())";

                    using (SqlCommand notifCmd = new SqlCommand(insertNotif, con, transaction))
                    {
                        notifCmd.Parameters.AddWithValue("@UserID", adminId);
                        notifCmd.Parameters.AddWithValue("@Title", "New Order Received");
                        notifCmd.Parameters.AddWithValue("@Message", "Order #" + orderId + " has been placed. Amount: Rs. " + amount.ToString("0.00"));
                        notifCmd.Parameters.AddWithValue("@Type", "Order");
                        notifCmd.ExecuteNonQuery();
                    }
                }
            }
        }

        private void SendCustomerNotification(SqlConnection con, SqlTransaction transaction, int userId, string title, string message, string type)
        {
            string query = @"
                INSERT INTO Notifications
                (UserID, Title, Message, Type, IsRead, CreatedAt)
                VALUES
                (@UserID, @Title, @Message, @Type, 0, GETDATE())";

            using (SqlCommand cmd = new SqlCommand(query, con, transaction))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@Title", title);
                cmd.Parameters.AddWithValue("@Message", message);
                cmd.Parameters.AddWithValue("@Type", type);
                cmd.ExecuteNonQuery();
            }
        }
    }
}