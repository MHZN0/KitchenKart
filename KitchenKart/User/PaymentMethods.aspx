<%@ Page Title="Payment Methods"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="PaymentMethods.aspx.cs"
    Inherits="KitchenKart.User.PaymentMethods" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="min-h-screen bg-slate-50 pb-20">
        <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 pt-10">

            <div class="flex items-center gap-3 text-slate-500 text-sm mb-6">
                <a href="Profile.aspx" class="hover:text-slate-700">Account</a>
                <span>›</span>
                <span class="text-slate-900">Payment Methods</span>
            </div>

            <div class="flex flex-col md:flex-row md:items-start md:justify-between gap-6 mb-8">
                <div>
                    <h1 class="text-4xl font-bold text-slate-900">Payment Methods</h1>
                    <p class="mt-3 text-[18px] text-slate-500">
                        Manage your preferred checkout options for KitchenKart orders.
                    </p>
                </div>

                <asp:Button ID="btnOpenAddModal" runat="server"
                    Text="Add Payment Method"
                    OnClientClick="openPaymentModal('add'); return false;"
                    CssClass="inline-flex items-center gap-3 px-7 py-4 rounded-2xl bg-blue-600 text-white font-semibold text-lg hover:bg-blue-700 shadow-sm" />
            </div>

            <asp:Label ID="lblMsg" runat="server" CssClass="block mb-4 text-sm font-medium text-red-600"></asp:Label>

            <asp:Repeater ID="rptPaymentMethods" runat="server" OnItemCommand="rptPaymentMethods_ItemCommand">
                <ItemTemplate>
                    <div class='bg-white <%# Convert.ToBoolean(Eval("IsDefault")) ? "border-2 border-blue-600" : "border border-slate-200" %> rounded-[1.5rem] p-6 shadow-sm mb-6'>
                        <div class="flex items-start justify-between gap-4">
                            <div class="flex items-center gap-4">
                                <div class='w-14 h-14 rounded-2xl flex items-center justify-center <%# Eval("PaymentType").ToString() == "eSewa" ? "bg-green-50" : "bg-slate-100" %>'>
                                    <span class='<%# Eval("PaymentType").ToString() == "eSewa" ? "text-green-600" : "text-slate-600" %> font-bold text-lg'>
                                        <%# Eval("PaymentType").ToString() == "eSewa" ? "eSewa" : "COD" %>
                                    </span>
                                </div>

                                <div>
                                    <div class="flex items-center gap-3">
                                        <h2 class="text-2xl font-bold text-slate-900"><%# Eval("PaymentType") %></h2>

                                        <asp:Label ID="lblDefaultBadge" runat="server"
                                            Visible='<%# Convert.ToBoolean(Eval("IsDefault")) %>'
                                            CssClass="px-3 py-1 rounded-full bg-blue-100 text-blue-700 text-xs font-bold uppercase tracking-wider">
                                            Default
                                        </asp:Label>
                                    </div>

                                    <p class="mt-2 text-slate-500 text-[17px]">
                                        Holder: <%# Eval("HolderName") %>
                                    </p>
                                    <p class="text-slate-500 text-[17px]">
                                        Details: <%# Eval("PaymentIdentifier") %>
                                    </p>
                                </div>
                            </div>

                            <div class="flex items-center gap-4 text-slate-400">
                                <asp:LinkButton ID="btnEdit" runat="server"
                                    CommandName="EditMethod"
                                    CommandArgument='<%# Eval("PaymentMethodID") %>'
                                    CausesValidation="false"
                                    CssClass="hover:text-blue-600">
                                    Edit
                                </asp:LinkButton>

                                <asp:LinkButton ID="btnDelete" runat="server"
                                    CommandName="DeleteMethod"
                                    CommandArgument='<%# Eval("PaymentMethodID") %>'
                                    CausesValidation="false"
                                    CssClass="hover:text-red-500"
                                    OnClientClick="return confirm('Delete this payment method?');">
                                    Delete
                                </asp:LinkButton>
                            </div>
                        </div>

                        <div class="mt-8 pt-5 border-t border-slate-200 flex items-center justify-between">
                            <span class="text-slate-500">Status</span>

                            <div>
                                <asp:Label ID="lblPrimary" runat="server"
                                    Visible='<%# Convert.ToBoolean(Eval("IsDefault")) %>'
                                    CssClass="text-blue-600 font-semibold">
                                    Primary Payment Method
                                </asp:Label>

                                <asp:LinkButton ID="btnSetDefault" runat="server"
                                    Visible='<%# !Convert.ToBoolean(Eval("IsDefault")) %>'
                                    CommandName="SetDefault"
                                    CommandArgument='<%# Eval("PaymentMethodID") %>'
                                    CausesValidation="false"
                                    CssClass="text-blue-600 font-semibold hover:text-blue-700">
                                    Set as Default
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

        </div>
    </section>

    <asp:HiddenField ID="hfPaymentMethodID" runat="server" />

    <div id="paymentModal" class="fixed inset-0 bg-slate-900/40 hidden z-50 items-center justify-center px-4">
        <div class="w-full max-w-2xl bg-white rounded-[1.75rem] shadow-2xl border border-slate-200 overflow-hidden">
            <div class="flex items-center justify-between px-8 py-6 border-b border-slate-200">
                <h3 id="paymentModalTitle" class="text-3xl font-bold text-slate-900">Add Payment Method</h3>

                <button type="button" onclick="closePaymentModal()" class="text-slate-400 hover:text-slate-600">
                    ✕
                </button>
            </div>

            <div class="px-8 py-8">
                <div class="mb-6">
                    <label class="block text-[17px] font-medium text-slate-700 mb-3">Payment Type</label>
                    <asp:DropDownList ID="ddlPaymentType" runat="server"
                        CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none bg-white">
                        <asp:ListItem Text="eSewa" Value="eSewa"></asp:ListItem>
                        <asp:ListItem Text="Cash on Delivery" Value="CashOnDelivery"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">Account / Holder Name</label>
                        <asp:TextBox ID="txtHolderName" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>

                    <div>
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">eSewa ID / Note</label>
                        <asp:TextBox ID="txtPaymentIdentifier" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>
                </div>

                <div class="mt-6 flex items-center gap-3">
                    <asp:CheckBox ID="chkDefaultPayment" runat="server" />
                    <label class="text-[17px] text-slate-700">Set as default payment method</label>
                </div>

                <div class="mt-10 flex items-center justify-end gap-4">
                    <button type="button"
                        onclick="closePaymentModal()"
                        class="px-8 py-4 rounded-2xl border border-slate-300 bg-white text-slate-700 font-semibold text-lg hover:bg-slate-50">
                        Cancel
                    </button>

                    <asp:Button ID="btnSavePaymentMethod" runat="server"
                        Text="Save Payment Method"
                        OnClick="btnSavePaymentMethod_Click"
                        CssClass="px-8 py-4 rounded-2xl bg-blue-600 text-white font-semibold text-lg hover:bg-blue-700 shadow-sm" />
                </div>
            </div>
        </div>
    </div>

    <script>
        function openPaymentModal(type) {
            const title = document.getElementById('paymentModalTitle');
            if (type === 'add') {
                title.textContent = 'Add Payment Method';
            } else {
                title.textContent = 'Edit Payment Method';
            }

            const modal = document.getElementById('paymentModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }

        function closePaymentModal() {
            const modal = document.getElementById('paymentModal');
            modal.classList.remove('flex');
            modal.classList.add('hidden');
        }

        window.addEventListener('click', function (e) {
            const modal = document.getElementById('paymentModal');
            if (e.target === modal) {
                closePaymentModal();
            }
        });
    </script>

</asp:Content>