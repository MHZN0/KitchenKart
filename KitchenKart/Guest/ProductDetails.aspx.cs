using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.Guest
{
    public partial class ProductDetails : System.Web.UI.Page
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

        private int ProductID
        {
            get
            {
                if (ViewState["ProductID"] != null)
                    return Convert.ToInt32(ViewState["ProductID"]);
                return 0;
            }
            set
            {
                ViewState["ProductID"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!int.TryParse(Request.QueryString["ProductID"], out int productId))
                {
                    Response.Redirect("BrowseProducts.aspx");
                    return;
                }

                ProductID = productId;
                LoadProductDetails();
                LoadReviews();
                SetupReviewForm();
            }
        }

        private void SetupReviewForm()
        {
            if (Session["UserID"] == null)
            {
                pnlReviewForm.Visible = false;
                pnlReviewLoginMsg.Visible = true;
            }
            else
            {
                pnlReviewForm.Visible = true;
                pnlReviewLoginMsg.Visible = false;
            }
        }

        private void LoadProductDetails()
        {
            lblMsg.Text = "";

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT 
                            p.ProductID,
                            p.Name,
                            p.Description,
                            p.Price,
                            p.Stock,
                            p.ImageURL,
                            c.Name AS CategoryName,
                            c.CategoryID
                        FROM Products p
                        LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
                        WHERE p.ProductID = @ProductID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string productName = reader["Name"] != DBNull.Value ? reader["Name"].ToString() : "Unnamed Product";
                                string description = reader["Description"] != DBNull.Value ? reader["Description"].ToString() : "No description available.";
                                decimal price = reader["Price"] != DBNull.Value ? Convert.ToDecimal(reader["Price"]) : 0m;
                                int stock = reader["Stock"] != DBNull.Value ? Convert.ToInt32(reader["Stock"]) : 0;
                                string imageUrl = reader["ImageURL"] != DBNull.Value ? reader["ImageURL"].ToString() : "../Images/system/no-image.png";
                                string categoryName = reader["CategoryName"] != DBNull.Value ? reader["CategoryName"].ToString() : "Category";

                                lblBreadcrumbName.Text = productName;
                                lblProductName.Text = productName;
                                lblDescription.Text = description;
                                lblOverview.Text = description;
                                lblPrice.Text = price.ToString("0.00");
                                lblCategory.Text = categoryName;

                                if (stock > 0)
                                {
                                    lblStock.Text = "In Stock (" + stock + ")";
                                    lblStock.CssClass = "font-semibold text-green-600";
                                    lblBadge.Text = "Available";
                                    lblBadge.CssClass = "inline-block px-3 sm:px-4 py-2 rounded-full bg-blue-100 text-blue-700 text-[11px] sm:text-xs font-bold tracking-widest uppercase";

                                    btnAddToCart.Enabled = true;
                                    btnBuyNow.Enabled = true;
                                    btnAddToCart.CssClass = "w-full rounded-2xl bg-blue-600 text-white py-3.5 sm:py-4 text-base sm:text-lg font-semibold hover:bg-blue-700 shadow-md cursor-pointer";
                                    btnBuyNow.CssClass = "w-full rounded-2xl border-2 border-blue-600 bg-white text-blue-600 py-3.5 sm:py-4 text-base sm:text-lg font-semibold hover:bg-blue-50 cursor-pointer";
                                }
                                else
                                {
                                    lblStock.Text = "Out of Stock";
                                    lblStock.CssClass = "font-semibold text-red-500";
                                    lblBadge.Text = "Out of Stock";
                                    lblBadge.CssClass = "inline-block px-3 sm:px-4 py-2 rounded-full bg-red-100 text-red-600 text-[11px] sm:text-xs font-bold tracking-widest uppercase";

                                    btnAddToCart.Enabled = false;
                                    btnBuyNow.Enabled = false;
                                    btnAddToCart.CssClass = "w-full rounded-2xl bg-slate-300 text-white py-3.5 sm:py-4 text-base sm:text-lg font-semibold cursor-not-allowed";
                                    btnBuyNow.CssClass = "w-full rounded-2xl border-2 border-slate-300 bg-slate-100 text-slate-400 py-3.5 sm:py-4 text-base sm:text-lg font-semibold cursor-not-allowed";
                                }

                                imgMainProduct.ImageUrl = string.IsNullOrWhiteSpace(imageUrl)
                                    ? "../Images/system/no-image.png"
                                    : imageUrl;

                                lnkCategory.Text = categoryName;
                                lnkCategory.NavigateUrl = "BrowseProducts.aspx";
                            }
                            else
                            {
                                Response.Redirect("BrowseProducts.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = "Error loading product details: " + ex.Message;
            }
        }

        private void LoadReviews()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string avgQuery = @"
                        SELECT 
                            ISNULL(AVG(CAST(Rating AS DECIMAL(10,2))), 0) AS AvgRating,
                            COUNT(*) AS ReviewCount
                        FROM Reviews
                        WHERE ProductID = @ProductID";

                    using (SqlCommand cmdAvg = new SqlCommand(avgQuery, con))
                    {
                        cmdAvg.Parameters.AddWithValue("@ProductID", ProductID);
                        con.Open();

                        using (SqlDataReader reader = cmdAvg.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                decimal avgRating = reader["AvgRating"] != DBNull.Value ? Convert.ToDecimal(reader["AvgRating"]) : 0m;
                                int reviewCount = reader["ReviewCount"] != DBNull.Value ? Convert.ToInt32(reader["ReviewCount"]) : 0;

                                lblAverageRating.Text = avgRating.ToString("0.0");
                                lblReviewCount.Text = reviewCount.ToString();
                            }
                        }

                        con.Close();
                    }

                    string reviewQuery = @"
                        SELECT 
                            r.ReviewID,
                            r.Rating,
                            r.Comment,
                            r.CreatedAt,
                            u.FullName
                        FROM Reviews r
                        INNER JOIN Users u ON r.UserID = u.UserID
                        WHERE r.ProductID = @ProductID
                        ORDER BY r.CreatedAt DESC";

                    using (SqlCommand cmd = new SqlCommand(reviewQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptReviews.DataSource = dt;
                            rptReviews.DataBind();
                            pnlNoReviews.Visible = dt.Rows.Count == 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = "Error loading reviews: " + ex.Message;
            }
        }

        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
            lblMsg.Text = "";

            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/Login.aspx");
                return;
            }

            if (!int.TryParse(ddlRating.SelectedValue, out int rating) || rating < 1 || rating > 5)
            {
                lblMsg.Text = "Please select a valid rating.";
                return;
            }

            string comment = txtReviewComment.Text.Trim();

            if (string.IsNullOrWhiteSpace(comment))
            {
                lblMsg.Text = "Please enter your review comment.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        INSERT INTO Reviews (ProductID, UserID, Rating, Comment, CreatedAt)
                        VALUES (@ProductID, @UserID, @Rating, @Comment, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));
                        cmd.Parameters.AddWithValue("@Rating", rating);
                        cmd.Parameters.AddWithValue("@Comment", comment);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ddlRating.SelectedIndex = 0;
                txtReviewComment.Text = "";

                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-green-600 break-words";
                lblMsg.Text = "Review submitted successfully.";

                LoadReviews();
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = "Error submitting review: " + ex.Message;
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/Login.aspx");
                return;
            }

            if (!int.TryParse(txtQuantity.Text.Trim(), out int quantity) || quantity <= 0)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = "Please enter a valid quantity.";
                return;
            }

            try
            {
                AddProductToCart(quantity);

                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-green-600 break-words";
                lblMsg.Text = "Product added to cart successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = ex.Message;
            }
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/Login.aspx");
                return;
            }

            if (!int.TryParse(txtQuantity.Text.Trim(), out int quantity) || quantity <= 0)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = "Please enter a valid quantity.";
                return;
            }

            try
            {
                AddProductToCart(quantity);
                Response.Redirect("~/User/ShoppingCart.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words";
                lblMsg.Text = ex.Message;
            }
        }

        private void AddProductToCart(int quantityToAdd)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                int userId = Convert.ToInt32(Session["UserID"]);
                int cartId = GetOrCreateCartId(con, userId);

                int stock = 0;
                string stockQuery = "SELECT Stock FROM Products WHERE ProductID = @ProductID";
                using (SqlCommand stockCmd = new SqlCommand(stockQuery, con))
                {
                    stockCmd.Parameters.AddWithValue("@ProductID", ProductID);
                    object stockResult = stockCmd.ExecuteScalar();

                    if (stockResult == null)
                        throw new Exception("Product not found.");

                    stock = Convert.ToInt32(stockResult);
                }

                string checkQuery = "SELECT CartItemID, Quantity FROM CartItems WHERE CartID = @CartID AND ProductID = @ProductID";
                using (SqlCommand cmdCheck = new SqlCommand(checkQuery, con))
                {
                    cmdCheck.Parameters.AddWithValue("@CartID", cartId);
                    cmdCheck.Parameters.AddWithValue("@ProductID", ProductID);

                    using (SqlDataReader reader = cmdCheck.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            int cartItemId = Convert.ToInt32(reader["CartItemID"]);
                            int existingQty = Convert.ToInt32(reader["Quantity"]);
                            reader.Close();

                            int newQty = existingQty + quantityToAdd;
                            if (newQty > stock)
                                throw new Exception("Requested quantity exceeds available stock.");

                            string updateQuery = "UPDATE CartItems SET Quantity = @Quantity WHERE CartItemID = @CartItemID";
                            using (SqlCommand cmdUpdate = new SqlCommand(updateQuery, con))
                            {
                                cmdUpdate.Parameters.AddWithValue("@Quantity", newQty);
                                cmdUpdate.Parameters.AddWithValue("@CartItemID", cartItemId);
                                cmdUpdate.ExecuteNonQuery();
                            }

                            return;
                        }
                    }
                }

                if (quantityToAdd > stock)
                    throw new Exception("Requested quantity exceeds available stock.");

                string insertQuery = "INSERT INTO CartItems (CartID, ProductID, Quantity) VALUES (@CartID, @ProductID, @Quantity)";
                using (SqlCommand cmdInsert = new SqlCommand(insertQuery, con))
                {
                    cmdInsert.Parameters.AddWithValue("@CartID", cartId);
                    cmdInsert.Parameters.AddWithValue("@ProductID", ProductID);
                    cmdInsert.Parameters.AddWithValue("@Quantity", quantityToAdd);
                    cmdInsert.ExecuteNonQuery();
                }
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
                    return Convert.ToInt32(result);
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