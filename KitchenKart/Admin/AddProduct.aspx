<%@ Page Title="Add New Product"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="AddProduct.aspx.cs"
    Inherits="KitchenKart.Admin.AddProduct" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>KitchenKart - Add New Product</title>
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
                        Add New Product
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
                <div class="px-4 sm:px-6 lg:px-10 py-6 sm:py-8 lg:py-10 max-w-[1400px]">

                    <div class="flex flex-wrap items-center gap-2 sm:gap-3 text-slate-500 text-sm mb-5">
                        <a href="Products.aspx" class="hover:text-slate-700">Products</a>
                        <span>›</span>
                        <span class="text-slate-900">Add New Product</span>
                    </div>

                    <div class="flex flex-col xl:flex-row xl:items-start xl:justify-between gap-5 sm:gap-6 mb-8">
                        <div class="min-w-0">
                            <h1 class="text-3xl sm:text-4xl lg:text-5xl font-bold text-slate-900 leading-tight">
                                Add New Product
                            </h1>
                            <p class="mt-3 text-base sm:text-lg text-slate-500 max-w-2xl">
                                List a new item in your kitchen catalog with detailed specifications.
                            </p>
                        </div>

                        <div class="flex flex-col sm:flex-row items-stretch sm:items-center gap-3 sm:gap-4 w-full xl:w-auto">
                            <a href="Products.aspx"
                                class="px-6 sm:px-8 py-3.5 sm:py-4 rounded-2xl border border-slate-200 bg-white text-slate-800 font-semibold text-base sm:text-lg hover:bg-slate-50 text-center">
                                Cancel
                            </a>

                            <asp:Button ID="btnAddProduct" runat="server"
                                Text="Add Product"
                                OnClick="btnAddProduct_Click"
                                CssClass="px-6 sm:px-8 py-3.5 sm:py-4 rounded-2xl bg-blue-600 text-white font-semibold text-base sm:text-lg hover:bg-blue-700 cursor-pointer shadow-sm" />
                        </div>
                    </div>

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

                    <div class="grid grid-cols-1 xl:grid-cols-[320px_1fr] gap-6 lg:gap-8">

                        <div class="bg-white border border-slate-200 rounded-[1.25rem] sm:rounded-[1.5rem] p-5 sm:p-7 h-fit">
                            <h3 class="text-xl sm:text-2xl font-bold text-slate-900 mb-6 sm:mb-7">Product Image</h3>

                            <div class="border-2 border-dashed border-slate-200 rounded-[1.25rem] sm:rounded-[1.5rem] min-h-[220px] sm:min-h-[250px] flex flex-col items-center justify-center text-center px-4 py-6">
                                <div class="w-14 h-14 sm:w-16 sm:h-16 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center mb-5">
                                    <svg xmlns="http://www.w3.org/2000/svg"
                                        class="w-7 h-7 sm:w-8 sm:h-8"
                                        fill="currentColor"
                                        viewBox="0 0 20 20">
                                        <path d="M4 3a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V8.414A2 2 0 0017.414 7L13 2.586A2 2 0 0011.586 2H4zm8 1.414L15.586 8H13a1 1 0 01-1-1V4.414zM10 10a1 1 0 011 1v1h1a1 1 0 110 2h-1v1a1 1 0 11-2 0v-1H8a1 1 0 110-2h1v-1a1 1 0 011-1z" />
                                    </svg>
                                </div>

                                <p class="text-lg sm:text-2xl font-medium text-slate-900">Upload product image</p>
                                <p class="mt-2 text-sm sm:text-base text-slate-400">PNG, JPG, JPEG up to 10MB</p>

                                <asp:FileUpload ID="fuProductImage" runat="server"
                                    CssClass="mt-5 block w-full text-sm text-slate-600" />

                                <asp:Image ID="imgPreview" runat="server"
                                    CssClass="mt-5 max-h-[180px] rounded-xl object-contain"
                                    Visible="false" />
                            </div>
                        </div>

                        <div class="bg-white border border-slate-200 rounded-[1.25rem] sm:rounded-[1.5rem] p-5 sm:p-8">
                            <div class="flex items-center gap-3 mb-6 sm:mb-8">
                                <div class="text-blue-600 shrink-0">
                                    <svg xmlns="http://www.w3.org/2000/svg"
                                        class="w-6 h-6 sm:w-7 sm:h-7"
                                        fill="currentColor"
                                        viewBox="0 0 20 20">
                                        <path d="M4 3a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V8.414A2 2 0 0017.414 7L13 2.586A2 2 0 0011.586 2H4z" />
                                    </svg>
                                </div>
                                <h3 class="text-2xl sm:text-3xl font-bold text-slate-900">General Information</h3>
                            </div>

                            <div class="mb-6 sm:mb-7">
                                <label class="block text-base sm:text-xl font-medium text-slate-900 mb-3">Product Name</label>
                                <asp:TextBox ID="txtProductName" runat="server"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 sm:px-5 py-3.5 sm:py-4 text-base sm:text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                    Placeholder="e.g. Stainless Steel Chef's Knife" />
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-5 sm:gap-6 mb-6 sm:mb-7">
                                <div>
                                    <label class="block text-base sm:text-xl font-medium text-slate-900 mb-3">Price (Rs)</label>
                                    <div class="relative">
                                        <span class="absolute left-5 top-1/2 -translate-y-1/2 text-slate-400 text-base sm:text-[18px]">Rs</span>
                                        <asp:TextBox ID="txtPrice" runat="server"
                                            CssClass="w-full rounded-2xl border border-slate-200 pl-12 pr-5 py-3.5 sm:py-4 text-base sm:text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                            Text="0.00" />
                                    </div>
                                </div>

                                <div>
                                    <label class="block text-base sm:text-xl font-medium text-slate-900 mb-3">Stock Quantity</label>
                                    <asp:TextBox ID="txtStockQuantity" runat="server"
                                        CssClass="w-full rounded-2xl border border-slate-200 px-4 sm:px-5 py-3.5 sm:py-4 text-base sm:text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500"
                                        Text="0" />
                                </div>
                            </div>

                            <div class="mb-6 sm:mb-7">
                                <label class="block text-base sm:text-xl font-medium text-slate-900 mb-3">Category</label>
                                <asp:DropDownList ID="ddlCategory" runat="server"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 sm:px-5 py-3.5 sm:py-4 text-base sm:text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500 bg-white">
                                </asp:DropDownList>
                            </div>

                            <div>
                                <label class="block text-base sm:text-xl font-medium text-slate-900 mb-3">Product Description</label>
                                <asp:TextBox ID="txtDescription" runat="server"
                                    TextMode="MultiLine"
                                    Rows="5"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 sm:px-5 py-3.5 sm:py-4 text-base sm:text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500 resize-none"
                                    Placeholder="Enter detailed product description, materials, and usage instructions..." />
                            </div>
                        </div>
                    </div>

                    <div class="mt-6 sm:mt-7 xl:ml-[344px] bg-blue-50 border border-blue-100 rounded-2xl px-5 sm:px-6 py-4 sm:py-5 flex items-start gap-4">
                        <div class="w-7 h-7 rounded-full bg-blue-600 text-white flex items-center justify-center text-sm font-bold shrink-0 mt-0.5">
                            i
                        </div>
                        <p class="text-blue-700 text-sm sm:text-[17px] leading-7 sm:leading-8">
                            Once published, this product will be immediately visible on the storefront.
                            Make sure to double-check the price and quantity.
                        </p>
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