using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.User
{
    public partial class ShoppingCart : System.Web.UI.Page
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
                if (Request.QueryString["paid"] == "1")
                {
                    lblMsg.CssClass = "block mb-8 text-sm font-medium text-green-600";
                    lblMsg.Text = "Payment completed successfully.";
                }
                else
                {
                    lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                }

                LoadCart();
            }
        }

        private int GetUserID()
        {
            return Convert.ToInt32(Session["UserID"]);
        }

        private int GetOrCreateCartID(SqlConnection con)
        {
            string selectQuery = "SELECT CartID FROM Carts WHERE UserID = @UserID";
            using (SqlCommand cmd = new SqlCommand(selectQuery, con))
            {
                cmd.Parameters.AddWithValue("@UserID", GetUserID());
                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                    return Convert.ToInt32(result);
            }

            string insertQuery = "INSERT INTO Carts (UserID) VALUES (@UserID); SELECT SCOPE_IDENTITY();";
            using (SqlCommand cmd = new SqlCommand(insertQuery, con))
            {
                cmd.Parameters.AddWithValue("@UserID", GetUserID());
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        private void LoadCart()
        {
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
                            p.ProductID,
                            p.Name AS ProductName,
                            p.Description,
                            p.Price,
                            p.Stock,
                            ISNULL(p.ImageURL, '') AS ImageURL,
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

                            rptCartItems.DataSource = dt;
                            rptCartItems.DataBind();

                            bool hasItems = dt.Rows.Count > 0;
                            pnlEmptyCart.Visible = !hasItems;
                            btnCheckout.Visible = hasItems;

                            CalculateSummary(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading cart: " + ex.Message;
            }
        }

        private void CalculateSummary(DataTable dt)
        {
            decimal subtotal = 0m;

            foreach (DataRow row in dt.Rows)
            {
                subtotal += Convert.ToDecimal(row["ItemTotal"]);
            }

            decimal tax = Math.Round(subtotal * 0.01m, 2);
            decimal total = subtotal + tax;

            lblSubtotal.Text = "Rs. " + subtotal.ToString("0.00");
            lblTax.Text = "Rs. " + tax.ToString("0.00");
            lblTotal.Text = "Rs. " + total.ToString("0.00");
        }

        protected void rptCartItems_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int cartItemId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "IncreaseQty")
            {
                UpdateQuantity(cartItemId, 1);
            }
            else if (e.CommandName == "DecreaseQty")
            {
                UpdateQuantity(cartItemId, -1);
            }
            else if (e.CommandName == "RemoveItem")
            {
                RemoveCartItem(cartItemId);
            }

            LoadCart();
        }

        private void UpdateQuantity(int cartItemId, int change)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string getQuery = @"
                        SELECT ci.Quantity, p.Stock
                        FROM CartItems ci
                        INNER JOIN Products p ON ci.ProductID = p.ProductID
                        WHERE ci.CartItemID = @CartItemID";

                    int currentQty = 0;
                    int stock = 0;

                    using (SqlCommand cmd = new SqlCommand(getQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@CartItemID", cartItemId);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                currentQty = Convert.ToInt32(reader["Quantity"]);
                                stock = Convert.ToInt32(reader["Stock"]);
                            }
                            else
                            {
                                return;
                            }
                        }
                    }

                    int newQty = currentQty + change;

                    if (newQty <= 0)
                    {
                        RemoveCartItem(cartItemId);
                        return;
                    }

                    if (newQty > stock)
                    {
                        lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                        lblMsg.Text = "Cannot add more than available stock.";
                        return;
                    }

                    string updateQuery = "UPDATE CartItems SET Quantity = @Quantity WHERE CartItemID = @CartItemID";
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Quantity", newQty);
                        cmd.Parameters.AddWithValue("@CartItemID", cartItemId);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating quantity: " + ex.Message;
            }
        }

        private void RemoveCartItem(int cartItemId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "DELETE FROM CartItems WHERE CartItemID = @CartItemID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CartItemID", cartItemId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                lblMsg.Text = "Error removing item: " + ex.Message;
            }
        }

        protected void btnApplyPromo_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
            lblMsg.Text = "Promo code feature is not implemented yet.";
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    int cartId = GetOrCreateCartID(con);

                    string query = "SELECT COUNT(*) FROM CartItems WHERE CartID = @CartID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CartID", cartId);

                        int itemCount = Convert.ToInt32(cmd.ExecuteScalar());

                        if (itemCount <= 0)
                        {
                            lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                            lblMsg.Text = "Your cart is empty. Please add items before proceeding to checkout.";
                            return;
                        }
                    }
                }

                Response.Redirect("~/User/Checkout.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-8 text-sm font-medium text-red-600";
                lblMsg.Text = "Error proceeding to checkout: " + ex.Message;
            }
        }
    }
}