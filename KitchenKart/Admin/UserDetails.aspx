<%@ Page Title="User Details"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="UserDetails.aspx.cs"
    Inherits="KitchenKart.Admin.UserDetails" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - User Details</title>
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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">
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
                        User Details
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
                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10 max-w-7xl">

                    <div class="flex items-center gap-3 text-slate-500 text-sm mb-6 flex-wrap">
                        <a href="Dashboard.aspx" class="hover:text-slate-700">Dashboard</a>
                        <span>›</span>
                        <a href="Users.aspx" class="hover:text-slate-700">Users</a>
                        <span>›</span>
                        <span class="text-slate-900">User Details</span>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="flex items-start justify-between gap-6 flex-wrap mb-8">
                        <div class="flex items-center gap-5 flex-wrap">
                            <div class="w-20 h-20 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center text-2xl font-bold">
                                <asp:Label ID="lblInitials" runat="server" Text="NA"></asp:Label>
                            </div>

                            <div>
                                <h1 class="text-3xl sm:text-4xl font-bold text-slate-900">
                                    <asp:Label ID="lblFullName" runat="server"></asp:Label>
                                </h1>
                                <p class="mt-2 text-slate-500 text-base sm:text-lg break-all">
                                    <asp:Label ID="lblEmail" runat="server"></asp:Label>
                                </p>
                            </div>
                        </div>

                        <div class="flex items-center gap-4 flex-wrap">
                            <a href="Users.aspx"
                                class="px-6 py-3 rounded-xl border border-slate-200 bg-white text-slate-700 font-semibold hover:bg-slate-50">
                                Back
                            </a>

                            <asp:Button ID="btnDeleteUser" runat="server"
                                Text="Delete User"
                                OnClick="btnDeleteUser_Click"
                                OnClientClick="return confirm('Are you sure you want to delete this user?');"
                                CssClass="px-6 py-3 rounded-xl bg-red-500 text-white font-semibold hover:bg-red-600 cursor-pointer" />
                        </div>
                    </div>

                    <div class="grid grid-cols-1 xl:grid-cols-[1.3fr_0.7fr] gap-8">

                        <div class="space-y-8">

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8">
                                <h3 class="text-2xl font-bold text-slate-900 mb-6">Personal Information</h3>

                                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 text-[17px]">
                                    <div>
                                        <p class="text-slate-400 mb-1">Full Name</p>
                                        <p class="font-semibold text-slate-900">
                                            <asp:Label ID="lblDetailFullName" runat="server"></asp:Label>
                                        </p>
                                    </div>

                                    <div>
                                        <p class="text-slate-400 mb-1">Email</p>
                                        <p class="font-semibold text-slate-900 break-all">
                                            <asp:Label ID="lblDetailEmail" runat="server"></asp:Label>
                                        </p>
                                    </div>

                                    <div>
                                        <p class="text-slate-400 mb-1">Phone Number</p>
                                        <p class="font-semibold text-slate-900">
                                            <asp:Label ID="lblPhoneNumber" runat="server"></asp:Label>
                                        </p>
                                    </div>

                                    <div>
                                        <p class="text-slate-400 mb-1">Date of Birth</p>
                                        <p class="font-semibold text-slate-900">
                                            <asp:Label ID="lblDateOfBirth" runat="server"></asp:Label>
                                        </p>
                                    </div>

                                    <div>
                                        <p class="text-slate-400 mb-1">Joined On</p>
                                        <p class="font-semibold text-slate-900">
                                            <asp:Label ID="lblCreatedAt" runat="server"></asp:Label>
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8">
                                <h3 class="text-2xl font-bold text-slate-900 mb-6">Account Statistics</h3>

                                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                                    <div class="rounded-2xl border border-slate-100 bg-slate-50 p-6">
                                        <p class="text-slate-400 text-sm">Total Orders</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>

                                    <div class="rounded-2xl border border-slate-100 bg-slate-50 p-6">
                                        <p class="text-slate-400 text-sm">Total Reviews</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblTotalReviews" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>

                                    <div class="rounded-2xl border border-slate-100 bg-slate-50 p-6">
                                        <p class="text-slate-400 text-sm">Notifications</p>
                                        <p class="mt-2 text-3xl font-bold text-slate-900">
                                            <asp:Label ID="lblTotalNotifications" runat="server" Text="0"></asp:Label>
                                        </p>
                                    </div>
                                </div>
                            </div>

                        </div>

                        <div class="space-y-8">

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8">
                                <h3 class="text-2xl font-bold text-slate-900 mb-6">Access Control</h3>

                                <div class="space-y-6">
                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Role</label>
                                        <asp:DropDownList ID="ddlRole" runat="server"
                                            CssClass="w-full border border-slate-200 rounded-xl px-4 py-3 text-base bg-white">
                                            <asp:ListItem Text="Customer" Value="customer"></asp:ListItem>
                                            <asp:ListItem Text="Admin" Value="admin"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>

                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Status</label>
                                        <asp:DropDownList ID="ddlStatus" runat="server"
                                            CssClass="w-full border border-slate-200 rounded-xl px-4 py-3 text-base bg-white">
                                            <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                                            <asp:ListItem Text="Inactive" Value="Inactive"></asp:ListItem>
                                            <asp:ListItem Text="Suspended" Value="Suspended"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>

                                    <asp:Button ID="btnUpdateUser" runat="server"
                                        Text="Update User"
                                        OnClick="btnUpdateUser_Click"
                                        CssClass="w-full rounded-2xl bg-blue-600 text-white py-4 text-lg font-semibold hover:bg-blue-700 cursor-pointer" />
                                </div>
                            </div>

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8">
                                <h3 class="text-2xl font-bold text-slate-900 mb-6">Current Status</h3>

                                <div class="space-y-4 text-[17px]">
                                    <div class="flex items-center justify-between">
                                        <span class="text-slate-500">Role</span>
                                        <span class="font-semibold text-slate-900">
                                            <asp:Label ID="lblCurrentRole" runat="server"></asp:Label>
                                        </span>
                                    </div>

                                    <div class="flex items-center justify-between">
                                        <span class="text-slate-500">Status</span>
                                        <span class="font-semibold text-slate-900">
                                            <asp:Label ID="lblCurrentStatus" runat="server"></asp:Label>
                                        </span>
                                    </div>
                                </div>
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