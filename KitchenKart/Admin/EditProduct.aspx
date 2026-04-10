<%@ Page Title="Edit Product"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="EditProduct.aspx.cs"
    Inherits="KitchenKart.Admin.EditProduct" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Edit Product</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
</head>

<body class="bg-[#f6f8fb]">
    <form id="form1" runat="server" enctype="multipart/form-data">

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
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            Dashboard
                        </a>

                        <a href="Orders.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl text-white/70 hover:bg-white/5 hover:text-white text-sm font-medium transition">
                            All Orders
                        </a>

                        <a href="Products.aspx"
                            class="flex items-center gap-3 px-4 py-3 rounded-xl bg-white/10 text-white text-sm font-medium">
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
                        Edit Product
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
                    <div class="max-w-5xl mx-auto bg-white border border-slate-200 rounded-[1.25rem] sm:rounded-[1.75rem] overflow-hidden">

                        <div class="p-5 sm:p-7 lg:p-9">
                            <asp:Label ID="lblMsg" runat="server"
                                CssClass="block mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

                            <h1 class="text-2xl sm:text-3xl font-bold text-slate-900 mb-8 sm:mb-10">
                                Edit Product
                            </h1>

                            <div>
                                <h3 class="text-xl sm:text-2xl font-bold text-slate-900 mb-6 sm:mb-8">
                                    Product Image
                                </h3>

                                <div class="grid grid-cols-1 lg:grid-cols-[280px_1fr] gap-6 sm:gap-8 lg:gap-9 items-start">
                                    <div class="w-full max-w-[275px] h-[240px] sm:h-[275px] rounded-[1.25rem] sm:rounded-[1.5rem] overflow-hidden bg-slate-100 flex items-center justify-center mx-auto lg:mx-0">
                                        <asp:Image ID="imgProduct" runat="server"
                                            CssClass="w-full h-full object-cover"
                                            AlternateText="Product" />
                                    </div>

                                    <div class="pt-1">
                                        <p class="text-xl sm:text-2xl font-semibold text-slate-900">
                                            Upload a high-quality product photo.
                                        </p>

                                        <p class="mt-4 text-slate-500 text-base sm:text-lg leading-relaxed">
                                            Recommended size: 1024x1024px. Supported formats: JPG, PNG, JPEG. Max file size: 10MB.
                                        </p>

                                        <asp:FileUpload ID="fuProductImage" runat="server"
                                            CssClass="mt-6 block w-full text-sm text-slate-600" />

                                        <p class="mt-4 text-sm text-slate-400">
                                            Leave image empty if you do not want to replace the current one.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="border-t border-slate-200"></div>

                        <div class="p-5 sm:p-7 lg:p-9">
                            <asp:HiddenField ID="hfProductID" runat="server" />
                            <asp:HiddenField ID="hfCurrentImageUrl" runat="server" />

                            <div class="mb-8">
                                <label class="block text-xs font-semibold tracking-widest text-slate-500 uppercase mb-2">
                                    Product Name
                                </label>

                                <asp:TextBox ID="txtProductName" runat="server"
                                    CssClass="w-full border border-slate-200 rounded-xl px-4 py-3 text-base sm:text-lg outline-none focus:ring-2 focus:ring-orange-400" />
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 sm:gap-8 mb-8 sm:mb-10">
                                <div>
                                    <label class="block text-xs font-semibold tracking-widest text-slate-500 uppercase mb-2">
                                        Price (Rs)
                                    </label>

                                    <div class="relative">
                                        <span class="absolute left-4 top-1/2 -translate-y-1/2 text-slate-400">Rs</span>

                                        <asp:TextBox ID="txtPrice" runat="server"
                                            CssClass="w-full border border-slate-200 rounded-xl pl-10 pr-4 py-3 text-base sm:text-lg outline-none focus:ring-2 focus:ring-orange-400" />
                                    </div>
                                </div>

                                <div>
                                    <label class="block text-xs font-semibold tracking-widest text-slate-500 uppercase mb-2">
                                        Stock Quantity
                                    </label>

                                    <asp:TextBox ID="txtStock" runat="server"
                                        CssClass="w-full border border-slate-200 rounded-xl px-4 py-3 text-base sm:text-lg outline-none focus:ring-2 focus:ring-orange-400" />
                                </div>
                            </div>

                            <div class="mb-8 sm:mb-10">
                                <label class="block text-xs font-semibold tracking-widest text-slate-500 uppercase mb-2">
                                    Category
                                </label>

                                <asp:DropDownList ID="ddlCategory" runat="server"
                                    CssClass="w-full border border-slate-200 rounded-xl px-4 py-3 text-base sm:text-lg bg-white outline-none focus:ring-2 focus:ring-orange-400">
                                </asp:DropDownList>
                            </div>

                            <div class="mb-8 sm:mb-10">
                                <label class="block text-xs font-semibold tracking-widest text-slate-500 uppercase mb-2">
                                    Product Description
                                </label>

                                <asp:TextBox ID="txtDescription" runat="server"
                                    TextMode="MultiLine"
                                    Rows="5"
                                    CssClass="w-full border border-slate-200 rounded-xl px-4 py-3 text-base sm:text-lg resize-none outline-none focus:ring-2 focus:ring-orange-400" />
                            </div>

                            <div class="border-t border-slate-200 my-8"></div>

                            <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-5">
                                <asp:Button ID="btnDeleteProduct" runat="server"
                                    Text="Delete Product"
                                    OnClick="btnDeleteProduct_Click"
                                    OnClientClick="return confirm('Are you sure you want to delete this product?');"
                                    CssClass="text-red-500 font-semibold hover:text-red-600 cursor-pointer bg-transparent border-0 text-left" />

                                <div class="flex flex-col sm:flex-row items-stretch sm:items-center gap-3 sm:gap-4">
                                    <a href="Products.aspx"
                                        class="px-6 py-3 rounded-xl border border-slate-200 text-slate-600 hover:bg-slate-50 text-center">
                                        Discard Changes
                                    </a>

                                    <asp:Button ID="btnUpdateProduct"
                                        runat="server"
                                        Text="Update Product"
                                        OnClick="btnUpdateProduct_Click"
                                        UseSubmitBehavior="true"
                                        CssClass="px-6 py-3 rounded-xl bg-blue-600 text-white font-semibold text-base sm:text-lg hover:bg-blue-700 shadow-sm w-full sm:w-auto" />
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