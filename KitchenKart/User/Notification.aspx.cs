using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace KitchenKart.User
{
    public partial class Notification : System.Web.UI.Page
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

        private string CurrentFilter
        {
            get
            {
                return ViewState["CurrentFilter"] != null
                    ? ViewState["CurrentFilter"].ToString()
                    : "All";
            }
            set
            {
                ViewState["CurrentFilter"] = value;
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
                CurrentFilter = "All";
                LoadNotifications();
                SetActiveTab();
            }
        }

        private int GetUserID()
        {
            return Convert.ToInt32(Session["UserID"]);
        }

        private void LoadNotifications()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"
                        SELECT NotificationID, Title, Message, Type, CreatedAt, IsRead
                        FROM Notifications
                        WHERE UserID = @UserID";

                    if (CurrentFilter == "Order")
                    {
                        query += " AND Type = 'Order'";
                    }
                    else if (CurrentFilter == "Promotion")
                    {
                        query += " AND Type = 'Promotion'";
                    }
                    else if (CurrentFilter == "Account")
                    {
                        query += " AND Type = 'Account'";
                    }

                    query += " ORDER BY CreatedAt DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptNotifications.DataSource = dt;
                            rptNotifications.DataBind();
                        }
                    }
                }
            }
            catch
            {
            }
        }

        protected void btnMarkAll_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "UPDATE Notifications SET IsRead = 1 WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", GetUserID());
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                LoadNotifications();
            }
            catch
            {
            }
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            CurrentFilter = "All";
            LoadNotifications();
            SetActiveTab();
        }

        protected void btnOrders_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Order";
            LoadNotifications();
            SetActiveTab();
        }

        protected void btnPromo_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Promotion";
            LoadNotifications();
            SetActiveTab();
        }

        protected void btnAccount_Click(object sender, EventArgs e)
        {
            CurrentFilter = "Account";
            LoadNotifications();
            SetActiveTab();
        }

        private void SetActiveTab()
        {
            string activeClass = "px-2 pb-4 text-blue-600 font-semibold border-b-2 border-blue-600 bg-transparent";
            string inactiveClass = "px-2 pb-4 text-slate-500 font-medium bg-transparent hover:text-slate-700";

            btnAll.CssClass = inactiveClass;
            btnOrders.CssClass = inactiveClass;
            btnPromo.CssClass = inactiveClass;
            btnAccount.CssClass = inactiveClass;

            switch (CurrentFilter)
            {
                case "Order":
                    btnOrders.CssClass = activeClass;
                    break;

                case "Promotion":
                    btnPromo.CssClass = activeClass;
                    break;

                case "Account":
                    btnAccount.CssClass = activeClass;
                    break;

                default:
                    btnAll.CssClass = activeClass;
                    break;
            }
        }
    }
}