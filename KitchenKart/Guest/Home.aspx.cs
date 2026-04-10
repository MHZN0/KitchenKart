using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.Guest
{
    public partial class Home : System.Web.UI.Page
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
                SetUserSection();
                LoadHomeStats();
                LoadRandomProducts();
            }
        }

        private void SetUserSection()
        {
            if (Session["UserID"] != null && Session["FullName"] != null)
            {
                string fullName = Session["FullName"].ToString();
                string role = Session["Role"] != null ? Session["Role"].ToString().ToLower() : "";

                lblWelcome.Text = "Welcome back, " + fullName + "!";

                if (role == "admin")
                {
                    lnkSecondAction.Text = "Go to Dashboard";
                    lnkSecondAction.NavigateUrl = "~/Admin/Dashboard.aspx";
                }
                else
                {
                    lnkSecondAction.Text = "My Account";
                    lnkSecondAction.NavigateUrl = "~/User/Profile.aspx";
                }
            }
            else
            {
                lblWelcome.Text = "";
                lnkSecondAction.Text = "Join KitchenKart";
                lnkSecondAction.NavigateUrl = "~/Guest/Register.aspx";
            }
        }

        private void LoadHomeStats()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    litProductCount.Text = GetProductCount(con) + "+";
                    litBrandCount.Text = GetBrandCount(con) + "+";
                    litRating.Text = GetAverageRating(con);
                }
            }
            catch
            {
                litProductCount.Text = "50+";
                litBrandCount.Text = "120+";
                litRating.Text = "4.9/5";
            }
        }

        private void LoadRandomProducts()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT TOP 4
                            ProductID,
                            Name AS ProductName,
                            Price,
                            Description,
                            ImageURL AS Image
                        FROM Products
                        WHERE Stock > 0
                        ORDER BY NEWID()";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptRandomProducts.DataSource = dt;
                            rptRandomProducts.DataBind();

                            pnlNoRandomProducts.Visible = dt.Rows.Count == 0;
                        }
                    }
                }
            }
            catch
            {
                pnlNoRandomProducts.Visible = true;
            }
        }

        private int GetProductCount(SqlConnection con)
        {
            string query = "SELECT COUNT(*) FROM Products";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                object result = cmd.ExecuteScalar();
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }

        private int GetBrandCount(SqlConnection con)
        {
            return 0;
        }

        private string GetAverageRating(SqlConnection con)
        {
            string query = "SELECT ISNULL(CAST(AVG(CAST(Rating AS DECIMAL(10,2))) AS DECIMAL(10,1)), 0) FROM Reviews";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                object result = cmd.ExecuteScalar();

                if (result == null || result == DBNull.Value)
                    return "0.0/5";

                decimal rating = Convert.ToDecimal(result);
                return rating.ToString("0.0") + "/5";
            }
        }

        public string GetShortDescription(object descriptionObj)
        {
            if (descriptionObj == null || descriptionObj == DBNull.Value)
                return "Fresh and quality product available now.";

            string description = descriptionObj.ToString().Trim();

            if (string.IsNullOrWhiteSpace(description))
                return "Fresh and quality product available now.";

            if (description.Length > 80)
                return description.Substring(0, 80) + "...";

            return description;
        }
    }
}