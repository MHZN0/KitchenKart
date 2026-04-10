<%@ Page Title="Admin Dashboard"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs"
    Inherits="KitchenKart.Admin.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
</head>

<body class="bg-[#f6f8fb]">
    <form id="form1" runat="server">

        <section class="min-h-screen">

            <div id="sidebarOverlay"
                class="fixed inset-0 bg-black/40 z-40 hidden lg:hidden"
                onclick="closeSidebar()"></div>

            <aside id="adminSidebar"
                class="fixed left-0 top-0 w-[260px] h-screen bg-[#081531] text-white flex flex-col justify-between z-50
                       -translate-x-full lg:translate-x-0 transition-transform duration-300">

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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">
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
                        Dashboard Overview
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
                            <p class="text-sm font-semibold text-slate-800 leading-tight">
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
                <div class="p-4 sm:p-6 lg:p-8 space-y-6 sm:space-y-8 lg:space-y-10">

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="bg-gradient-to-r from-blue-600 to-blue-700 rounded-2xl p-5 sm:p-6 text-white">
                        <h3 class="text-xl sm:text-2xl font-bold leading-tight">
                            Welcome back,
                            <asp:Label ID="lblWelcomeName" runat="server" Text="Admin"></asp:Label>
                        </h3>
                        <p class="mt-2 text-sm text-white/90">
                            Here is what's happening with KitchenKart today.
                        </p>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-4 sm:gap-6">
                        <div class="bg-white p-5 rounded-xl border border-slate-200">
                            <p class="text-xs text-slate-500">Total Revenue</p>
                            <h4 class="text-xl sm:text-2xl font-bold mt-1">
                                $<asp:Label ID="lblTotalRevenue" runat="server" Text="0.00"></asp:Label>
                            </h4>
                        </div>

                        <div class="bg-white p-5 rounded-xl border border-slate-200">
                            <p class="text-xs text-slate-500">Total Users</p>
                            <h4 class="text-xl sm:text-2xl font-bold mt-1">
                                <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
                            </h4>
                        </div>

                        <div class="bg-white p-5 rounded-xl border border-slate-200">
                            <p class="text-xs text-slate-500">Avg Order Value</p>
                            <h4 class="text-xl sm:text-2xl font-bold mt-1">
                                $<asp:Label ID="lblAvgOrderValue" runat="server" Text="0.00"></asp:Label>
                            </h4>
                        </div>

                        <div class="bg-white p-5 rounded-xl border border-slate-200">
                            <p class="text-xs text-slate-500">Total Orders</p>
                            <h4 class="text-xl sm:text-2xl font-bold mt-1">
                                <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                            </h4>
                        </div>
                    </div>

                    <div>
                        <h3 class="text-lg font-semibold text-slate-900 mb-4">Platform Health</h3>

                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 sm:gap-6">
                            <div class="bg-white border border-slate-200 rounded-xl p-5 sm:p-6 flex items-center gap-4">
                                <div class="w-12 h-12 rounded-full bg-orange-100 flex items-center justify-center text-orange-500 text-xl font-bold shrink-0">
                                    !
                                </div>

                                <div class="min-w-0">
                                    <h4 class="text-xl sm:text-2xl font-bold">
                                        <asp:Label ID="lblPendingOrders" runat="server" Text="0"></asp:Label>
                                    </h4>
                                    <p class="text-sm text-slate-500">Pending Orders</p>
                                </div>
                            </div>

                            <div class="bg-white border border-slate-200 rounded-xl p-5 sm:p-6 flex items-center gap-4">
                                <div class="w-12 h-12 rounded-full bg-red-100 flex items-center justify-center text-red-500 text-xl font-bold shrink-0">
                                    !
                                </div>

                                <div class="min-w-0">
                                    <h4 class="text-xl sm:text-2xl font-bold">
                                        <asp:Label ID="lblUnreadNotifications" runat="server" Text="0"></asp:Label>
                                    </h4>
                                    <p class="text-sm text-slate-500">Unread Notifications</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div>
                        <h3 class="text-lg font-semibold text-slate-900 mb-4">Quick Shortcuts</h3>

                        <div class="grid grid-cols-2 lg:grid-cols-4 gap-4 sm:gap-6 max-w-4xl">
                            <a href="AddProduct.aspx" class="bg-[#eef2ff] rounded-xl p-5 sm:p-6 text-center hover:shadow-sm transition">
                                <p class="text-sm sm:text-base font-semibold">New Product</p>
                            </a>

                            <a href="Notifications.aspx" class="bg-[#fff2e8] rounded-xl p-5 sm:p-6 text-center hover:shadow-sm transition">
                                <p class="text-sm sm:text-base font-semibold">Notifications</p>
                            </a>

                            <a href="Orders.aspx" class="bg-[#f0fdf4] rounded-xl p-5 sm:p-6 text-center hover:shadow-sm transition">
                                <p class="text-sm sm:text-base font-semibold">All Orders</p>
                            </a>

                            <a href="Users.aspx" class="bg-[#f5f3ff] rounded-xl p-5 sm:p-6 text-center hover:shadow-sm transition">
                                <p class="text-sm sm:text-base font-semibold">Users</p>
                            </a>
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