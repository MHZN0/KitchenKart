<%@ Page Title="Manage Products"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Products.aspx.cs"
    Inherits="KitchenKart.Admin.Products" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Manage Products</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
</head>

<body class="bg-[#f6f8fb]">
    <form id="form1" runat="server">

        <section class="min-h-screen">

            <div id="sidebarOverlay"
                class="fixed inset-0 bg-black/40 z-40 hidden lg:hidden"
                onclick="closeSidebar()">
            </div>

            <aside id="adminSidebar"
                class="fixed left-0 top-0 w-[260px] h-screen bg-[#081531] text-white flex flex-col justify-between z-50 -translate-x-full lg:translate-x-0 transition-transform duration-300">

                <div>
                    <div class="px-6 py-6 border-b border-white/10">
                        <div class="flex items-center gap-3">
                            <div class="w-10 h-10 rounded-xl bg-blue-600 flex items-center justify-center text-white">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-6 h-6"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor"
                                    stroke-width="2">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M8 7V3m8 4V3M4 11h16M5 21h14a1 1 0 001-1V8a1 1 0 00-1-1H5a1 1 0 00-1 1v12a1 1 0 001 1z" />
                                </svg>
                            </div>

                            <div>
                                <h1 class="text-lg font-bold leading-none">KitchenKart</h1>
                                <p class="text-xs text-white/60 mt-1">Admin Console</p>
                            </div>
                        </div>
                    </div>

                    <nav class="p-4 space-y-2">
                        <a href="Dashboard.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">Dashboard
                        </a>

                        <a href="Orders.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">All Orders
                        </a>

                        <a href="Products.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">All Products
                        </a>

                        <a href="Users.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">Users
                        </a>

                        <a href="Reports.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">Reports
                        </a>

                        <a href="Settings.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">Settings
                        </a>
                    </nav>
                </div>

                <div class="p-4">
                    <asp:Button ID="btnLogout" runat="server"
                        Text="Logout"
                        OnClick="btnLogout_Click"
                        CssClass="w-full bg-white/5 py-3 rounded-xl text-sm font-medium hover:bg-white/10 cursor-pointer transition" />
                </div>
            </aside>

            <div class="fixed top-0 left-0 lg:left-[260px] right-0 bg-white border-b px-4 sm:px-6 lg:px-8 py-4 flex items-center justify-between z-30">

                <div class="flex items-center gap-3 sm:gap-4 min-w-0">
                    <button type="button"
                        class="lg:hidden p-2 rounded-lg hover:bg-slate-100 shrink-0"
                        onclick="openSidebar()"
                        aria-label="Open menu">
                        <svg xmlns="http://www.w3.org/2000/svg"
                            class="w-6 h-6 text-slate-700"
                            fill="none"
                            viewBox="0 0 24 24"
                            stroke="currentColor"
                            stroke-width="2">
                            <path stroke-linecap="round"
                                stroke-linejoin="round"
                                d="M4 6h16M4 12h16M4 18h16" />
                        </svg>
                    </button>

                    <h2 class="text-base sm:text-lg lg:text-xl font-semibold text-slate-900 truncate">Product Management
                    </h2>
                </div>

                <div class="flex items-center gap-3 sm:gap-4 lg:gap-6 shrink-0">
                    <asp:HyperLink ID="lnkNotifications" runat="server"
                        NavigateUrl="~/Admin/Notifications.aspx"
                        CssClass="relative text-slate-500 hidden sm:block hover:text-blue-600">
                        <svg xmlns="http://www.w3.org/2000/svg"
                            class="w-6 h-6"
                            fill="none"
                            viewBox="0 0 24 24"
                            stroke="currentColor">
                            <path stroke-linecap="round"
                                stroke-linejoin="round"
                                stroke-width="2"
                                d="M15 17h5l-1.4-1.4A2 2 0 0118 14.16V11a6 6 0 10-12 0v3.16c0 .53-.21 1.04-.6 1.44L4 17h5m6 0a3 3 0 11-6 0" />
                        </svg>
                        <asp:Panel ID="pnlTopNotifDot" runat="server"
                            CssClass="absolute top-0 right-0 w-2 h-2 bg-red-500 rounded-full"
                            Visible="false">
                        </asp:Panel>
                    </asp:HyperLink>

                    <div class="hidden sm:block h-8 w-px bg-slate-200"></div>

                    <div class="flex items-center gap-3">
                        <div class="text-right hidden sm:block">
                            <p class="text-sm font-semibold text-slate-800">
                                <asp:Label ID="lblAdminName" runat="server" Text="Admin User"></asp:Label>
                            </p>
                            <p class="text-xs text-slate-500">Super Administrator</p>
                        </div>

                        <img src="../Images/system/admin-avatar.png"
                            class="w-9 h-9 sm:w-10 sm:h-10 rounded-full object-cover border border-slate-200"
                            alt="Admin" />
                    </div>
                </div>
            </div>

            <main class="lg:ml-[260px] pt-[77px] sm:pt-[81px] min-h-screen">
                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10">

                    <div class="flex flex-col xl:flex-row xl:items-start xl:justify-between gap-5 sm:gap-6">
                        <div>
                            <h1 class="text-2xl sm:text-3xl font-bold text-slate-900">Product Inventory</h1>
                            <p class="mt-2 text-slate-500 text-base sm:text-lg">
                                View and update your product catalog information
                            </p>
                        </div>

                        <a href="AddProduct.aspx"
                            class="inline-flex items-center justify-center gap-3 px-6 sm:px-7 py-3.5 sm:py-4 rounded-2xl bg-blue-600 text-white font-semibold text-base sm:text-lg hover:bg-blue-700 shadow-sm w-full sm:w-auto">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-5 h-5 sm:w-6 sm:h-6"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor"
                                stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4" />
                            </svg>
                            Add Product
                        </a>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mt-5 mb-5 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="mt-4 bg-white border border-slate-200 rounded-[1.5rem] p-4 sm:p-5 shadow-sm">
                        <div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-5 gap-3 sm:gap-4">

                            <div class="flex items-center bg-white border border-slate-200 rounded-2xl px-4 py-3">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-5 h-5 sm:w-6 sm:h-6 text-slate-400 mr-3 shrink-0"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor"
                                    stroke-width="2">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35m1.85-5.15a7 7 0 11-14 0 7 7 0 0114 0z" />
                                </svg>

                                <asp:TextBox ID="txtSearch" runat="server"
                                    placeholder="Search product..."
                                    CssClass="w-full outline-none text-slate-700 placeholder-slate-400 bg-transparent text-sm sm:text-base" />
                            </div>

                            <asp:DropDownList ID="ddlCategoryFilter" runat="server"
                                AutoPostBack="true"
                                OnSelectedIndexChanged="ddlCategoryFilter_SelectedIndexChanged"
                                CssClass="w-full border border-slate-200 rounded-2xl px-4 py-3 bg-white text-slate-700 text-sm sm:text-base outline-none focus:ring-2 focus:ring-blue-500">
                            </asp:DropDownList>

                            <asp:DropDownList ID="ddlStockFilter" runat="server"
                                CssClass="w-full border border-slate-200 rounded-2xl px-4 py-3 bg-white text-slate-700 text-sm sm:text-base outline-none focus:ring-2 focus:ring-blue-500">
                                <asp:ListItem Text="All Stock Status" Value=""></asp:ListItem>
                                <asp:ListItem Text="In Stock" Value="in"></asp:ListItem>
                                <asp:ListItem Text="Low Stock" Value="low"></asp:ListItem>
                                <asp:ListItem Text="Out of Stock" Value="out"></asp:ListItem>
                            </asp:DropDownList>

                            <asp:DropDownList ID="ddlSort" runat="server"
                                CssClass="w-full border border-slate-200 rounded-2xl px-4 py-3 bg-white text-slate-700 text-sm sm:text-base outline-none focus:ring-2 focus:ring-blue-500">
                                <asp:ListItem Text="Newest First" Value="newest"></asp:ListItem>
                                <asp:ListItem Text="Oldest First" Value="oldest"></asp:ListItem>
                                <asp:ListItem Text="Name A-Z" Value="name_asc"></asp:ListItem>
                                <asp:ListItem Text="Name Z-A" Value="name_desc"></asp:ListItem>
                                <asp:ListItem Text="Price Low-High" Value="price_asc"></asp:ListItem>
                                <asp:ListItem Text="Price High-Low" Value="price_desc"></asp:ListItem>
                                <asp:ListItem Text="Stock Low-High" Value="stock_asc"></asp:ListItem>
                                <asp:ListItem Text="Stock High-Low" Value="stock_desc"></asp:ListItem>
                            </asp:DropDownList>

                            <div class="flex flex-col sm:flex-row gap-3">
                                <asp:Button ID="btnSearch" runat="server"
                                    Text="Apply"
                                    OnClick="btnSearch_Click"
                                    CssClass="w-full sm:w-auto px-6 py-3 rounded-2xl bg-blue-600 text-white font-semibold hover:bg-blue-700 cursor-pointer" />

                                <asp:Button ID="btnClearFilters" runat="server"
                                    Text="Clear"
                                    OnClick="btnClearFilters_Click"
                                    CssClass="w-full sm:w-auto px-6 py-3 rounded-2xl bg-slate-200 text-slate-800 font-semibold hover:bg-slate-300 cursor-pointer" />
                            </div>
                        </div>
                    </div>

                    <div class="mt-7 bg-white border border-slate-200 rounded-xl shadow-sm">
                        <div class="overflow-x-auto">
                            <asp:GridView ID="gvProducts" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="w-full text-left min-w-[980px]"
                                GridLines="None"
                                ShowHeader="true"
                                OnRowCommand="gvProducts_RowCommand"
                                DataKeyNames="ProductID">
                                <HeaderStyle CssClass="bg-slate-50 text-slate-500 text-xs uppercase tracking-widest" />
                                <RowStyle CssClass="border-t border-slate-100 text-sm" />

                                <Columns>
                                    <asp:TemplateField HeaderText="Product Image">
                                        <ItemTemplate>
                                            <div class="px-7 py-5">
                                                <div class="w-14 h-14 rounded-2xl overflow-hidden border border-slate-200 bg-slate-50">
                                                    <img src='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("ImageURL"))) ? "../Images/system/no-image.png" : ResolveUrl(Convert.ToString(Eval("ImageURL"))) %>'
                                                        alt="Product"
                                                        class="w-full h-full object-cover" />
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Product Name">
                                        <ItemTemplate>
                                            <div class="px-7 py-5 font-semibold text-slate-900 text-lg">
                                                <%# Eval("Name") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="SKU">
                                        <ItemTemplate>
                                            <div class="px-7 py-5 text-slate-500">
                                                KK-<%# Eval("ProductID") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Category">
                                        <ItemTemplate>
                                            <div class="px-7 py-5">
                                                <span class="px-3 py-1 rounded-lg bg-blue-50 text-blue-600 text-xs font-bold uppercase">
                                                    <%# Eval("CategoryName") %>
                                                </span>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Price">
                                        <ItemTemplate>
                                            <div class="px-7 py-5 font-semibold text-slate-900 text-lg">
                                                Rs <%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Stock Status">
                                        <ItemTemplate>
                                            <div class="px-7 py-5">
                                                <span class='<%# GetStockBadgeClass(Convert.ToInt32(Eval("Stock"))) %>'>
                                                    <span class='<%# GetStockDotClass(Convert.ToInt32(Eval("Stock"))) %>'></span>
                                                    <%# GetStockText(Convert.ToInt32(Eval("Stock"))) %>
                                                </span>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <div class="px-7 py-5 text-right">
                                                <div class="inline-flex items-center gap-4 text-slate-400">
                                                    <div class="px-7 py-5 flex items-center gap-3">

                                                        <asp:LinkButton ID="btnEdit" runat="server"
                                                            CommandName="EditProduct"
                                                            CommandArgument='<%# Eval("ProductID") %>'
                                                            CausesValidation="false"
                                                            CssClass="px-4 py-2 rounded-lg bg-blue-100 text-blue-700 text-sm font-semibold hover:bg-blue-200 transition">
                                                            Edit
                                                        </asp:LinkButton>

                                                        <asp:LinkButton ID="btnDelete" runat="server"
                                                            CommandName="DeleteProduct"
                                                            CommandArgument='<%# Eval("ProductID") %>'
                                                            CausesValidation="false"
                                                            OnClientClick="return confirm('Are you sure you want to delete this product?');"
                                                            CssClass="px-4 py-2 rounded-lg bg-red-100 text-red-700 text-sm font-semibold hover:bg-red-200 transition">
                                                            Delete
                                                        </asp:LinkButton>

                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>

                        <asp:Panel ID="pnlNoProducts" runat="server" Visible="false"
                            CssClass="p-10 text-center text-slate-500">
                            No products found.
                        </asp:Panel>

                        <div class="px-5 sm:px-7 py-5 border-t border-slate-100 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 text-sm">
                            <p class="text-slate-500">
                                <asp:Label ID="lblFooterCount" runat="server" Text="Showing 0 products"></asp:Label>
                            </p>

                            <div class="flex items-center gap-3">
                                <asp:Button ID="btnRefresh" runat="server"
                                    Text="Refresh"
                                    OnClick="btnRefresh_Click"
                                    CssClass="px-5 py-2 rounded-xl border border-slate-200 text-slate-700 hover:bg-slate-50 cursor-pointer" />
                            </div>
                        </div>
                    </div>
                </div>
            </main>

        </section>

    </form>

    <script>
        function openSidebar() {
            document.getElementById("adminSidebar").classList.remove("-translate-x-full");
            document.getElementById("sidebarOverlay").classList.remove("hidden");
        }

        function closeSidebar() {
            document.getElementById("adminSidebar").classList.add("-translate-x-full");
            document.getElementById("sidebarOverlay").classList.add("hidden");
        }
    </script>
</body>
</html>
