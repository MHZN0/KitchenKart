using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace KitchenKart.Admin
{
    public partial class AddProduct : System.Web.UI.Page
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
            LoadCategories();
            LoadTopNotificationDot();
        }

        private void LoadTopNotificationDot()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT COUNT(*) FROM Notifications WHERE IsRead = 0";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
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

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
            lblMsg.Text = "";

            string productName = txtProductName.Text.Trim();
            string description = txtDescription.Text.Trim();
            string categoryId = ddlCategory.SelectedValue;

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

            if (!int.TryParse(txtStockQuantity.Text.Trim(), out int stock) || stock < 0)
            {
                lblMsg.Text = "Please enter a valid stock quantity.";
                return;
            }

            string imageUrl = "";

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
                    imgPreview.ImageUrl = imageUrl;
                    imgPreview.Visible = true;
                }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string query = @"
                        INSERT INTO Products (CategoryID, Name, Description, Price, Stock, ImageURL, CreatedAt)
                        VALUES (@CategoryID, @Name, @Description, @Price, @Stock, @ImageURL, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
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

                ClearForm();

                lblMsg.CssClass = "block mb-6 text-sm font-medium text-green-600";
                lblMsg.Text = "Product added successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mb-6 text-sm font-medium text-red-600";
                lblMsg.Text = "Error adding product: " + ex.Message;
            }
        }

        private void ClearForm()
        {
            txtProductName.Text = "";
            txtPrice.Text = "0.00";
            txtStockQuantity.Text = "0";
            txtDescription.Text = "";
            ddlCategory.SelectedIndex = 0;
            imgPreview.ImageUrl = "";
            imgPreview.Visible = false;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}