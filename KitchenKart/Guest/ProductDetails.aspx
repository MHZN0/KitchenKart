<%@ Page Title="Product Details"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ProductDetails.aspx.cs"
    Inherits="KitchenKart.Guest.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="bg-[#f7f8fb] min-h-screen">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">

            <asp:Label ID="lblMsg" runat="server"
                CssClass="block mb-4 sm:mb-6 text-sm font-medium text-red-600 break-words"></asp:Label>

            <!-- Breadcrumb -->
            <div class="text-xs sm:text-sm text-slate-500 flex flex-wrap items-center gap-2 sm:gap-3 mb-6 sm:mb-8">
                <a href="Home.aspx" class="hover:text-blue-600">Home</a>
                <span>›</span>
                <asp:HyperLink ID="lnkCategory" runat="server" CssClass="hover:text-blue-600"></asp:HyperLink>
                <span>›</span>
                <asp:Label ID="lblBreadcrumbName" runat="server" CssClass="text-slate-900 font-medium"></asp:Label>
            </div>

            <!-- Main Product Section -->
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 sm:gap-8 lg:gap-10">

                <!-- Product Image -->
                <div>
                    <div class="bg-white border border-slate-200 rounded-[1.25rem] sm:rounded-[1.75rem] p-4 sm:p-6">
                        <div class="bg-[#f3f4f6] h-[280px] sm:h-[420px] lg:h-[620px] flex items-center justify-center overflow-hidden rounded-xl">
                            <asp:Image ID="imgMainProduct" runat="server"
                                CssClass="max-h-[240px] sm:max-h-[360px] lg:max-h-[520px] w-auto object-contain"
                                AlternateText="Product Image" />
                        </div>
                    </div>
                </div>

                <!-- Product Info -->
                <div>
                    <asp:Label ID="lblBadge" runat="server"
                        CssClass="inline-block px-3 sm:px-4 py-2 rounded-full bg-blue-100 text-blue-700 text-[11px] sm:text-xs font-bold tracking-widest uppercase"
                        Text="Available">
                    </asp:Label>

                    <h1 class="mt-4 text-2xl sm:text-3xl lg:text-4xl font-bold tracking-tight text-slate-900 leading-tight">
                        <asp:Label ID="lblProductName" runat="server"></asp:Label>
                    </h1>

                    <p class="mt-4 text-base sm:text-lg leading-7 sm:leading-relaxed text-slate-600 max-w-xl">
                        <asp:Label ID="lblDescription" runat="server"></asp:Label>
                    </p>

                    <div class="mt-6 sm:mt-8 flex items-center gap-4">
                        <span class="text-2xl sm:text-3xl font-bold text-slate-900">
                            Rs. <asp:Label ID="lblPrice" runat="server"></asp:Label>
                        </span>
                    </div>

                    <div class="mt-5 sm:mt-6 flex flex-col sm:flex-row sm:items-center gap-3 sm:gap-4 text-sm">
                        <div class="px-4 py-2 rounded-full bg-yellow-50 text-yellow-700 font-semibold w-fit">
                            ★ <asp:Label ID="lblAverageRating" runat="server" Text="0.0"></asp:Label> / 5
                        </div>
                        <div class="text-slate-500">
                            <asp:Label ID="lblReviewCount" runat="server" Text="0"></asp:Label> review(s)
                        </div>
                    </div>

                    <div class="mt-6 sm:mt-8 space-y-2">
                        <p class="text-sm sm:text-base text-slate-600">
                            Category:
                            <asp:Label ID="lblCategory" runat="server" CssClass="font-semibold text-slate-900"></asp:Label>
                        </p>

                        <p class="text-sm sm:text-base">
                            Stock:
                            <asp:Label ID="lblStock" runat="server" CssClass="font-semibold"></asp:Label>
                        </p>
                    </div>

                    <!-- Quantity -->
                    <div class="mt-8">
                        <label class="block text-xs sm:text-sm font-bold tracking-widest uppercase text-slate-900 mb-3 sm:mb-4">
                            Quantity
                        </label>

                        <asp:TextBox ID="txtQuantity" runat="server"
                            TextMode="Number"
                            Text="1"
                            CssClass="w-full sm:w-32 rounded-2xl border border-slate-200 px-4 py-3 text-base sm:text-lg text-slate-900 outline-none focus:ring-2 focus:ring-blue-600" />
                    </div>

                    <!-- Action Buttons -->
                    <div class="mt-8 sm:mt-10 grid grid-cols-1 md:grid-cols-2 gap-3 sm:gap-4">
                        <asp:Button ID="btnAddToCart"
                            runat="server"
                            Text="Add to Cart"
                            OnClick="btnAddToCart_Click"
                            CssClass="w-full rounded-2xl bg-blue-600 text-white py-3.5 sm:py-4 text-base sm:text-lg font-semibold hover:bg-blue-700 shadow-md cursor-pointer" />

                        <asp:Button ID="btnBuyNow"
                            runat="server"
                            Text="Buy Now"
                            OnClick="btnBuyNow_Click"
                            CssClass="w-full rounded-2xl border-2 border-blue-600 bg-white text-blue-600 py-3.5 sm:py-4 text-base sm:text-lg font-semibold hover:bg-blue-50 cursor-pointer" />
                    </div>

                    <!-- Extra Info -->
                    <div class="mt-8 pt-6 border-t border-slate-200 grid grid-cols-1 md:grid-cols-2 gap-5 sm:gap-6">
                        <div class="flex items-start gap-3">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-5 h-5 sm:w-6 sm:h-6 text-blue-600 mt-0.5 shrink-0"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor"
                                stroke-width="2">
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    d="M9 17V6l-2 2m0 0l2-2 2 2m6 9V6l-2 2m0 0l2-2 2 2" />
                            </svg>
                            <div>
                                <p class="font-semibold text-slate-900">Fast Delivery</p>
                                <p class="text-slate-500 text-sm">Estimated in 2-3 business days</p>
                            </div>
                        </div>

                        <div class="flex items-start gap-3">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-5 h-5 sm:w-6 sm:h-6 text-blue-600 mt-0.5 shrink-0"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor"
                                stroke-width="2">
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    d="M12 3l7 4v5c0 5-3.5 8-7 9-3.5-1-7-4-7-9V7l7-4z" />
                            </svg>
                            <div>
                                <p class="font-semibold text-slate-900">Quality Assured</p>
                                <p class="text-slate-500 text-sm">Verified products</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Overview -->
            <div class="mt-12 sm:mt-16 pt-8 sm:pt-10 border-t border-slate-200">
                <h2 class="text-xl sm:text-2xl font-bold text-slate-900 mb-5 sm:mb-6">
                    Product Overview
                </h2>

                <div class="bg-white rounded-[1.25rem] sm:rounded-[1.5rem] border border-slate-100 p-5 sm:p-8 shadow-sm">
                    <p class="text-slate-600 leading-7 sm:leading-relaxed text-base sm:text-lg">
                        <asp:Label ID="lblOverview" runat="server"></asp:Label>
                    </p>
                </div>
            </div>

            <!-- Reviews Section -->
            <div class="mt-12 sm:mt-16 pt-8 sm:pt-10 border-t border-slate-200">
                <h2 class="text-xl sm:text-2xl font-bold text-slate-900 mb-5 sm:mb-6">
                    Product Reviews
                </h2>

                <div class="grid grid-cols-1 lg:grid-cols-[1.2fr_0.8fr] gap-6 sm:gap-8">

                    <!-- Reviews List -->
                    <div class="bg-white rounded-[1.25rem] sm:rounded-[1.5rem] border border-slate-100 p-5 sm:p-8 shadow-sm">
                        <asp:Repeater ID="rptReviews" runat="server">
                            <HeaderTemplate>
                                <div class="space-y-6">
                            </HeaderTemplate>

                            <ItemTemplate>
                                <div class="border-b border-slate-100 pb-6">
                                    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 sm:gap-4">
                                        <div>
                                            <p class="text-base sm:text-lg font-semibold text-slate-900"><%# Eval("FullName") %></p>
                                            <p class="text-xs sm:text-sm text-slate-400"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy") %></p>
                                        </div>
                                        <div class="px-3 py-1 rounded-full bg-yellow-50 text-yellow-700 font-semibold text-sm w-fit">
                                            ★ <%# Eval("Rating") %>/5
                                        </div>
                                    </div>

                                    <p class="mt-3 text-sm sm:text-base text-slate-600 leading-7">
                                        <%# Eval("Comment") %>
                                    </p>
                                </div>
                            </ItemTemplate>

                            <FooterTemplate>
                                </div>
                            </FooterTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlNoReviews" runat="server" Visible="false"
                            CssClass="text-center text-slate-500 py-8">
                            No reviews yet for this product.
                        </asp:Panel>
                    </div>

                    <!-- Review Form -->
                    <div class="bg-white rounded-[1.25rem] sm:rounded-[1.5rem] border border-slate-100 p-5 sm:p-8 shadow-sm">
                        <h3 class="text-lg sm:text-xl font-bold text-slate-900 mb-5 sm:mb-6">Write a Review</h3>

                        <asp:Panel ID="pnlReviewForm" runat="server">
                            <div class="mb-5">
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Rating</label>
                                <asp:DropDownList ID="ddlRating" runat="server"
                                    CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white text-slate-900 outline-none focus:ring-2 focus:ring-blue-600">
                                    <asp:ListItem Text="Select Rating" Value=""></asp:ListItem>
                                    <asp:ListItem Text="5 - Excellent" Value="5"></asp:ListItem>
                                    <asp:ListItem Text="4 - Very Good" Value="4"></asp:ListItem>
                                    <asp:ListItem Text="3 - Good" Value="3"></asp:ListItem>
                                    <asp:ListItem Text="2 - Fair" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="1 - Poor" Value="1"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="mb-5">
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Comment</label>
                                <asp:TextBox ID="txtReviewComment" runat="server"
                                    TextMode="MultiLine"
                                    Rows="5"
                                    CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 text-slate-900 resize-none outline-none focus:ring-2 focus:ring-blue-600"
                                    placeholder="Share your experience with this product..."></asp:TextBox>
                            </div>

                            <asp:Button ID="btnSubmitReview" runat="server"
                                Text="Submit Review"
                                OnClick="btnSubmitReview_Click"
                                CssClass="w-full rounded-2xl bg-blue-600 text-white py-3.5 sm:py-4 text-base sm:text-lg font-semibold hover:bg-blue-700 cursor-pointer" />
                        </asp:Panel>

                        <asp:Panel ID="pnlReviewLoginMsg" runat="server" Visible="false"
                            CssClass="text-slate-500 leading-7 text-sm sm:text-base">
                            Please <a href="Login.aspx" class="text-blue-600 font-semibold hover:text-blue-700">login</a> to write a review.
                        </asp:Panel>
                    </div>

                </div>
            </div>

        </div>
    </section>

</asp:Content>