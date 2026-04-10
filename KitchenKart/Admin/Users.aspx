<%@ Page Title="Manage Users"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Users.aspx.cs"
    Inherits="KitchenKart.Admin.Users" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Manage Users</title>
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
                        Manage Users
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

                    <div class="flex flex-col xl:flex-row xl:items-start xl:justify-between gap-5 sm:gap-6">
                        <div>
                            <h1 class="text-2xl sm:text-3xl font-bold text-slate-900">Manage Users</h1>
                            <p class="mt-2 text-slate-500 text-base sm:text-lg">
                                Oversee account types, roles, and platform access.
                            </p>
                        </div>

                        <button type="button"
                            onclick="openAddAdminModal()"
                            class="inline-flex items-center justify-center gap-3 px-6 sm:px-7 py-3.5 sm:py-4 rounded-2xl bg-blue-600 text-white font-semibold text-base sm:text-lg hover:bg-blue-700 shadow-sm w-full sm:w-auto">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-5 h-5 sm:w-6 sm:h-6"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor"
                                stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4" />
                            </svg>
                            Add Admin
                        </button>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mt-5 mb-5 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="mt-4 bg-white border border-slate-200 rounded-2xl p-4 sm:p-5 shadow-sm">
                        <div class="flex flex-col xl:flex-row xl:items-center gap-3 sm:gap-4 flex-wrap">

                            <div class="flex items-center bg-white border border-slate-200 rounded-2xl px-4 py-3 w-full xl:w-[500px] max-w-full">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-5 h-5 sm:w-6 sm:h-6 text-slate-400 mr-3 shrink-0"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor"
                                    stroke-width="2">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35m1.85-5.15a7 7 0 11-14 0 7 7 0 0114 0z" />
                                </svg>
                                <asp:TextBox ID="txtSearch" runat="server"
                                    placeholder="Filter by name, email or role..."
                                    CssClass="w-full outline-none text-slate-700 placeholder-slate-400 bg-transparent" />
                            </div>

                            <asp:Button ID="btnSearch" runat="server"
                                Text="Search"
                                OnClick="btnSearch_Click"
                                CssClass="px-6 py-3 rounded-2xl bg-blue-600 text-white font-semibold hover:bg-blue-700 cursor-pointer" />

                            <asp:Button ID="btnAll" runat="server"
                                Text="All"
                                OnClick="btnAll_Click"
                                CssClass="px-7 py-3 rounded-2xl bg-blue-600 text-white font-semibold cursor-pointer" />

                            <asp:Button ID="btnCustomers" runat="server"
                                Text="Customers"
                                OnClick="btnCustomers_Click"
                                CssClass="px-7 py-3 rounded-2xl bg-white border border-slate-200 text-slate-700 font-semibold hover:bg-slate-50 cursor-pointer" />

                            <asp:Button ID="btnAdmins" runat="server"
                                Text="Admins"
                                OnClick="btnAdmins_Click"
                                CssClass="px-7 py-3 rounded-2xl bg-white border border-slate-200 text-slate-700 font-semibold hover:bg-slate-50 cursor-pointer" />
                        </div>
                    </div>

                    <div class="mt-7 bg-white border border-slate-200 rounded-xl shadow-sm">

                        <div class="px-6 py-4 border-b border-slate-200 bg-white flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
                            <div>
                                <h2 class="text-lg font-bold text-slate-900">All Users</h2>
                                <p class="text-sm text-slate-500">Manage roles, status, and user access</p>
                            </div>

                            <div class="text-sm text-slate-500">
                                <asp:Label ID="lblUserCountTop" runat="server" Text=""></asp:Label>
                            </div>
                        </div>

                        <div class="overflow-x-auto">
                            <asp:GridView ID="gvUsers" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="w-full text-left min-w-[1100px]"
                                GridLines="None"
                                ShowHeader="true"
                                OnRowCommand="gvUsers_RowCommand"
                                OnRowDataBound="gvUsers_RowDataBound"
                                DataKeyNames="UserID">
                                <HeaderStyle CssClass="bg-slate-100 text-slate-700 text-xs uppercase tracking-wider font-semibold border-b border-slate-200" />
                                <RowStyle CssClass="border-b border-slate-100 text-sm hover:bg-slate-50 transition" />

                                <Columns>
                                    <asp:TemplateField HeaderText="Name">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <div class="flex items-center gap-4">
                                                    <div class="w-11 h-11 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center text-xs font-bold shadow-sm">
                                                        <%# GetInitials(Convert.ToString(Eval("FullName"))) %>
                                                    </div>

                                                    <div>
                                                        <div class="font-semibold text-slate-900 text-base leading-tight">
                                                            <%# Eval("FullName") %>
                                                        </div>
                                                        <div class="text-xs text-slate-500 mt-1">
                                                            User ID: <%# Eval("UserID") %>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Email">
                                        <ItemTemplate>
                                            <div class="px-6 py-4 text-slate-600 font-medium">
                                                <%# Eval("Email") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Role">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <asp:DropDownList ID="ddlRole" runat="server"
                                                    CssClass="border border-slate-200 rounded-xl px-3 py-2 text-sm bg-white min-w-[130px]">
                                                    <asp:ListItem Text="CUSTOMER" Value="customer"></asp:ListItem>
                                                    <asp:ListItem Text="ADMIN" Value="admin"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <asp:DropDownList ID="ddlStatus" runat="server"
                                                    CssClass="border border-slate-200 rounded-xl px-3 py-2 text-sm bg-white min-w-[140px]">
                                                    <asp:ListItem Text="ACTIVE" Value="Active"></asp:ListItem>
                                                    <asp:ListItem Text="INACTIVE" Value="Inactive"></asp:ListItem>
                                                    <asp:ListItem Text="SUSPENDED" Value="Suspended"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <div class="px-6 py-4">
                                                <div class="flex items-center gap-2">

                                                    <asp:Button ID="btnUpdateUser" runat="server"
                                                        Text="Update"
                                                        CommandName="UpdateUser"
                                                        CommandArgument='<%# Eval("UserID") %>'
                                                        CssClass="px-4 py-2 rounded-lg bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer" />

                                                    <asp:LinkButton ID="btnDetails" runat="server"
                                                        CommandName="ViewDetails"
                                                        CommandArgument='<%# Eval("UserID") %>'
                                                        CssClass="px-4 py-2 rounded-lg bg-slate-100 text-slate-700 text-sm font-semibold hover:bg-slate-200">
                                                        Details
                                                    </asp:LinkButton>

                                                    <asp:LinkButton ID="btnDeleteUser" runat="server"
                                                        CommandName="DeleteUser"
                                                        CommandArgument='<%# Eval("UserID") %>'
                                                        OnClientClick="return confirm('Are you sure you want to delete this user?');"
                                                        CssClass="px-4 py-2 rounded-lg bg-red-100 text-red-700 text-sm font-semibold hover:bg-red-200">
                                                        Delete
                                                    </asp:LinkButton>

                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>

                        <asp:Panel ID="pnlNoUsers" runat="server" Visible="false"
                            CssClass="p-10 text-center text-slate-500">
                            No users found.
                        </asp:Panel>

                        <div class="px-6 py-4 bg-white flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3">
                            <p class="text-sm text-slate-500">
                                <asp:Label ID="lblFooterCount" runat="server" Text="Showing 0 users"></asp:Label>
                            </p>

                            <asp:Button ID="btnRefresh" runat="server"
                                Text="Refresh"
                                OnClick="btnRefresh_Click"
                                CssClass="px-5 py-2 rounded-lg border border-slate-200 text-slate-700 hover:bg-slate-50 cursor-pointer" />
                        </div>

                    </div>
                </div>

            </main>

            <!-- Add Admin Modal -->
            <div id="addAdminModal" class="fixed inset-0 z-[80] hidden">
                <div class="absolute inset-0 bg-black/50" onclick="closeAddAdminModal()"></div>

                <div class="relative flex min-h-screen items-center justify-center p-4">
                    <div class="w-full max-w-xl rounded-2xl bg-white shadow-2xl border border-slate-200 overflow-hidden">
                        <div class="px-6 py-5 border-b border-slate-200 flex items-center justify-between">
                            <div>
                                <h3 class="text-xl font-bold text-slate-900">Add Admin</h3>
                                <p class="text-sm text-slate-500 mt-1">Create a new administrator account</p>
                            </div>

                            <button type="button"
                                onclick="closeAddAdminModal()"
                                class="text-slate-400 hover:text-slate-600 text-2xl leading-none">
                                &times;
                            </button>
                        </div>

                        <div class="px-6 py-5 space-y-5">
                            <asp:Label ID="lblAdminPopupMsg" runat="server"
                                CssClass="block text-sm font-medium text-red-600 break-words"></asp:Label>

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Full Name</label>
                                <asp:TextBox ID="txtAdminFullName" runat="server"
                                    CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-500"
                                    placeholder="Enter full name" />
                            </div>

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Email</label>
                                <asp:TextBox ID="txtAdminEmail" runat="server"
                                    CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-500"
                                    placeholder="Enter email address" />
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Password</label>
                                    <asp:TextBox ID="txtAdminPassword" runat="server"
                                        TextMode="Password"
                                        CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-500"
                                        placeholder="Enter password" />
                                </div>

                                <div>
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Confirm Password</label>
                                    <asp:TextBox ID="txtAdminConfirmPassword" runat="server"
                                        TextMode="Password"
                                        CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-500"
                                        placeholder="Confirm password" />
                                </div>
                            </div>

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Status</label>
                                <asp:DropDownList ID="ddlNewAdminStatus" runat="server"
                                    CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white outline-none focus:ring-2 focus:ring-blue-500">
                                    <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                                    <asp:ListItem Text="Inactive" Value="Inactive"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="px-6 py-5 border-t border-slate-200 flex flex-col sm:flex-row gap-3 sm:justify-end">
                            <button type="button"
                                onclick="closeAddAdminModal()"
                                class="px-5 py-3 rounded-xl border border-slate-200 text-slate-700 font-semibold hover:bg-slate-50">
                                Cancel
                            </button>

                            <asp:Button ID="btnCreateAdmin" runat="server"
                                Text="Create Admin"
                                OnClick="btnCreateAdmin_Click"
                                CssClass="px-5 py-3 rounded-xl bg-blue-600 text-white font-semibold hover:bg-blue-700 cursor-pointer" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Success Confirmation Modal -->
            <div id="successAdminModal" class="fixed inset-0 z-[90] hidden">
                <div class="absolute inset-0 bg-black/50"></div>

                <div class="relative flex min-h-screen items-center justify-center p-4">
                    <div class="w-full max-w-md rounded-2xl bg-white shadow-2xl border border-slate-200 overflow-hidden">
                        <div class="px-6 py-8 text-center">
                            <div class="mx-auto w-16 h-16 rounded-full bg-green-100 flex items-center justify-center text-green-600 text-3xl font-bold">
                                ✓
                            </div>

                            <h3 class="mt-5 text-2xl font-bold text-slate-900">Admin Added</h3>
                            <p class="mt-2 text-slate-500">
                                The new admin account has been created successfully.
                            </p>

                            <button type="button"
                                onclick="closeSuccessAdminModal()"
                                class="mt-6 px-6 py-3 rounded-xl bg-blue-600 text-white font-semibold hover:bg-blue-700">
                                Done
                            </button>
                        </div>
                    </div>
                </div>
            </div>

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

        function openAddAdminModal() {
            document.getElementById("addAdminModal").classList.remove("hidden");
        }

        function closeAddAdminModal() {
            document.getElementById("addAdminModal").classList.add("hidden");
        }

        function openSuccessAdminModal() {
            document.getElementById("successAdminModal").classList.remove("hidden");
        }

        function closeSuccessAdminModal() {
            document.getElementById("successAdminModal").classList.add("hidden");
        }
    </script>
</body>
</html>