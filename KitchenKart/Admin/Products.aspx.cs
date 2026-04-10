using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.Admin
{
    public partial class Products : System.Web.UI.Page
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
            LoadCategoryDropdown();
            ddlSort.SelectedValue = "newest";
            LoadProducts();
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
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading filter categories: " + ex.Message;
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
                        WHERE 1 = 1";

                    if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                    {
                        query += " AND (p.Name LIKE @Search OR p.Description LIKE @Search)";
                    }

                    if (!string.IsNullOrWhiteSpace(ddlCategoryFilter.SelectedValue))
                    {
                        query += " AND p.CategoryID = @CategoryID";
                    }

                    if (!string.IsNullOrWhiteSpace(ddlStockFilter.SelectedValue))
                    {
                        switch (ddlStockFilter.SelectedValue)
                        {
                            case "in":
                                query += " AND p.Stock > 5";
                                break;
                            case "low":
                                query += " AND p.Stock BETWEEN 1 AND 5";
                                break;
                            case "out":
                                query += " AND p.Stock <= 0";
                                break;
                        }
                    }

                    switch (ddlSort.SelectedValue)
                    {
                        case "oldest":
                            query += " ORDER BY p.ProductID ASC";
                            break;
                        case "name_asc":
                            query += " ORDER BY p.Name ASC";
                            break;
                        case "name_desc":
                            query += " ORDER BY p.Name DESC";
                            break;
                        case "price_asc":
                            query += " ORDER BY p.Price ASC";
                            break;
                        case "price_desc":
                            query += " ORDER BY p.Price DESC";
                            break;
                        case "stock_asc":
                            query += " ORDER BY p.Stock ASC";
                            break;
                        case "stock_desc":
                            query += " ORDER BY p.Stock DESC";
                            break;
                        default:
                            query += " ORDER BY p.ProductID DESC";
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

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            gvProducts.DataSource = dt;
                            gvProducts.DataBind();

                            pnlNoProducts.Visible = dt.Rows.Count == 0;
                            lblFooterCount.Text = "Showing " + dt.Rows.Count + " product(s)";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error loading products: " + ex.Message;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void btnClearFilters_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlCategoryFilter.SelectedIndex = 0;
            ddlStockFilter.SelectedIndex = 0;
            ddlSort.SelectedValue = "newest";
            LoadProducts();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void ddlCategoryFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void gvProducts_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditProduct")
            {
                Response.Redirect("EditProduct.aspx?ProductID=" + e.CommandArgument);
            }
            else if (e.CommandName == "DeleteProduct")
            {
                DeleteProduct(Convert.ToInt32(e.CommandArgument));
                LoadProducts();
            }
        }

        private void DeleteProduct(int productId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string deleteCartItems = "DELETE FROM CartItems WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteCartItems, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteOrderItems = "DELETE FROM OrderItems WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteOrderItems, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteReviews = "DELETE FROM Reviews WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteReviews, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteProduct = "DELETE FROM Products WHERE ProductID = @ProductID";
                    using (SqlCommand cmd = new SqlCommand(deleteProduct, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-green-600";
                lblMsg.Text = "Product deleted successfully.";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "block mt-5 mb-5 text-sm font-medium text-red-600";
                lblMsg.Text = "Error deleting product: " + ex.Message;
            }
        }

        protected string GetStockText(int stock)
        {
            if (stock <= 0) return "OUT OF STOCK";
            if (stock <= 5) return "LOW STOCK";
            return "IN STOCK";
        }

        protected string GetStockBadgeClass(int stock)
        {
            if (stock <= 0)
                return "inline-flex items-center gap-2 px-3 py-1 rounded-lg bg-red-100 text-red-700 text-xs font-bold";
            if (stock <= 5)
                return "inline-flex items-center gap-2 px-3 py-1 rounded-lg bg-yellow-100 text-yellow-700 text-xs font-bold";

            return "inline-flex items-center gap-2 px-3 py-1 rounded-lg bg-green-100 text-green-700 text-xs font-bold";
        }

        protected string GetStockDotClass(int stock)
        {
            if (stock <= 0) return "w-2 h-2 rounded-full bg-red-500";
            if (stock <= 5) return "w-2 h-2 rounded-full bg-yellow-500";
            return "w-2 h-2 rounded-full bg-green-500";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Guest/Login.aspx");
        }
    }
}