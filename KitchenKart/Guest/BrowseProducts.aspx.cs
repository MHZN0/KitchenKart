using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.Guest
{
    public partial class BrowseProducts : System.Web.UI.Page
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
                LoadCategoryDropdown();
                ddlSort.SelectedValue = "newest";
                LoadProducts();
            }
        }

        private void LoadCategoryDropdown()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT CategoryID, Name FROM Categories ORDER BY Name";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlCategoryFilter.DataSource = dt;
                            ddlCategoryFilter.DataTextField = "Name";
                            ddlCategoryFilter.DataValueField = "CategoryID";
                            ddlCategoryFilter.DataBind();

                            ddlCategoryFilter.Items.Insert(0, new System.Web.UI.WebControls.ListItem("All Categories", ""));
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading categories: " + ex.Message;
            }
        }

        private void LoadProducts()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT ProductID, CategoryID, Name, Description, Price, Stock, ImageURL, CreatedAt
                        FROM Products
                        WHERE 1 = 1";

                    if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                    {
                        query += " AND (Name LIKE @Search OR Description LIKE @Search)";
                    }

                    if (!string.IsNullOrWhiteSpace(ddlCategoryFilter.SelectedValue))
                    {
                        query += " AND CategoryID = @CategoryID";
                    }

                    if (!string.IsNullOrWhiteSpace(txtMinPrice.Text))
                    {
                        query += " AND Price >= @MinPrice";
                    }

                    if (!string.IsNullOrWhiteSpace(txtMaxPrice.Text))
                    {
                        query += " AND Price <= @MaxPrice";
                    }

                    if (chkInStock.Checked)
                    {
                        query += " AND Stock > 0";
                    }

                    switch (ddlSort.SelectedValue)
                    {
                        case "price_asc":
                            query += " ORDER BY Price ASC";
                            break;

                        case "price_desc":
                            query += " ORDER BY Price DESC";
                            break;

                        case "name_asc":
                            query += " ORDER BY Name ASC";
                            break;

                        case "name_desc":
                            query += " ORDER BY Name DESC";
                            break;

                        default:
                            query += " ORDER BY CreatedAt DESC";
                            break;
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
                        }

                        if (!string.IsNullOrWhiteSpace(ddlCategoryFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", Convert.ToInt32(ddlCategoryFilter.SelectedValue));
                        }

                        if (!string.IsNullOrWhiteSpace(txtMinPrice.Text))
                        {
                            decimal minPrice;
                            if (decimal.TryParse(txtMinPrice.Text.Trim(), out minPrice))
                            {
                                cmd.Parameters.AddWithValue("@MinPrice", minPrice);
                            }
                        }

                        if (!string.IsNullOrWhiteSpace(txtMaxPrice.Text))
                        {
                            decimal maxPrice;
                            if (decimal.TryParse(txtMaxPrice.Text.Trim(), out maxPrice))
                            {
                                cmd.Parameters.AddWithValue("@MaxPrice", maxPrice);
                            }
                        }

                        con.Open();

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptProducts.DataSource = dt;
                            rptProducts.DataBind();

                            pnlNoProducts.Visible = dt.Rows.Count == 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading products: " + ex.Message;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void ddlSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void ddlCategoryFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void btnClearFilters_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            txtMinPrice.Text = "";
            txtMaxPrice.Text = "";
            chkInStock.Checked = false;
            ddlSort.SelectedValue = "newest";
            ddlCategoryFilter.SelectedIndex = 0;

            lblMsg.Text = "";
            LoadProducts();
        }

        protected void rptProducts_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int productId = Convert.ToInt32(e.CommandArgument);

                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Guest/Login.aspx");
                    return;
                }

                AddProductToCart(productId);
                LoadProducts();
            }
        }

        private void AddProductToCart(int productId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    int userId = Convert.ToInt32(Session["UserID"]);
                    int cartId = GetOrCreateCartId(con, userId);

                    string checkQuery = "SELECT CartItemID, Quantity FROM CartItems WHERE CartID = @CartID AND ProductID = @ProductID";

                    using (SqlCommand cmdCheck = new SqlCommand(checkQuery, con))
                    {
                        cmdCheck.Parameters.AddWithValue("@CartID", cartId);
                        cmdCheck.Parameters.AddWithValue("@ProductID", productId);

                        using (SqlDataReader reader = cmdCheck.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                int cartItemId = Convert.ToInt32(reader["CartItemID"]);
                                int quantity = Convert.ToInt32(reader["Quantity"]);
                                reader.Close();

                                string updateQuery = "UPDATE CartItems SET Quantity = @Quantity WHERE CartItemID = @CartItemID";

                                using (SqlCommand cmdUpdate = new SqlCommand(updateQuery, con))
                                {
                                    cmdUpdate.Parameters.AddWithValue("@Quantity", quantity + 1);
                                    cmdUpdate.Parameters.AddWithValue("@CartItemID", cartItemId);
                                    cmdUpdate.ExecuteNonQuery();
                                }

                                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                                lblMsg.Text = "Product quantity updated in cart.";
                                return;
                            }
                        }
                    }

                    string insertQuery = "INSERT INTO CartItems (CartID, ProductID, Quantity) VALUES (@CartID, @ProductID, @Quantity)";

                    using (SqlCommand cmdInsert = new SqlCommand(insertQuery, con))
                    {
                        cmdInsert.Parameters.AddWithValue("@CartID", cartId);
                        cmdInsert.Parameters.AddWithValue("@ProductID", productId);
                        cmdInsert.Parameters.AddWithValue("@Quantity", 1);
                        cmdInsert.ExecuteNonQuery();
                    }

                    lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                    lblMsg.Text = "Product added to cart successfully.";
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error adding to cart: " + ex.Message;
            }
        }

        private int GetOrCreateCartId(SqlConnection con, int userId)
        {
            string selectQuery = "SELECT CartID FROM Carts WHERE UserID = @UserID";

            using (SqlCommand cmd = new SqlCommand(selectQuery, con))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    return Convert.ToInt32(result);
                }
            }

            string insertQuery = "INSERT INTO Carts (UserID) VALUES (@UserID); SELECT SCOPE_IDENTITY();";

            using (SqlCommand cmd = new SqlCommand(insertQuery, con))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }
    }
}