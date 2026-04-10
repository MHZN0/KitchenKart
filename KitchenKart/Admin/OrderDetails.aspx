<%@ Page Title="Order Details"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="OrderDetails.aspx.cs"
    Inherits="KitchenKart.Admin.OrderDetails" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Order Details</title>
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

                        <a href="Notifications.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Notifications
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
                        Order Details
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
                <div class="px-4 sm:px-6 lg:px-8 py-6 sm:py-8 lg:py-10 max-w-[1250px]">

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="flex items-center gap-3 text-slate-500 text-sm mb-6 flex-wrap">
                        <a href="Dashboard.aspx" class="hover:text-slate-700">Dashboard</a>
                        <span>›</span>
                        <a href="Orders.aspx" class="hover:text-slate-700">Orders</a>
                        <span>›</span>
                        <span class="text-slate-900">Order #KK-<asp:Label ID="lblBreadcrumbOrderID" runat="server"></asp:Label></span>
                    </div>

                    <div class="flex items-start justify-between gap-6 mb-8 flex-wrap">
                        <div>
                            <div class="flex items-center gap-4 flex-wrap">
                                <h1 class="text-3xl font-bold text-slate-900 leading-tight">
                                    Order #KK-<asp:Label ID="lblOrderID" runat="server"></asp:Label>
                                </h1>

                                <asp:Label ID="lblStatusBadge" runat="server"
                                    CssClass="px-4 py-2 rounded-full text-xs font-bold tracking-wider uppercase">
                                </asp:Label>
                            </div>

                            <p class="mt-2 text-sm text-slate-500">
                                Placed on <asp:Label ID="lblPlacedOn" runat="server"></asp:Label>
                            </p>
                        </div>

                        <div class="flex items-center gap-4 flex-wrap">
                            <asp:Button ID="btnCancelOrder" runat="server"
                                Text="Cancel Order"
                                OnClick="btnCancelOrder_Click"
                                OnClientClick="return confirm('Are you sure you want to cancel this order?');"
                                CssClass="inline-flex items-center gap-3 px-5 py-2.5 rounded-xl border border-red-200 bg-white text-red-500 font-semibold text-sm hover:bg-red-50 cursor-pointer" />

                            <div class="flex items-center gap-3 flex-wrap">
                                <asp:DropDownList ID="ddlStatus" runat="server"
                                    CssClass="rounded-xl border border-slate-200 px-4 py-2.5 text-sm bg-white">
                                    <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                                    <asp:ListItem Text="In Progress" Value="In Progress"></asp:ListItem>
                                    <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                                    <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                                </asp:DropDownList>

                                <asp:Button ID="btnUpdateStatus" runat="server"
                                    Text="Update Status"
                                    OnClick="btnUpdateStatus_Click"
                                    CssClass="inline-flex items-center gap-3 px-5 py-2.5 rounded-xl bg-blue-600 text-white font-semibold text-sm hover:bg-blue-700 shadow-sm cursor-pointer" />
                            </div>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 xl:grid-cols-[1.9fr_0.9fr] gap-8">

                        <div class="space-y-8">

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] overflow-hidden">
                                <div class="px-6 py-4 border-b border-slate-100">
                                    <h3 class="text-xl font-semibold text-slate-900">Items Ordered</h3>
                                </div>

                                <asp:Repeater ID="rptOrderItems" runat="server">
                                    <HeaderTemplate>
                                        <table class="w-full text-left">
                                            <thead class="bg-slate-50 text-slate-700 text-xs uppercase tracking-wider font-semibold">
                                                <tr>
                                                    <th class="px-6 py-4">Product</th>
                                                    <th class="px-6 py-4">Price</th>
                                                    <th class="px-6 py-4">Qty</th>
                                                    <th class="px-6 py-4 text-right">Subtotal</th>
                                                </tr>
                                            </thead>
                                            <tbody class="divide-y divide-slate-100 text-sm">
                                    </HeaderTemplate>

                                    <ItemTemplate>
                                        <tr>
                                            <td class="px-6 py-5">
                                                <div class="flex items-center gap-4">
                                                    <img src='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("ImageURL"))) ? "../Images/system/no-image.png" : ResolveUrl(Convert.ToString(Eval("ImageURL"))) %>'
                                                        alt="Product"
                                                        class="w-14 h-14 rounded-xl object-cover border border-slate-200" />
                                                    <div>
                                                        <p class="font-semibold text-slate-900 text-base"><%# Eval("ProductName") %></p>
                                                        <p class="text-slate-500 text-xs mt-1">SKU: KK-<%# Eval("ProductID") %></p>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="px-6 py-5 text-slate-900">Rs <%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %></td>
                                            <td class="px-6 py-5 text-slate-900"><%# Eval("Quantity") %></td>
                                            <td class="px-6 py-5 text-right font-semibold text-slate-900">Rs <%# Convert.ToDecimal(Eval("Subtotal")).ToString("0.00") %></td>
                                        </tr>
                                    </ItemTemplate>

                                    <FooterTemplate>
                                            </tbody>
                                        </table>
                                    </FooterTemplate>
                                </asp:Repeater>

                                <asp:Panel ID="pnlNoItems" runat="server" Visible="false"
                                    CssClass="p-8 text-center text-slate-500">
                                    No items found for this order.
                                </asp:Panel>
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
                                <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6">
                                    <div class="flex items-center gap-3 mb-5">
                                        <div class="text-blue-600">
                                            <svg xmlns="http://www.w3.org/2000/svg"
                                                class="w-6 h-6"
                                                fill="currentColor"
                                                viewBox="0 0 20 20">
                                                <path d="M4 3a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V8.414A2 2 0 0017.414 7L13 2.586A2 2 0 0011.586 2H4z" />
                                            </svg>
                                        </div>
                                        <h3 class="text-xl font-semibold text-slate-900">Notes</h3>
                                    </div>

                                    <p class="text-slate-600 text-sm leading-7">
                                        <asp:Label ID="lblNotes" runat="server" Text="No customer notes available."></asp:Label>
                                    </p>
                                </div>

                                <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6">
                                    <div class="space-y-5 text-sm text-slate-700">
                                        <div class="flex items-center justify-between">
                                            <span>Subtotal</span>
                                            <span>Rs <asp:Label ID="lblSubtotal" runat="server" Text="0.00"></asp:Label></span>
                                        </div>

                                        <div class="flex items-center justify-between">
                                            <span>Shipping</span>
                                            <span>Rs <asp:Label ID="lblShipping" runat="server" Text="0.00"></asp:Label></span>
                                        </div>

                                        <div class="flex items-center justify-between">
                                            <span>Tax</span>
                                            <span>Rs <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label></span>
                                        </div>
                                    </div>

                                    <div class="mt-8 pt-6 border-t border-slate-200 flex items-center justify-between">
                                        <span class="text-2xl font-bold text-slate-900">Total</span>
                                        <span class="text-3xl font-bold text-blue-600">Rs <asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label></span>
                                    </div>
                                </div>
                            </div>

                        </div>

                        <div class="space-y-8">

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6">
                                <div class="flex items-center justify-between mb-6">
                                    <h3 class="text-xl font-semibold text-slate-900">Customer Info</h3>
                                </div>

                                <div class="flex items-center gap-4 mb-7">
                                    <div class="w-16 h-16 rounded-full bg-orange-100 text-orange-500 flex items-center justify-center text-2xl font-bold">
                                        <asp:Label ID="lblCustomerInitials" runat="server" Text="NA"></asp:Label>
                                    </div>
                                    <div>
                                        <p class="text-xl font-bold text-slate-900">
                                            <asp:Label ID="lblCustomerName" runat="server"></asp:Label>
                                        </p>
                                        <p class="text-slate-500 text-sm">Customer</p>
                                    </div>
                                </div>

                                <div class="space-y-6">
                                    <div class="flex items-start gap-4">
                                        <div class="text-slate-400 mt-1">
                                            <svg xmlns="http://www.w3.org/2000/svg"
                                                class="w-6 h-6"
                                                fill="currentColor"
                                                viewBox="0 0 20 20">
                                                <path d="M2.94 6.34A2 2 0 014.78 5h10.44a2 2 0 011.84 1.34L10 10.414 2.94 6.34z" />
                                                <path d="M18 8.118l-7.553 4.32a1 1 0 01-.894 0L2 8.118V13a2 2 0 002 2h12a2 2 0 002-2V8.118z" />
                                            </svg>
                                        </div>
                                        <div>
                                            <p class="text-slate-500 text-sm">Email Address</p>
                                            <p class="text-slate-900 text-sm break-all">
                                                <asp:Label ID="lblCustomerEmail" runat="server"></asp:Label>
                                            </p>
                                        </div>
                                    </div>

                                    <div class="flex items-start gap-4">
                                        <div class="text-slate-400 mt-1">
                                            <svg xmlns="http://www.w3.org/2000/svg"
                                                class="w-6 h-6"
                                                fill="currentColor"
                                                viewBox="0 0 20 20">
                                                <path d="M2.003 5.884l2-3.5A1 1 0 014.87 2h2.26a1 1 0 01.98.804l.53 2.65a1 1 0 01-.272.92l-1.22 1.22a11.042 11.042 0 005.186 5.186l1.22-1.22a1 1 0 01.92-.272l2.65.53a1 1 0 01.804.98v2.26a1 1 0 01-.384.79l-3.5 2a1 1 0 01-.95.06C7.216 16.75 3.25 12.784 1.943 6.834a1 1 0 01.06-.95z" />
                                            </svg>
                                        </div>
                                        <div>
                                            <p class="text-slate-500 text-sm">Phone Number</p>
                                            <p class="text-slate-900 text-sm">
                                                <asp:Label ID="lblCustomerPhone" runat="server"></asp:Label>
                                            </p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6">
                                <h3 class="text-xl font-semibold text-slate-900 mb-6">Shipping Address</h3>

                                <div class="flex items-start gap-4">
                                    <div class="text-slate-400 mt-1">
                                        <svg xmlns="http://www.w3.org/2000/svg"
                                            class="w-6 h-6"
                                            fill="currentColor"
                                            viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M5.05 4.05a7 7 0 119.9 9.9L10 18.9l-4.95-4.95a7 7 0 010-9.9zM10 11a2 2 0 100-4 2 2 0 000 4z" clip-rule="evenodd" />
                                        </svg>
                                    </div>
                                    <div class="text-sm leading-7">
                                        <p class="font-semibold text-slate-900">
                                            <asp:Label ID="lblShippingLabel" runat="server" Text="Delivery Address"></asp:Label>
                                        </p>
                                        <p class="text-slate-600">
                                            <asp:Label ID="lblShippingAddress" runat="server"></asp:Label>
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6">
                                <h3 class="text-xl font-semibold text-slate-900 mb-6">Payment Method</h3>

                                <div class="flex items-center justify-between">
                                    <div class="flex items-center gap-4">
                                        <div class="w-14 h-14 rounded-xl bg-slate-100 flex items-center justify-center text-slate-500">
                                            <svg xmlns="http://www.w3.org/2000/svg"
                                                class="w-7 h-7"
                                                fill="currentColor"
                                                viewBox="0 0 20 20">
                                                <path d="M4 4a2 2 0 00-2 2v1h16V6a2 2 0 00-2-2H4z" />
                                                <path fill-rule="evenodd" d="M18 9H2v5a2 2 0 002 2h12a2 2 0 002-2V9zm-9 3a1 1 0 100-2 1 1 0 000 2z" clip-rule="evenodd" />
                                            </svg>
                                        </div>

                                        <div>
                                            <p class="font-semibold text-slate-900 text-lg">
                                                <asp:Label ID="lblPaymentMethod" runat="server" Text="N/A"></asp:Label>
                                            </p>
                                            <p class="text-slate-500 text-xs tracking-widest uppercase">
                                                <asp:Label ID="lblPaymentDetail" runat="server" Text="Payment Information"></asp:Label>
                                            </p>
                                        </div>
                                    </div>

                                    <div class="text-green-500">
                                        <svg xmlns="http://www.w3.org/2000/svg"
                                            class="w-7 h-7"
                                            fill="currentColor"
                                            viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                                        </svg>
                                    </div>
                                </div>

                                <div class="mt-6 pt-6 border-t border-slate-200 flex items-center justify-between text-sm">
                                    <span class="text-slate-500">Payment Status:</span>
                                    <span class="font-bold uppercase">
                                        <asp:Label ID="lblPaymentStatus" runat="server" Text="N/A"></asp:Label>
                                    </span>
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