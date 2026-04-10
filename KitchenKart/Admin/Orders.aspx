<%@ Page Title="Manage Orders"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Orders.aspx.cs"
    Inherits="KitchenKart.Admin.Orders" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Manage Orders</title>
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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">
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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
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
                        Manage Orders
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
                            class="w-9 h-9 sm:w-10 sm:h-10 rounded-full object-cover border border-slate-200"
                            alt="Admin" />
                    </div>
                </div>
            </div>

            <main class="lg:ml-[260px] pt-[77px] sm:pt-[81px] min-h-screen">

                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10">

                    <div>
                        <h1 class="text-3xl font-bold text-slate-900">Manage Orders</h1>
                        <p class="mt-2 text-sm text-slate-500">
                            Monitor and process customer orders in real-time.
                        </p>
                    </div>

                    <!-- Search Bar -->
                    <div class="mt-6 flex flex-col sm:flex-row sm:items-center gap-4">

                        <div class="flex items-center bg-white border border-slate-200 rounded-xl px-4 py-3 w-full sm:max-w-md shadow-sm">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-5 h-5 text-slate-400 mr-3"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor"
                                stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round"
                                    d="M21 21l-4.35-4.35m1.85-5.15a7 7 0 11-14 0 7 7 0 0114 0z" />
                            </svg>

                            <asp:TextBox ID="txtSearch" runat="server"
                                placeholder="Search order ID or customer name"
                                CssClass="w-full outline-none text-sm text-slate-700 placeholder-slate-400 bg-transparent" />
                        </div>

                        <asp:Button ID="btnSearch" runat="server"
                            Text="Search"
                            OnClick="btnSearch_Click"
                            CssClass="px-6 py-3 rounded-xl bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer shadow-sm" />

                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mt-5 mb-5 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <!-- Filter Tabs -->
                    <div class="mt-8 flex items-center gap-4 flex-wrap">
                        <asp:Button ID="btnAll" runat="server"
                            Text="All"
                            OnClick="btnAll_Click"
                            CssClass="px-5 py-2 rounded-xl bg-blue-600 text-white font-semibold text-sm shadow-sm cursor-pointer" />

                        <asp:Button ID="btnPending" runat="server"
                            Text="Pending"
                            OnClick="btnPending_Click"
                            CssClass="px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer" />

                        <asp:Button ID="btnInProgress" runat="server"
                            Text="In Progress"
                            OnClick="btnInProgress_Click"
                            CssClass="px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer" />

                        <asp:Button ID="btnCompleted" runat="server"
                            Text="Completed"
                            OnClick="btnCompleted_Click"
                            CssClass="px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer" />

                        <asp:Button ID="btnCancelled" runat="server"
                            Text="Cancelled"
                            OnClick="btnCancelled_Click"
                            CssClass="px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer" />
                    </div>

                    <!-- Orders Table -->
                    <div class="mt-7 bg-white border border-slate-200 rounded-xl shadow-sm">

                        <div class="px-6 py-4 border-b border-slate-200 bg-white flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
                            <div>
                                <h2 class="text-lg font-bold text-slate-900">All Orders</h2>
                                <p class="text-sm text-slate-500">Track order progress and update statuses</p>
                            </div>

                            <div class="text-sm text-slate-500">
                                <asp:Label ID="lblOrderCountTop" runat="server" Text=""></asp:Label>
                            </div>
                        </div>

                        <div class="overflow-x-auto">
                            <asp:GridView ID="gvOrders" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="w-full text-left min-w-[1180px]"
                                GridLines="None"
                                ShowHeader="true"
                                OnRowCommand="gvOrders_RowCommand"
                                OnRowDataBound="gvOrders_RowDataBound"
                                DataKeyNames="OrderID">
                                <HeaderStyle CssClass="bg-slate-100 text-slate-700 text-xs uppercase tracking-wider font-semibold border-b border-slate-200" />
                                <RowStyle CssClass="border-b border-slate-100 text-sm hover:bg-slate-50 transition" />

                                <Columns>
                                    <asp:TemplateField HeaderText="Order ID">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 font-semibold text-slate-900">
                                                #KK-<%# Eval("OrderID") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Customer">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <div class="flex items-center gap-4">
                                                    <div class="w-11 h-11 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center text-xs font-bold shadow-sm">
                                                        <%# GetInitials(Eval("FullName").ToString()) %>
                                                    </div>

                                                    <div>
                                                        <div class="font-semibold text-slate-900 text-base leading-tight">
                                                            <%# Eval("FullName") %>
                                                        </div>
                                                        <div class="text-xs text-slate-500 mt-1">
                                                            Customer order
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Date">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 text-slate-500">
                                                <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy, hh:mm tt") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Amount">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 font-bold text-slate-900 text-base">
                                                NPR <%# Convert.ToDecimal(Eval("TotalAmount")).ToString("0.00") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <span class='<%# GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                                    <%# Eval("Status") %>
                                                </span>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <div class="flex items-center gap-2 flex-wrap">

                                                    <asp:DropDownList ID="ddlStatus" runat="server"
                                                        CssClass="border border-slate-200 rounded-lg px-3 py-2 text-sm bg-white min-w-[140px]">
                                                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                                                        <asp:ListItem Text="In Progress" Value="In Progress"></asp:ListItem>
                                                        <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                                                        <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                                                    </asp:DropDownList>

                                                    <asp:Button ID="btnUpdateStatus" runat="server"
                                                        Text="Update"
                                                        CommandName="UpdateStatus"
                                                        CommandArgument='<%# Eval("OrderID") %>'
                                                        CssClass="px-4 py-2 rounded-lg bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer" />

                                                    <asp:LinkButton ID="btnDetails" runat="server"
                                                        CommandName="ViewDetails"
                                                        CommandArgument='<%# Eval("OrderID") %>'
                                                        CssClass="px-4 py-2 rounded-lg bg-slate-100 text-slate-700 text-sm font-semibold hover:bg-slate-200">
                                                        Details
                                                    </asp:LinkButton>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>

                        <asp:Panel ID="pnlNoOrders" runat="server" Visible="false"
                            CssClass="p-10 text-center text-slate-500">
                            No orders found.
                        </asp:Panel>

                        <div class="px-6 py-4 bg-white flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3">
                            <p class="text-sm text-slate-500">
                                <asp:Label ID="lblFooterCount" runat="server" Text="Showing 0 orders"></asp:Label>
                            </p>

                            <asp:Button ID="btnRefresh" runat="server"
                                Text="Refresh"
                                OnClick="btnRefresh_Click"
                                CssClass="px-5 py-2 rounded-lg border border-slate-200 text-slate-700 hover:bg-slate-50 cursor-pointer" />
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