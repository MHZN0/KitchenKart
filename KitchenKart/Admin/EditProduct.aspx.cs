using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace KitchenKart.Admin
{
    public partial class EditProduct : System.Web.UI.Page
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
            if (!IsAdminLoggedIn())
            {
                Response.Redirect("~/Guest/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (lblAdminName != null)
                {
                    lblAdminName.Text = Session["FullName"] != null ? Session["FullName"].ToString() : "Admin";
                }

                LoadPageData();
            }
        }

        private bool IsAdminLoggedIn()
        {
            if (Session["UserID"] == null || Session["Role"] == null)
                return false;

            return Session["Role"].ToString().Trim().Equals("admin", StringComparison.OrdinalIgnoreCase);
        }

        protected void LoadPageData()
        {
            if (!int.TryParse(Request.QueryString["ProductID"], out int productId))
            {
                Response.Redirect("Products.aspx");
                return;
            }

            ProductID = productId;
            hfProductID.Value = productId.ToString();

            LoadCategories();
            LoadProduct();
            LoadTopNotificationDot();
        }

        private void LoadTopNotificationDot()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT COUNT(*) FROM Notifications WHERE IsRead = 0 AND UserID = @UserID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));
                        con.Open();
                        int count = Convert.ToInt32(cmd.ExecuteScalar());
                        pnlTopNotifDot.Visible = count > 0;
                    }
                }
            }
            catch
            {
                pnlTopNotifDot.Visible = false;
            }
        }

        private void LoadCategories()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT CategoryID, Name FROM Categories ORDER BY Name";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        ddlCategory.DataSource = cmd.ExecuteReader();
                        ddlCategory.DataTextField = "Name";
                        ddlCategory.DataValueField = "CategoryID";
                        ddlCategory.DataBind();
                    }
                }

                ddlCategory.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select Category", ""));
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading categories: " + ex.Message;
            }
        }

        private void LoadProduct()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT ProductID, CategoryID, Name, Description, Price, Stock, ImageURL
                        FROM Products
                        WHERE ProductID = @ProductID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtProductName.Text = reader["Name"] != DBNull.Value ? reader["Name"].ToString() : "";
                                txtPrice.Text = reader["Price"] != DBNull.Value ? Convert.ToDecimal(reader["Price"]).ToString("0.00") : "0.00";
                                txtStock.Text = reader["Stock"] != DBNull.Value ? reader["Stock"].ToString() : "0";
                                txtDescription.Text = reader["Description"] != DBNull.Value ? reader["Description"].ToString() : "";

                                string categoryId = reader["CategoryID"] != DBNull.Value ? reader["CategoryID"].ToString() : "";
                                if (ddlCategory.Items.FindByValue(categoryId) != null)
                                {
                                    ddlCategory.SelectedValue = categoryId;
                                }

                                string imageUrl = reader["ImageURL"] != DBNull.Value ? reader["ImageURL"].ToString() : "";
                                hfCurrentImageUrl.Value = imageUrl;

                                if (!string.IsNullOrWhiteSpace(imageUrl))
                                {
                                    imgProduct.ImageUrl = ResolveUrl(imageUrl);
                                }
                                else
                                {
                                    imgProduct.ImageUrl = ResolveUrl("~/Images/system/no-image.png");
                                }
                            }
                            else
                            {
                                Response.Redirect("Products.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading product: " + ex.Message;
            }
        }

        protected void btnUpdateProduct_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string productName = txtProductName.Text.Trim();
            string description = txtDescription.Text.Trim();
            string categoryId = ddlCategory.SelectedValue;
            string imageUrl = hfCurrentImageUrl.Value;

            if (string.IsNullOrWhiteSpace(productName) ||
                string.IsNullOrWhiteSpace(description) ||
                string.IsNullOrWhiteSpace(categoryId))
            {
                lblMsg.Text = "Please fill in all required fields.";
                return;
            }

            if (!decimal.TryParse(txtPrice.Text.Trim(), out decimal price) || price < 0)
            {
                lblMsg.Text = "Please enter a valid price.";
                return;
            }

            if (!int.TryParse(txtStock.Text.Trim(), out int stock) || stock < 0)
            {
                lblMsg.Text = "Please enter a valid stock quantity.";
                return;
            }

            try
            {
                if (fuProductImage.HasFile)
                {
                    string extension = Path.GetExtension(fuProductImage.FileName).ToLower();

                    if (extension != ".jpg" && extension != ".jpeg" && extension != ".png")
                    {
                        lblMsg.Text = "Only JPG, JPEG, and PNG files are allowed.";
                        return;
                    }

                    if (fuProductImage.PostedFile.ContentLength > 10 * 1024 * 1024)
                    {
                        lblMsg.Text = "Image size must be 10MB or less.";
                        return;
                    }

                    string uploadsFolder = Server.MapPath("~/Images/products/");
                    if (!Directory.Exists(uploadsFolder))
                    {
                        Directory.CreateDirectory(uploadsFolder);
                    }

                    string fileName = Guid.NewGuid().ToString("N") + extension;
                    string fullPath = Path.Combine(uploadsFolder, fileName);

                    fuProductImage.SaveAs(fullPath);
                    imageUrl = "~/Images/products/" + fileName;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string query = @"
                        UPDATE Products
                        SET CategoryID = @CategoryID,
                            Name = @Name,
                            Description = @Description,
                            Price = @Price,
                            Stock = @Stock,
                            ImageURL = @ImageURL
                        WHERE ProductID = @ProductID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        cmd.Parameters.AddWithValue("@CategoryID", Convert.ToInt32(categoryId));
                        cmd.Parameters.AddWithValue("@Name", productName);
                        cmd.Parameters.AddWithValue("@Description", description);
                        cmd.Parameters.AddWithValue("@Price", price);
                        cmd.Parameters.AddWithValue("@Stock", stock);

                        if (string.IsNullOrWhiteSpace(imageUrl))
                            cmd.Parameters.AddWithValue("@ImageURL", DBNull.Value);
                        else
                            cmd.Parameters.AddWithValue("@ImageURL", imageUrl);

                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Products.aspx?updated=1");
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error updating product: " + ex.Message;
            }
        }

        protected void btnDeleteProduct_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string deleteCartItems = "DELETE FROM CartItems WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteCartItems, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteOrderItems = "DELETE FROM OrderItems WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteOrderItems, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteReviews = "DELETE FROM Reviews WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteReviews, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteProduct = "DELETE FROM Products WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteProduct, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", ProductID);
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Products.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error deleting product: " + ex.Message;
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