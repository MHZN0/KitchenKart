<%@ Page Title="Admin Settings"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Settings.aspx.cs"
    Inherits="KitchenKart.Admin.Settings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Admin Settings</title>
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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Reports
                        </a>

                        <a href="Settings.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">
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
                        Admin Settings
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

                        <div class="w-10 h-10 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center text-sm font-bold border border-slate-200">
                            <asp:Label ID="lblAdminInitials" runat="server" Text="AD"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <main class="lg:ml-[260px] pt-[77px] sm:pt-[81px] min-h-screen">
                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10 max-w-6xl">

                    <div class="mb-8">
                        <h1 class="text-3xl font-bold text-slate-900">Profile Settings</h1>
                        <p class="mt-2 text-sm text-slate-500">
                            Update your admin account details and security settings.
                        </p>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="grid grid-cols-1 xl:grid-cols-[0.9fr_1.1fr] gap-8">

                        <!-- Left profile summary -->
                        <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8 h-fit">
                            <div class="flex flex-col items-center text-center">
                                <div class="w-24 h-24 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center text-3xl font-bold border border-slate-200">
                                    <asp:Label ID="lblProfileInitials" runat="server" Text="AD"></asp:Label>
                                </div>

                                <h3 class="mt-5 text-2xl font-bold text-slate-900">
                                    <asp:Label ID="lblProfileName" runat="server" Text="Admin"></asp:Label>
                                </h3>

                                <p class="mt-1 text-sm text-slate-500 break-all">
                                    <asp:Label ID="lblProfileEmail" runat="server" Text="admin@example.com"></asp:Label>
                                </p>

                                <span class="mt-4 inline-flex items-center px-4 py-2 rounded-full bg-blue-100 text-blue-700 text-xs font-semibold uppercase tracking-wide">
                                    Administrator
                                </span>
                            </div>

                            <div class="mt-8 pt-6 border-t border-slate-200 space-y-5">
                                <div>
                                    <p class="text-xs uppercase tracking-wider text-slate-400">Phone</p>
                                    <p class="mt-1 text-sm font-medium text-slate-900">
                                        <asp:Label ID="lblSummaryPhone" runat="server" Text="Not set"></asp:Label>
                                    </p>
                                </div>

                                <div>
                                    <p class="text-xs uppercase tracking-wider text-slate-400">Date of Birth</p>
                                    <p class="mt-1 text-sm font-medium text-slate-900">
                                        <asp:Label ID="lblSummaryDob" runat="server" Text="Not set"></asp:Label>
                                    </p>
                                </div>

                                <div>
                                    <p class="text-xs uppercase tracking-wider text-slate-400">Role</p>
                                    <p class="mt-1 text-sm font-medium text-slate-900">Admin</p>
                                </div>
                            </div>
                        </div>

                        <!-- Right form -->
                        <div class="space-y-8">

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8">
                                <h3 class="text-xl font-semibold text-slate-900 mb-6">Personal Information</h3>

                                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                                    <div class="md:col-span-2">
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Full Name</label>
                                        <asp:TextBox ID="txtFullName" runat="server"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            placeholder="Enter full name" />
                                    </div>

                                    <div class="md:col-span-2">
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Email Address</label>
                                        <asp:TextBox ID="txtEmail" runat="server"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            placeholder="Enter email address" />
                                    </div>

                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Phone Number</label>
                                        <asp:TextBox ID="txtPhoneNumber" runat="server"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            placeholder="Enter phone number" />
                                    </div>

                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Date of Birth</label>
                                        <asp:TextBox ID="txtDateOfBirth" runat="server"
                                            TextMode="Date"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                                    </div>
                                </div>
                            </div>

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8">
                                <h3 class="text-xl font-semibold text-slate-900 mb-6">Change Password</h3>

                                <div class="grid grid-cols-1 md:grid-cols-3 gap-5">
                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Current Password</label>
                                        <asp:TextBox ID="txtCurrentPassword" runat="server"
                                            TextMode="Password"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            placeholder="Current password" />
                                    </div>

                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">New Password</label>
                                        <asp:TextBox ID="txtNewPassword" runat="server"
                                            TextMode="Password"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            placeholder="New password" />
                                    </div>

                                    <div>
                                        <label class="block text-sm font-semibold text-slate-700 mb-2">Confirm Password</label>
                                        <asp:TextBox ID="txtConfirmPassword" runat="server"
                                            TextMode="Password"
                                            CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            placeholder="Confirm password" />
                                    </div>
                                </div>

                                <p class="mt-4 text-xs text-slate-400">
                                    Leave the password fields empty if you do not want to change your password.
                                </p>
                            </div>

                            <div class="flex flex-col sm:flex-row gap-3 sm:justify-end">
                                <asp:Button ID="btnReset" runat="server"
                                    Text="Reset"
                                    OnClick="btnReset_Click"
                                    CssClass="px-6 py-3 rounded-xl border border-slate-200 bg-white text-slate-700 text-sm font-semibold hover:bg-slate-50 cursor-pointer" />

                                <asp:Button ID="btnSaveChanges" runat="server"
                                    Text="Save Changes"
                                    OnClick="btnSaveChanges_Click"
                                    CssClass="px-6 py-3 rounded-xl bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer" />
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