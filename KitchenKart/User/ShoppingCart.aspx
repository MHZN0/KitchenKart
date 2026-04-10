<%@ Page Title="Shopping Cart"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ShoppingCart.aspx.cs"
    Inherits="KitchenKart.User.ShoppingCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="bg-[#f7f8fb] min-h-screen">
        <div class="max-w-7xl mx-auto px-6 py-10">

            <div class="text-sm text-slate-500 flex items-center gap-3 mb-6">
                <a href="../Guest/Home.aspx" class="hover:text-blue-600">Home</a>
                <span>›</span>
                <span class="text-slate-900 font-medium">Shopping Cart</span>
            </div>

            <h1 class="text-5xl font-extrabold text-slate-900 mb-4">Shopping Cart</h1>

            <asp:Label ID="lblMsg" runat="server"
                CssClass="block mb-8 text-sm font-medium text-red-600"></asp:Label>

            <div class="grid grid-cols-1 lg:grid-cols-[1.9fr_0.9fr] gap-8">

                <div>
                    <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                        <ItemTemplate>
                            <div class="bg-white border border-slate-200 rounded-[1.5rem] p-6 shadow-sm mb-5">
                                <div class="flex flex-col md:flex-row md:items-start gap-6">

                                    <div class="w-[136px] h-[136px] rounded-xl overflow-hidden bg-slate-100 shrink-0">
                                        <img src='<%# 
                                            string.IsNullOrWhiteSpace(Convert.ToString(Eval("ImageURL"))) 
                                                ? ResolveUrl("~/Images/system/no-image.png")
                                                : (
                                                    Convert.ToString(Eval("ImageURL")).StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                                                    Convert.ToString(Eval("ImageURL")).StartsWith("https://", StringComparison.OrdinalIgnoreCase)
                                                        ? Convert.ToString(Eval("ImageURL"))
                                                        : (
                                                            Convert.ToString(Eval("ImageURL")).StartsWith("~/")
                                                                ? ResolveUrl(Convert.ToString(Eval("ImageURL")))
                                                                : (
                                                                    Convert.ToString(Eval("ImageURL")).StartsWith("/")
                                                                        ? ResolveUrl("~" + Convert.ToString(Eval("ImageURL")))
                                                                        : ResolveUrl("~/Images/Products/" + Convert.ToString(Eval("ImageURL")))
                                                                  )
                                                          )
                                                  )
                                        %>'
                                            alt='<%# Eval("ProductName") %>'
                                            class="w-full h-full object-cover" />
                                    </div>

                                    <div class="flex-1">
                                        <div class="flex justify-between gap-4">
                                            <div>
                                                <h2 class="text-2xl font-bold text-slate-900"><%# Eval("ProductName") %></h2>
                                                <p class="text-slate-500 mt-1 text-lg"><%# Eval("Description") %></p>
                                                <p class="text-blue-600 text-2xl font-bold mt-3">Rs. <%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %></p>
                                            </div>

                                            <asp:LinkButton ID="btnRemove" runat="server"
                                                CommandName="RemoveItem"
                                                CommandArgument='<%# Eval("CartItemID") %>'
                                                CausesValidation="false"
                                                CssClass="text-slate-300 hover:text-red-500 text-3xl leading-none">
                                                ×
                                            </asp:LinkButton>
                                        </div>

                                        <div class="mt-5 flex items-center justify-between">
                                            <div class="flex items-center border border-slate-200 rounded-xl overflow-hidden w-fit">
                                                <asp:LinkButton ID="btnMinus" runat="server"
                                                    CommandName="DecreaseQty"
                                                    CommandArgument='<%# Eval("CartItemID") %>'
                                                    CausesValidation="false"
                                                    CssClass="px-4 py-3 text-lg text-slate-600 hover:bg-slate-50">
                                                    -
                                                </asp:LinkButton>

                                                <span class="px-5 py-3 border-x border-slate-200 text-lg font-medium">
                                                    <%# Eval("Quantity") %>
                                                </span>

                                                <asp:LinkButton ID="btnPlus" runat="server"
                                                    CommandName="IncreaseQty"
                                                    CommandArgument='<%# Eval("CartItemID") %>'
                                                    CausesValidation="false"
                                                    CssClass="px-4 py-3 text-lg text-slate-600 hover:bg-slate-50">
                                                    +
                                                </asp:LinkButton>
                                            </div>

                                            <div class='flex items-center gap-2 font-medium <%# Convert.ToInt32(Eval("Stock")) > 0 ? "text-green-600" : "text-red-500" %>'>
                                                <span><%# Convert.ToInt32(Eval("Stock")) > 0 ? "In Stock" : "Out of Stock" %></span>
                                            </div>
                                        </div>

                                        <div class="mt-4 text-right text-lg font-semibold text-slate-700">
                                            Item Total: Rs. <%# Convert.ToDecimal(Eval("ItemTotal")).ToString("0.00") %>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false"
                        CssClass="bg-white border border-slate-200 rounded-[1.5rem] p-10 shadow-sm text-center">
                        <h2 class="text-3xl font-bold text-slate-900 mb-3">Your cart is empty</h2>
                        <p class="text-slate-500 text-lg">Browse products and add items to your cart.</p>
                    </asp:Panel>

                    <div class="mt-8">
                        <a href="../Guest/BrowseProducts.aspx"
                            class="inline-flex items-center gap-2 text-blue-600 font-semibold hover:text-blue-700">
                            ← Continue Shopping
                        </a>
                    </div>
                </div>

                <div>
                    <div class="bg-white border border-slate-200 rounded-[1.5rem] p-8 shadow-sm">
                        <h2 class="text-3xl font-extrabold text-slate-900 mb-8">Order Summary</h2>

                        <div class="space-y-5 text-lg">
                            <div class="flex justify-between text-slate-700">
                                <span>Subtotal</span>
                                <asp:Label ID="lblSubtotal" runat="server" Text="Rs. 0.00"></asp:Label>
                            </div>

                            <div class="flex justify-between text-slate-700">
                                <span>Shipping</span>
                                <asp:Label ID="lblShipping" runat="server" Text="Free"></asp:Label>
                            </div>

                            <div class="flex justify-between text-slate-700">
                                <span>Estimated Tax</span>
                                <asp:Label ID="lblTax" runat="server" Text="Rs. 0.00"></asp:Label>
                            </div>
                        </div>

                        <div class="border-t border-slate-200 mt-6 pt-6 flex justify-between items-center">
                            <span class="text-xl font-semibold text-slate-900">Total</span>
                            <asp:Label ID="lblTotal" runat="server"
                                CssClass="text-3xl font-bold text-slate-900"
                                Text="Rs. 0.00"></asp:Label>
                        </div>

                        <asp:Button ID="btnCheckout" runat="server"
                            Text="Proceed to Checkout"
                            OnClick="btnCheckout_Click"
                            CssClass="mt-8 w-full rounded-2xl bg-blue-600 text-white py-5 text-xl font-semibold hover:bg-blue-700 shadow-md cursor-pointer" />

                        <div class="mt-8 pt-8 border-t border-slate-200">
                            <h3 class="text-sm font-bold tracking-widest uppercase text-slate-500 mb-4">Promo Code</h3>

                            <div class="flex gap-3">
                                <asp:TextBox ID="txtPromoCode" runat="server"
                                    CssClass="flex-1 rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-600" />

                                <asp:Button ID="btnApplyPromo" runat="server"
                                    Text="Apply"
                                    OnClick="btnApplyPromo_Click"
                                    CssClass="px-6 py-3 rounded-xl bg-slate-100 text-slate-900 font-semibold hover:bg-slate-200 cursor-pointer" />
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </section>

</asp:Content>