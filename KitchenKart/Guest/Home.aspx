<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Home.aspx.cs" Inherits="KitchenKart.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Hero Section -->
    <section class="bg-slate-50">
        <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8 py-8 sm:py-12 lg:py-20">
            <div class="grid items-center gap-8 lg:gap-10 lg:grid-cols-2">

                <!-- Left Content -->
                <div class="order-2 lg:order-1 text-center lg:text-left">
                    <span class="inline-flex items-center justify-center rounded-full bg-blue-100 px-3 sm:px-4 py-1 text-xs sm:text-sm font-semibold text-blue-700 text-center">
                        Modern Kitchen Appliances • Smart Home Essentials
                    </span>

                    <h1 class="mt-5 text-3xl sm:text-4xl lg:text-6xl font-extrabold tracking-tight text-slate-900 leading-tight">
                        Upgrade your kitchen with
                        <span class="text-blue-600">modern appliances</span>
                    </h1>

                    <p class="mt-5 mx-auto lg:mx-0 max-w-xl text-base sm:text-lg leading-7 sm:leading-8 text-slate-600">
                        Discover high-quality kitchen appliances and home essentials at KitchenKart.
                        From blenders and microwaves to rice cookers and electric kettles, shop smarter with reliable products for everyday convenience.
                    </p>

                    <asp:Label ID="lblWelcome" runat="server"
                        CssClass="mt-4 block text-sm font-medium text-slate-700" />

                    <div class="mt-8 flex flex-col sm:flex-row gap-3 sm:gap-4 justify-center lg:justify-start">
                        <a href="BrowseProducts.aspx"
                            class="inline-flex w-full sm:w-auto items-center justify-center gap-2 rounded-xl bg-blue-600 px-6 py-3 text-white font-semibold shadow-md hover:bg-blue-700 transition">
                            Shop Now
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="h-5 w-5"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor">
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    stroke-width="2"
                                    d="M17 8l4 4m0 0l-4 4m4-4H3" />
                            </svg>
                        </a>

                        <asp:HyperLink ID="lnkSecondAction" runat="server"
                            CssClass="inline-flex w-full sm:w-auto items-center justify-center rounded-xl border border-slate-200 bg-white px-6 py-3 text-slate-800 font-semibold hover:bg-slate-50 transition text-center" />
                    </div>

                    <!-- Stats -->
                    <div class="mt-10 border-t border-slate-200 pt-6 sm:pt-8 grid grid-cols-1 sm:grid-cols-3 gap-4 sm:gap-6 max-w-xl mx-auto lg:mx-0">
                        <div class="rounded-xl bg-white sm:bg-transparent p-4 sm:p-0 border border-slate-200 sm:border-0 text-center sm:text-left">
                            <div class="text-2xl font-extrabold text-slate-900">
                                <asp:Literal ID="litProductCount" runat="server" Text="0+" />
                            </div>
                            <div class="text-xs uppercase tracking-wider text-slate-500 mt-1">Products</div>
                        </div>

                        <div class="rounded-xl bg-white sm:bg-transparent p-4 sm:p-0 border border-slate-200 sm:border-0 text-center sm:text-left">
                            <div class="text-2xl font-extrabold text-slate-900">
                                <asp:Literal ID="litBrandCount" runat="server" Text="0+" />
                            </div>
                            <div class="text-xs uppercase tracking-wider text-slate-500 mt-1">Brands</div>
                        </div>

                        <div class="rounded-xl bg-white sm:bg-transparent p-4 sm:p-0 border border-slate-200 sm:border-0 text-center sm:text-left">
                            <div class="text-2xl font-extrabold text-slate-900">
                                <asp:Literal ID="litRating" runat="server" Text="0.0/5" />
                            </div>
                            <div class="text-xs uppercase tracking-wider text-slate-500 mt-1">Customer Rating</div>
                        </div>
                    </div>
                </div>

                <!-- Right Content -->
                <div class="order-1 lg:order-2 relative">
                    <div class="absolute -top-4 -left-4 sm:-top-6 sm:-left-6 h-20 w-20 sm:h-24 sm:w-24 rounded-full bg-blue-100 blur-2xl"></div>
                    <div class="absolute -bottom-4 -right-4 sm:-bottom-6 sm:-right-6 h-20 w-20 sm:h-24 sm:w-24 rounded-full bg-cyan-100 blur-2xl"></div>

                    <div class="relative overflow-hidden rounded-2xl sm:rounded-3xl bg-white shadow-2xl ring-1 ring-slate-200">
                        <img src="https://images.unsplash.com/photo-1586208958839-06c17cacdf08?auto=format&fit=crop&w=1200&q=80"
                            alt="Kitchen appliances"
                            class="h-56 sm:h-80 md:h-96 lg:h-full w-full object-cover" />
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- Random Products Section -->
    <section class="bg-white py-12 sm:py-16">
        <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div class="text-center">
                <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Featured Appliances</h2>
                <p class="mt-4 text-sm sm:text-base text-slate-600 max-w-2xl mx-auto">
                    Explore some of our featured kitchen appliances and upgrade your cooking experience.
                </p>
            </div>

            <asp:Repeater ID="rptRandomProducts" runat="server">
                <HeaderTemplate>
                    <div class="mt-10 sm:mt-12 grid gap-5 sm:gap-6 sm:grid-cols-2 lg:grid-cols-4">
                </HeaderTemplate>

                <ItemTemplate>
                    <div class="rounded-2xl border border-slate-200 bg-white shadow-sm hover:shadow-md transition overflow-hidden">
                        <div class="aspect-square bg-slate-100">
                            <img src='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("Image"))) ? "https://via.placeholder.com/400x400?text=No+Image" : ResolveUrl(Convert.ToString(Eval("Image"))) %>'
                                alt='<%# Eval("ProductName") %>'
                                class="w-full h-full object-cover" />
                        </div>

                        <div class="p-5 sm:p-6">
                            <h3 class="text-lg sm:text-xl font-bold text-slate-900 line-clamp-1">
                                <%# Eval("ProductName") %>
                            </h3>

                            <p class="mt-2 text-sm text-slate-600 leading-6 min-h-[48px]">
                                <%# GetShortDescription(Eval("Description")) %>
                            </p>

                            <div class="mt-4 flex items-center justify-between">
                                <span class="text-lg font-extrabold text-blue-600">
                                    Rs <%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %>
                                </span>

                                <a href='<%# ResolveUrl("~/Guest/ProductDetails.aspx?ProductID=" + Eval("ProductID")) %>'
                                    class="inline-flex items-center justify-center rounded-lg bg-blue-600 px-4 py-2 text-sm font-semibold text-white hover:bg-blue-700 transition">
                                    View
                                </a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>

                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoRandomProducts" runat="server" Visible="false"
                CssClass="mt-10 rounded-2xl border border-slate-200 bg-slate-50 p-8 text-center text-slate-500">
                No appliances available right now.
            </asp:Panel>
        </div>
    </section>

    <!-- Why Choose Us -->
    <section class="bg-slate-50 py-12 sm:py-16">
        <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
            <div class="text-center">
                <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Why Choose KitchenKart?</h2>
                <p class="mt-4 text-sm sm:text-base text-slate-600 max-w-2xl mx-auto">
                    We make shopping for kitchen appliances simple, reliable, and convenient.
                </p>
            </div>

            <div class="mt-10 sm:mt-12 grid gap-6 md:grid-cols-3">
                <div class="rounded-2xl bg-white p-6 sm:p-8 shadow-sm border border-slate-200">
                    <div class="text-3xl">⚡</div>
                    <h3 class="mt-4 text-lg sm:text-xl font-bold text-slate-900">Modern Appliances</h3>
                    <p class="mt-2 text-sm sm:text-base text-slate-600 leading-6">
                        Explore the latest kitchen technology designed to make cooking faster and easier.
                    </p>
                </div>

                <div class="rounded-2xl bg-white p-6 sm:p-8 shadow-sm border border-slate-200">
                    <div class="text-3xl">🛡️</div>
                    <h3 class="mt-4 text-lg sm:text-xl font-bold text-slate-900">Trusted Quality</h3>
                    <p class="mt-2 text-sm sm:text-base text-slate-600 leading-6">
                        We offer durable and dependable appliances from trusted brands for your home.
                    </p>
                </div>

                <div class="rounded-2xl bg-white p-6 sm:p-8 shadow-sm border border-slate-200">
                    <div class="text-3xl">🚚</div>
                    <h3 class="mt-4 text-lg sm:text-xl font-bold text-slate-900">Fast Delivery</h3>
                    <p class="mt-2 text-sm sm:text-base text-slate-600 leading-6">
                        Get your kitchen essentials delivered quickly and safely to your doorstep.
                    </p>
                </div>
            </div>
        </div>
    </section>

</asp:Content>