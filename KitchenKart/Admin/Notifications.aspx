<%@ Page Title="Notifications"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="Notifications.aspx.cs"
    Inherits="KitchenKart.Admin.Notifications" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Notifications</title>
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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Settings
                        </a>
                    </nav>
                </div>

                <div class="p-4 space-y-3">
                    <asp:Button ID="btnToggleNewNotification" runat="server"
                        Text="New Notification"
                        OnClick="btnToggleNewNotification_Click"
                        CssClass="w-full inline-flex items-center justify-center gap-3 bg-blue-600 hover:bg-blue-700 py-3 rounded-xl text-sm font-semibold cursor-pointer" />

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
                        Notifications
                    </h2>
                </div>

                <div class="flex items-center gap-3 sm:gap-4 lg:gap-6 shrink-0">
                    <div class="hidden md:flex items-center bg-slate-100 rounded-xl px-4 py-2 w-[280px] lg:w-[320px]">
                        <svg xmlns="http://www.w3.org/2000/svg"
                            class="w-5 h-5 text-slate-400 mr-3 shrink-0"
                            fill="none"
                            viewBox="0 0 24 24"
                            stroke="currentColor"
                            stroke-width="2">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35m1.85-5.15a7 7 0 11-14 0 7 7 0 0114 0z" />
                        </svg>

                        <asp:TextBox ID="txtSearch" runat="server"
                            placeholder="Search notifications..."
                            CssClass="w-full bg-transparent outline-none text-sm text-slate-700 placeholder-slate-400" />
                    </div>

                    <asp:Button ID="btnSearch" runat="server"
                        Text="Search"
                        OnClick="btnSearch_Click"
                        CssClass="px-5 py-2 rounded-xl bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer" />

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
                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10 max-w-[1280px]">

                    <div class="mb-8">
                        <h1 class="text-3xl font-bold text-slate-900">Notifications Center</h1>
                        <p class="mt-2 text-sm text-slate-500">
                            Admin can send only system and promotional notifications to all customers.
                        </p>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <asp:Panel ID="pnlNewNotification" runat="server" Visible="false"
                        CssClass="mb-8 bg-white border border-slate-200 rounded-[1.5rem] p-6 sm:p-8 shadow-sm">
                        <h3 class="text-xl font-semibold text-slate-900 mb-4">Create Notification</h3>

                        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Type</label>
                                <asp:DropDownList ID="ddlType" runat="server"
                                    CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white text-sm text-slate-900">
                                    <asp:ListItem Text="System" Value="System"></asp:ListItem>
                                    <asp:ListItem Text="Promotion" Value="Promotion"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="flex items-end">
                                <p class="text-xs text-slate-500">
                                    This notification will be sent to all active customers.
                                </p>
                            </div>
                        </div>

                        <div class="mt-5">
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Title</label>
                            <asp:TextBox ID="txtTitle" runat="server"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900"
                                placeholder="Notification title" />
                        </div>

                        <div class="mt-5">
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Message</label>
                            <asp:TextBox ID="txtMessage" runat="server"
                                TextMode="MultiLine"
                                Rows="4"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-sm text-slate-900 resize-none"
                                placeholder="Notification message"></asp:TextBox>
                        </div>

                        <div class="mt-6 flex gap-4 flex-wrap">
                            <asp:Button ID="btnCreateNotification" runat="server"
                                Text="Create Notification"
                                OnClick="btnCreateNotification_Click"
                                CssClass="px-5 py-2.5 rounded-xl bg-blue-600 text-white text-sm font-semibold hover:bg-blue-700 cursor-pointer" />

                            <asp:Button ID="btnCancelNewNotification" runat="server"
                                Text="Cancel"
                                OnClick="btnCancelNewNotification_Click"
                                CausesValidation="false"
                                CssClass="px-5 py-2.5 rounded-xl border border-slate-200 bg-white text-slate-700 text-sm font-semibold hover:bg-slate-50 cursor-pointer" />
                        </div>
                    </asp:Panel>

                    <div class="flex items-center gap-4 mb-7 flex-wrap">
                        <asp:Button ID="btnAll" runat="server"
                            Text="All"
                            OnClick="btnAll_Click"
                            CssClass="px-5 py-2 rounded-xl bg-blue-600 text-white font-semibold text-sm shadow-sm cursor-pointer" />

                        <asp:Button ID="btnUnread" runat="server"
                            Text="Unread"
                            OnClick="btnUnread_Click"
                            CssClass="px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer" />

                        <asp:Button ID="btnArchived" runat="server"
                            Text="Read"
                            OnClick="btnArchived_Click"
                            CssClass="px-5 py-2 rounded-xl bg-slate-100 text-slate-700 font-semibold text-sm hover:bg-slate-200 cursor-pointer" />

                        <asp:Button ID="btnMarkAllRead" runat="server"
                            Text="Mark All as Read"
                            OnClick="btnMarkAllRead_Click"
                            CssClass="px-5 py-2 rounded-xl border border-slate-200 bg-white text-slate-700 font-semibold text-sm hover:bg-slate-50 cursor-pointer" />
                    </div>

                    <div class="space-y-4">
                        <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
                            <ItemTemplate>
                                <div class='<%# Convert.ToBoolean(Eval("IsRead")) ? "bg-white border border-slate-200 rounded-[1.5rem] px-5 py-4 flex flex-col lg:flex-row lg:items-start lg:justify-between gap-4" : "bg-white border border-blue-200 border-l-[6px] border-l-blue-600 rounded-[1.5rem] px-5 py-4 flex flex-col lg:flex-row lg:items-start lg:justify-between gap-4" %>'>

                                    <div class="flex items-start gap-4 min-w-0">
                                        <div class="w-14 h-14 rounded-2xl bg-blue-100 text-blue-600 flex items-center justify-center shrink-0">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="w-7 h-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                                                <path stroke-linecap="round" stroke-linejoin="round" d="M15 17h5l-1.4-1.4A2 2 0 0118 14.16V11a6 6 0 10-12 0v3.16c0 .53-.21 1.04-.6 1.44L4 17h5m6 0a3 3 0 11-6 0" />
                                            </svg>
                                        </div>

                                        <div class="min-w-0">
                                            <div class="flex items-center gap-3 flex-wrap">
                                                <h3 class="text-lg font-semibold text-slate-900"><%# Eval("Title") %></h3>

                                                <span class="px-3 py-1 rounded-lg bg-slate-100 text-slate-700 text-xs font-bold uppercase">
                                                    <%# Eval("Type") %>
                                                </span>

                                                <span class="px-3 py-1 rounded-lg bg-slate-100 text-slate-700 text-xs font-bold uppercase">
                                                    User #<%# Eval("UserID") %>
                                                </span>
                                            </div>

                                            <p class="mt-1 text-sm text-slate-500 break-words">
                                                <%# Eval("Message") %>
                                            </p>
                                        </div>
                                    </div>

                                    <div class="flex flex-col sm:flex-row sm:items-center gap-4 shrink-0 lg:pl-4">
                                        <span class="text-slate-400 text-xs whitespace-nowrap">
                                            <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy, hh:mm tt") %>
                                        </span>

                                        <div class="flex items-center gap-3">
                                            <asp:LinkButton ID="btnRead" runat="server"
                                                CommandName="MarkRead"
                                                CommandArgument='<%# Eval("NotificationID") %>'
                                                CausesValidation="false"
                                                Visible='<%# !Convert.ToBoolean(Eval("IsRead")) %>'
                                                CssClass="px-4 py-2 rounded-lg bg-blue-100 text-blue-700 text-sm font-semibold hover:bg-blue-200">
                                                Read
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="btnDelete" runat="server"
                                                CommandName="DeleteNotification"
                                                CommandArgument='<%# Eval("NotificationID") %>'
                                                CausesValidation="false"
                                                OnClientClick="return confirm('Delete this notification?');"
                                                CssClass="px-4 py-2 rounded-lg bg-red-100 text-red-700 text-sm font-semibold hover:bg-red-200">
                                                Delete
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlNoNotifications" runat="server" Visible="false"
                            CssClass="bg-white border border-slate-200 rounded-[1.5rem] px-5 py-10 text-center text-slate-500">
                            No notifications found.
                        </asp:Panel>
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