<%@ Page Title="Reports"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Reports.aspx.cs"
    Inherits="KitchenKart.Admin.Reports" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Reports</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
</head>

<body class="bg-[#f6f8fb]">
    <form id="form1" runat="server">

        <section class="min-h-screen">

            <!-- Mobile Overlay -->
            <div id="sidebarOverlay"
                class="fixed inset-0 bg-black/40 z-40 hidden lg:hidden"
                onclick="closeSidebar()"></div>

            <!-- Sidebar -->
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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Dashboard
                        </a>

                        <a href="Orders.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            All Orders
                        </a>

                        <a href="Products.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            All Products
                        </a>

                        <a href="Users.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Users
                        </a>

                        <a href="Reports.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">
                            Reports
                        </a>

                        <a href="Settings.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Settings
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

            <!-- Top Bar -->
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

                    <h2 class="text-base sm:text-lg lg:text-xl font-semibold text-slate-900 truncate">
                        Reports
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
                            Visible="false"></asp:Panel>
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
                            class="w-10 h-10 rounded-full object-cover border border-slate-200"
                            alt="Admin" />
                    </div>
                </div>
            </div>

            <!-- Main Content -->
            <main class="lg:ml-[260px] pt-[77px] sm:pt-[81px] min-h-screen">
                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10">

                    <div class="flex flex-col xl:flex-row xl:items-start xl:justify-between gap-6">
                        <div>
                            <h1 class="text-3xl font-bold text-slate-900">Reports & Analytics</h1>
                            <p class="mt-2 text-sm text-slate-500">
                                Review performance, sales, activity, and customer trends.
                            </p>
                        </div>

                        <div class="flex flex-col sm:flex-row sm:items-end gap-4 flex-wrap">
                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">From Date</label>
                                <asp:TextBox ID="txtFromDate" runat="server"
                                    TextMode="Date"
                                    CssClass="rounded-xl border border-slate-200 px-4 py-3 bg-white text-sm text-slate-900" />
                            </div>

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">To Date</label>
                                <asp:TextBox ID="txtToDate" runat="server"
                                    TextMode="Date"
                                    CssClass="rounded-xl border border-slate-200 px-4 py-3 bg-white text-sm text-slate-900" />
                            </div>

                            <asp:Button ID="btnApplyFilter" runat="server"
                                Text="Apply Filter"
                                OnClick="btnApplyFilter_Click"
                                CssClass="px-5 py-3 rounded-xl bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer" />

                            <asp:Button ID="btnClearFilter" runat="server"
                                Text="Clear"
                                OnClick="btnClearFilter_Click"
                                CssClass="px-5 py-3 rounded-xl border border-slate-200 bg-white text-slate-700 text-sm font-semibold hover:bg-slate-50 cursor-pointer" />
                        </div>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mt-5 mb-5 text-sm font-medium text-red-600"></asp:Label>

                    <!-- Summary Cards -->
                    <div class="mt-8 grid grid-cols-1 md:grid-cols-2 xl:grid-cols-4 gap-6">
                        <div class="bg-white border border-slate-200 rounded-2xl p-6">
                            <p class="text-sm text-slate-400">Total Revenue</p>
                            <p class="mt-2 text-3xl font-bold text-slate-900">
                                NPR <asp:Label ID="lblTotalRevenue" runat="server" Text="0.00"></asp:Label>
                            </p>
                        </div>

                        <div class="bg-white border border-slate-200 rounded-2xl p-6">
                            <p class="text-sm text-slate-400">Total Orders</p>
                            <p class="mt-2 text-3xl font-bold text-slate-900">
                                <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                            </p>
                        </div>

                        <div class="bg-white border border-slate-200 rounded-2xl p-6">
                            <p class="text-sm text-slate-400">Total Users</p>
                            <p class="mt-2 text-3xl font-bold text-slate-900">
                                <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
                            </p>
                        </div>

                        <div class="bg-white border border-slate-200 rounded-2xl p-6">
                            <p class="text-sm text-slate-400">Total Products</p>
                            <p class="mt-2 text-3xl font-bold text-slate-900">
                                <asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label>
                            </p>
                        </div>
                    </div>

                    <div class="mt-6 grid grid-cols-1 gap-6">
                        <div class="bg-white border border-slate-200 rounded-2xl p-6">
                            <p class="text-sm text-slate-400">Notifications</p>
                            <p class="mt-2 text-3xl font-bold text-slate-900">
                                <asp:Label ID="lblTotalNotifications" runat="server" Text="0"></asp:Label>
                            </p>
                        </div>
                    </div>

                    <div class="mt-8 grid grid-cols-1 xl:grid-cols-2 gap-8">
                        <div class="bg-white border border-slate-200 rounded-[1.5rem] overflow-hidden">
                            <div class="px-6 py-5 border-b border-slate-100">
                                <h3 class="text-xl font-semibold text-slate-900">Order Status Summary</h3>
                            </div>

                            <div class="p-6">
                                <div class="grid grid-cols-2 gap-4">
                                    <div class="rounded-2xl bg-yellow-50 p-5">
                                        <p class="text-sm text-yellow-700">Pending</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblPendingOrders" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>

                                    <div class="rounded-2xl bg-blue-50 p-5">
                                        <p class="text-sm text-blue-700">In Progress</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblInProgressOrders" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>

                                    <div class="rounded-2xl bg-green-50 p-5">
                                        <p class="text-sm text-green-700">Completed</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblCompletedOrders" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>

                                    <div class="rounded-2xl bg-red-50 p-5">
                                        <p class="text-sm text-red-700">Cancelled</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblCancelledOrders" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="bg-white border border-slate-200 rounded-[1.5rem] overflow-hidden">
                            <div class="px-6 py-5 border-b border-slate-100">
                                <h3 class="text-xl font-semibold text-slate-900">System Summary</h3>
                            </div>

                            <div class="p-6 space-y-5 text-sm">
                                <div class="flex items-center justify-between">
                                    <span class="text-slate-500">Active Users</span>
                                    <span class="font-bold text-slate-900">
                                        <asp:Label ID="lblActiveUsers" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>

                                <div class="flex items-center justify-between">
                                    <span class="text-slate-500">Inactive/Suspended Users</span>
                                    <span class="font-bold text-slate-900">
                                        <asp:Label ID="lblInactiveUsers" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>

                                <div class="flex items-center justify-between">
                                    <span class="text-slate-500">Unread Notifications</span>
                                    <span class="font-bold text-slate-900">
                                        <asp:Label ID="lblUnreadNotifications" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-8 grid grid-cols-1 xl:grid-cols-2 gap-8">
                        <div class="bg-white border border-slate-200 rounded-[1.5rem] overflow-hidden">
                            <div class="px-6 py-5 border-b border-slate-100">
                                <h3 class="text-xl font-semibold text-slate-900">Top Selling Products</h3>
                            </div>

                            <asp:GridView ID="gvTopProducts" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="w-full text-left"
                                GridLines="None"
                                ShowHeader="true">
                                <HeaderStyle CssClass="bg-slate-50 text-slate-500 text-xs uppercase tracking-widest" />
                                <RowStyle CssClass="border-t border-slate-100 text-sm" />
                                <Columns>
                                    <asp:TemplateField HeaderText="Product">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 font-semibold text-slate-900">
                                                <%# Eval("ProductName") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Sold Qty">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 text-slate-700">
                                                <%# Eval("TotalSold") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Revenue">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 text-slate-700 font-semibold">
                                                NPR <%# Convert.ToDecimal(Eval("Revenue")).ToString("0.00") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>

                            <asp:Panel ID="pnlNoTopProducts" runat="server" Visible="false"
                                CssClass="p-8 text-center text-slate-500">
                                No product sales found.
                            </asp:Panel>
                        </div>

                        <div class="bg-white border border-slate-200 rounded-[1.5rem] overflow-hidden">
                            <div class="px-6 py-5 border-b border-slate-100">
                                <h3 class="text-xl font-semibold text-slate-900">Recent Users</h3>
                            </div>

                            <asp:GridView ID="gvRecentUsers" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="w-full text-left"
                                GridLines="None"
                                ShowHeader="true">
                                <HeaderStyle CssClass="bg-slate-50 text-slate-500 text-xs uppercase tracking-widest" />
                                <RowStyle CssClass="border-t border-slate-100 text-sm" />
                                <Columns>
                                    <asp:TemplateField HeaderText="Name">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 font-semibold text-slate-900">
                                                <%# Eval("FullName") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Email">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 text-slate-700">
                                                <%# Eval("Email") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Joined">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 text-slate-700">
                                                <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>

                            <asp:Panel ID="pnlNoRecentUsers" runat="server" Visible="false"
                                CssClass="p-8 text-center text-slate-500">
                                No users found.
                            </asp:Panel>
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