<%@ Page Title="Checkout"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Checkout.aspx.cs"
    Inherits="KitchenKart.User.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="bg-[#f7f8fb] min-h-screen">
        <div class="max-w-7xl mx-auto px-6 py-10">

            <div class="text-sm text-slate-500 flex items-center gap-3 mb-6">
                <a href="../Guest/Home.aspx" class="hover:text-blue-600">Home</a>
                <span>›</span>
                <a href="ShoppingCart.aspx" class="hover:text-blue-600">Shopping Cart</a>
                <span>›</span>
                <span class="text-slate-900 font-medium">Checkout</span>
            </div>

            <h1 class="text-5xl font-extrabold text-slate-900 mb-4">Checkout</h1>

            <asp:Label ID="lblMsg" runat="server"
                CssClass="block mb-8 text-sm font-medium text-red-600"></asp:Label>

            <div class="grid grid-cols-1 lg:grid-cols-[1.4fr_0.8fr] gap-8">

                <!-- Checkout Form -->
                <div class="bg-white border border-slate-200 rounded-[1.5rem] p-8 shadow-sm">
                    <h2 class="text-3xl font-extrabold text-slate-900 mb-8">Payment Confirmation</h2>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div class="md:col-span-2">
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-600"
                                placeholder="Enter full name" />
                        </div>

                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Phone Number</label>
                            <asp:TextBox ID="txtPhoneNumber" runat="server"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-600"
                                placeholder="Enter phone number" />
                        </div>

                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Saved Address</label>
                            <asp:DropDownList ID="ddlAddress" runat="server"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white outline-none focus:ring-2 focus:ring-blue-600">
                            </asp:DropDownList>
                        </div>

                        <div class="md:col-span-2">
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Selected Address</label>
                            <asp:TextBox ID="txtSelectedAddress" runat="server"
                                TextMode="MultiLine"
                                Rows="4"
                                ReadOnly="true"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-slate-50 text-slate-700 resize-none" />
                        </div>

                        <div class="md:col-span-2">
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Saved Payment Method</label>
                            <asp:DropDownList ID="ddlPaymentMethod" runat="server"
                                AutoPostBack="true"
                                OnSelectedIndexChanged="ddlPaymentMethod_SelectedIndexChanged"
                                CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white outline-none focus:ring-2 focus:ring-blue-600">
                            </asp:DropDownList>
                        </div>
                    </div>

                    <!-- Selected payment preview -->
                    <asp:Panel ID="pnlSelectedPayment" runat="server" Visible="false" CssClass="mt-6">
                        <div class="rounded-2xl border border-slate-200 bg-slate-50 p-5">
                            <h3 class="text-lg font-bold text-slate-900 mb-3">Selected Payment Method</h3>
                            <p class="text-sm text-slate-600">
                                <asp:Label ID="lblSelectedPaymentMethod" runat="server" Text=""></asp:Label>
                            </p>
                        </div>
                    </asp:Panel>

                    <!-- Online Payment Confirmation -->
                    <asp:Panel ID="pnlOnlinePayment" runat="server" Visible="false" CssClass="mt-8">
                        <div class="rounded-2xl border border-blue-100 bg-blue-50 p-6">
                            <h3 class="text-xl font-bold text-slate-900 mb-5">Online Payment Confirmation</h3>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Account Name</label>
                                    <asp:TextBox ID="txtAccountName" runat="server"
                                        ReadOnly="true"
                                        CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white text-slate-700" />
                                </div>

                                <div>
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Account Number / Wallet ID</label>
                                    <asp:TextBox ID="txtAccountNumber" runat="server"
                                        ReadOnly="true"
                                        CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 bg-white text-slate-700" />
                                </div>

                                <div class="md:col-span-2">
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Transaction Reference</label>
                                    <asp:TextBox ID="txtTransactionReference" runat="server"
                                        CssClass="w-full rounded-xl border border-slate-200 px-4 py-3 outline-none focus:ring-2 focus:ring-blue-600"
                                        placeholder="Enter transaction reference / payment id" />
                                </div>
                            </div>
                        </div>
                    </asp:Panel>

                    <div class="mt-8 flex flex-col sm:flex-row gap-4">
                        <asp:Button ID="btnConfirmOrder" runat="server"
                            Text="Confirm Payment"
                            OnClick="btnConfirmOrder_Click"
                            CssClass="inline-flex items-center justify-center rounded-2xl bg-blue-600 px-8 py-4 text-white text-lg font-semibold hover:bg-blue-700 shadow-md cursor-pointer" />

                        <a href="ShoppingCart.aspx"
                            class="inline-flex items-center justify-center rounded-2xl border border-slate-200 bg-white px-8 py-4 text-slate-800 text-lg font-semibold hover:bg-slate-50 transition">
                            Back to Cart
                        </a>
                    </div>
                </div>

                <!-- Order Summary -->
                <div>
                    <div class="bg-white border border-slate-200 rounded-[1.5rem] p-8 shadow-sm">
                        <h2 class="text-3xl font-extrabold text-slate-900 mb-8">Order Summary</h2>

                        <asp:Repeater ID="rptOrderSummary" runat="server">
                            <ItemTemplate>
                                <div class="flex items-center justify-between gap-4 py-3 border-b border-slate-100">
                                    <div class="min-w-0">
                                        <p class="font-semibold text-slate-900 truncate"><%# Eval("ProductName") %></p>
                                        <p class="text-sm text-slate-500">Qty: <%# Eval("Quantity") %></p>
                                    </div>
                                    <p class="font-semibold text-slate-700 whitespace-nowrap">
                                        Rs. <%# Convert.ToDecimal(Eval("ItemTotal")).ToString("0.00") %>
                                    </p>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlEmptyCheckout" runat="server" Visible="false"
                            CssClass="text-center text-slate-500 py-8">
                            No items available for checkout.
                        </asp:Panel>

                        <div class="space-y-5 text-lg mt-8">
                            <div class="flex justify-between text-slate-700">
                                <span>Subtotal</span>
                                <asp:Label ID="lblSubtotal" runat="server" Text="Rs. 0.00"></asp:Label>
                            </div>

                            <div class="flex justify-between text-slate-700">
                                <span>Shipping</span>
                                <asp:Label ID="lblShipping" runat="server" Text="Rs. 0.00"></asp:Label>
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
                    </div>
                </div>

            </div>

        </div>
    </section>

</asp:Content>