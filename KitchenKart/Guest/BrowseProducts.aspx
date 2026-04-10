<%@ Page Title="Browse Products"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="BrowseProducts.aspx.cs"
    Inherits="KitchenKart.Guest.BrowseProducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<section class="min-h-screen bg-[#f5f6f8]">
    <div class="max-w-6xl mx-auto">

        <div class="bg-white px-4 sm:px-6 md:px-10 pt-5 sm:pt-6 pb-4 sm:pb-5 border-b border-slate-100">
            <div class="flex items-center justify-between gap-3">
                <a href="Home.aspx" class="text-slate-900 shrink-0">
                    <svg xmlns="http://www.w3.org/2000/svg"
                        class="w-6 h-6 sm:w-7 sm:h-7"
                        fill="none"
                        viewBox="0 0 24 24"
                        stroke="currentColor"
                        stroke-width="2">
                        <path stroke-linecap="round"
                            stroke-linejoin="round"
                            d="M15 19l-7-7 7-7" />
                    </svg>
                </a>

                <h1 class="text-lg sm:text-2xl font-bold text-slate-900 text-center leading-tight">
                    Browse Products
                </h1>

                <div class="w-6 sm:w-7 shrink-0"></div>
            </div>
        </div>

        <div class="px-4 sm:px-6 md:px-10 py-5 sm:py-6">
            <div class="bg-white rounded-3xl border border-slate-200 p-4 sm:p-5 shadow-sm">

                <div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-5 gap-3 sm:gap-4">

                    <asp:TextBox ID="txtSearch" runat="server"
                        CssClass="w-full rounded-2xl px-5 py-3.5 border border-slate-200 bg-white text-sm sm:text-base text-slate-800 outline-none focus:ring-2 focus:ring-blue-600"
                        placeholder="Search products..." />

                    <asp:DropDownList ID="ddlCategoryFilter" runat="server"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlCategoryFilter_SelectedIndexChanged"
                        CssClass="w-full rounded-2xl px-5 py-3.5 border border-slate-200 bg-white text-sm sm:text-base text-slate-800 outline-none focus:ring-2 focus:ring-blue-600">
                    </asp:DropDownList>

                    <asp:TextBox ID="txtMinPrice" runat="server"
                        TextMode="Number"
                        CssClass="w-full rounded-2xl px-5 py-3.5 border border-slate-200 bg-white text-sm sm:text-base text-slate-800 outline-none focus:ring-2 focus:ring-blue-600"
                        placeholder="Min price" />

                    <asp:TextBox ID="txtMaxPrice" runat="server"
                        TextMode="Number"
                        CssClass="w-full rounded-2xl px-5 py-3.5 border border-slate-200 bg-white text-sm sm:text-base text-slate-800 outline-none focus:ring-2 focus:ring-blue-600"
                        placeholder="Max price" />

                    <asp:DropDownList ID="ddlSort" runat="server"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlSort_SelectedIndexChanged"
                        CssClass="w-full rounded-2xl px-5 py-3.5 border border-slate-200 bg-white text-sm sm:text-base text-slate-800 outline-none focus:ring-2 focus:ring-blue-600">
                        <asp:ListItem Text="Sort: Newest" Value="newest"></asp:ListItem>
                        <asp:ListItem Text="Price: Low to High" Value="price_asc"></asp:ListItem>
                        <asp:ListItem Text="Price: High to Low" Value="price_desc"></asp:ListItem>
                        <asp:ListItem Text="Name: A to Z" Value="name_asc"></asp:ListItem>
                        <asp:ListItem Text="Name: Z to A" Value="name_desc"></asp:ListItem>
                    </asp:DropDownList>

                </div>

                <div class="mt-4 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <div class="flex items-center gap-2">
                        <asp:CheckBox ID="chkInStock" runat="server" />
                        <label for="<%= chkInStock.ClientID %>" class="text-sm text-slate-700">
                            Show in-stock products only
                        </label>
                    </div>

                    <div class="flex flex-col sm:flex-row gap-3">
                        <asp:Button ID="btnSearch" runat="server"
                            Text="Apply Filters"
                            OnClick="btnSearch_Click"
                            CssClass="w-full sm:w-auto rounded-2xl bg-blue-600 text-white px-6 py-3 font-semibold hover:bg-blue-700 cursor-pointer transition" />

                        <asp:Button ID="btnClearFilters" runat="server"
                            Text="Clear Filters"
                            OnClick="btnClearFilters_Click"
                            CssClass="w-full sm:w-auto rounded-2xl bg-slate-200 text-slate-800 px-6 py-3 font-semibold hover:bg-slate-300 cursor-pointer transition" />
                    </div>
                </div>

            </div>
        </div>

        <div class="px-4 sm:px-6 md:px-10">
            <asp:Label ID="lblMsg" runat="server"
                CssClass="block mb-5 sm:mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>
        </div>

        <div class="px-4 sm:px-6 md:px-10 pb-14 sm:pb-20">

            <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                <HeaderTemplate>
                    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4 sm:gap-6">
                </HeaderTemplate>

                <ItemTemplate>
                    <div class="bg-white rounded-2xl sm:rounded-3xl overflow-hidden shadow-sm border border-slate-100">

                        <a href='ProductDetails.aspx?ProductID=<%# Eval("ProductID") %>' class="block">
                            <div class="h-44 sm:h-52 lg:h-56 bg-[#f6f6f6] flex items-center justify-center p-4">
                                <img src='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("ImageURL"))) 
                                    ? ResolveUrl("~/Images/system/no-image.png") 
                                    : ResolveUrl(Convert.ToString(Eval("ImageURL"))) %>'
                                    alt='<%# Eval("Name") %>'
                                    class="max-h-full max-w-full object-contain" />
                            </div>
                        </a>

                        <div class="p-4 sm:p-5">
                            <h3 class="font-semibold text-slate-900 leading-tight min-h-[48px] sm:min-h-[52px] text-sm sm:text-base">
                                <a href='ProductDetails.aspx?ProductID=<%# Eval("ProductID") %>'
                                   class="hover:text-blue-600">
                                    <%# Eval("Name") %>
                                </a>
                            </h3>

                            <p class="mt-1.5 text-xs sm:text-sm text-slate-500 line-clamp-2 min-h-[36px] sm:min-h-[40px]">
                                <%# Eval("Description") %>
                            </p>

                            <p class="mt-3 text-lg sm:text-xl font-bold text-blue-600">
                                Rs. <%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %>
                            </p>

                            <p class='mt-2 text-sm font-medium <%# Convert.ToInt32(Eval("Stock")) > 0 ? "text-green-600" : "text-red-600" %>'>
                                <%# Convert.ToInt32(Eval("Stock")) > 0 ? "In Stock" : "Out of Stock" %>
                            </p>

                            <asp:Button ID="btnAddToCart" runat="server"
                                Text='<%# Convert.ToInt32(Eval("Stock")) > 0 ? "Add to Cart" : "Out of Stock" %>'
                                CommandName="AddToCart"
                                CommandArgument='<%# Eval("ProductID") %>'
                                Enabled='<%# Convert.ToInt32(Eval("Stock")) > 0 %>'
                                CssClass="mt-4 w-full rounded-2xl sm:rounded-full bg-blue-600 text-white py-3 font-semibold hover:bg-blue-700 transition cursor-pointer text-sm sm:text-base disabled:bg-slate-300 disabled:cursor-not-allowed" />
                        </div>
                    </div>
                </ItemTemplate>

                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoProducts" runat="server" Visible="false"
                CssClass="bg-white rounded-2xl sm:rounded-3xl p-8 sm:p-10 text-center shadow-sm border border-slate-100">
                <h3 class="text-xl sm:text-2xl font-bold text-slate-900">No products found</h3>
                <p class="mt-2 text-sm sm:text-base text-slate-500">Try a different search or category.</p>
            </asp:Panel>

        </div>
    </div>
</section>

</asp:Content>