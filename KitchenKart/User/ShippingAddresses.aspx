<%@ Page Title="Shipping Addresses"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ShippingAddresses.aspx.cs"
    Inherits="KitchenKart.User.ShippingAddresses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="min-h-screen bg-slate-50 pb-20">
        <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 pt-10">

            <div class="flex items-center gap-3 text-slate-500 text-sm mb-6">
                <a href="Profile.aspx" class="hover:text-slate-700">Account</a>
                <span>›</span>
                <span class="text-slate-900">Shipping Addresses</span>
            </div>

            <div class="flex flex-col md:flex-row md:items-start md:justify-between gap-6 mb-8">
                <div>
                    <h1 class="text-4xl font-bold text-slate-900">Shipping Addresses</h1>
                    <p class="mt-3 text-[18px] text-slate-500">
                        Manage where your products are delivered.
                    </p>
                </div>

                <asp:Button ID="btnOpenAddModal" runat="server"
                    Text="Add New Address"
                    OnClientClick="openAddAddressModal(); return false;"
                    CssClass="inline-flex items-center gap-3 px-7 py-4 rounded-2xl bg-blue-600 text-white font-semibold text-lg hover:bg-blue-700 shadow-sm" />
            </div>

            <asp:Label ID="lblMsg" runat="server" CssClass="block mb-4 text-sm font-medium text-red-600"></asp:Label>

            <asp:Repeater ID="rptAddresses" runat="server" OnItemCommand="rptAddresses_ItemCommand">
                <ItemTemplate>
                    <div class="bg-white border border-slate-200 rounded-[1.5rem] overflow-hidden shadow-sm mb-5">
                        <div class="grid grid-cols-1 md:grid-cols-[240px_1fr]">
                            <div class="h-[200px] md:h-full">
                                <img src="../Images/system/map-home.jpg" alt="Address" class="w-full h-full object-cover" />
                            </div>

                            <div class="p-6 flex flex-col justify-between">
                                <div class="flex items-start justify-between gap-4">
                                    <div>
                                        <h2 class="text-3xl font-bold text-slate-900"><%# Eval("AddressLabel") %></h2>
                                        <p class="mt-5 text-[18px] text-slate-900"><%# Eval("RecipientName") %></p>
                                        <p class="mt-1 text-[18px] text-slate-500"><%# Eval("StreetAddress") %></p>
                                        <p class="text-[18px] text-slate-500"><%# Eval("CityRegion") %></p>
                                        <p class="mt-3 text-[18px] text-slate-500"><%# Eval("PhoneNumber") %></p>
                                    </div>

                                    <div class="flex items-center gap-4 text-slate-400">
                                        <asp:LinkButton ID="btnEdit" runat="server"
                                            CommandName="EditAddress"
                                            CommandArgument='<%# Eval("AddressID") %>'
                                            CssClass="hover:text-blue-600"
                                            CausesValidation="false">
                                            Edit
                                        </asp:LinkButton>

                                        <asp:LinkButton ID="btnDelete" runat="server"
                                            CommandName="DeleteAddress"
                                            CommandArgument='<%# Eval("AddressID") %>'
                                            CssClass="hover:text-red-500"
                                            CausesValidation="false"
                                            OnClientClick="return confirm('Delete this address?');">
                                            Delete
                                        </asp:LinkButton>
                                    </div>
                                </div>

                                <div class="mt-6 text-right">
                                    <asp:LinkButton ID="btnDefault" runat="server"
                                        CommandName="SetDefault"
                                        CommandArgument='<%# Eval("AddressID") %>'
                                        CssClass="text-blue-600 font-semibold hover:text-blue-700"
                                        CausesValidation="false"
                                        Visible='<%# !(bool)Eval("IsDefault") %>'>
                                        Set as Default
                                    </asp:LinkButton>

                                    <asp:Label ID="lblDefault" runat="server"
                                        CssClass="text-blue-600 font-semibold"
                                        Visible='<%# (bool)Eval("IsDefault") %>'>
                                        Default Address
                                    </asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

        </div>
    </section>

    <asp:HiddenField ID="hfAddressID" runat="server" />

    <div id="addressModal" class="fixed inset-0 bg-slate-900/40 hidden z-50 items-center justify-center px-4">
        <div class="w-full max-w-2xl bg-white rounded-[1.75rem] shadow-2xl border border-slate-200 overflow-hidden">
            <div class="flex items-center justify-between px-8 py-6 border-b border-slate-200">
                <h3 id="modalTitle" class="text-3xl font-bold text-slate-900">Add New Address</h3>

                <button type="button" onclick="closeAddressModal()" class="text-slate-400 hover:text-slate-600">✕</button>
            </div>

            <div class="px-8 py-8">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">Address Label</label>
                        <asp:TextBox ID="txtLabel" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>

                    <div>
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">Recipient Name</label>
                        <asp:TextBox ID="txtRecipient" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>

                    <div class="md:col-span-2">
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">Street Address</label>
                        <asp:TextBox ID="txtStreet" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>

                    <div>
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">City / Region</label>
                        <asp:TextBox ID="txtCity" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>

                    <div>
                        <label class="block text-[17px] font-medium text-slate-700 mb-3">Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server"
                            CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none" />
                    </div>
                </div>

                <div class="mt-6 flex items-center gap-3">
                    <asp:CheckBox ID="chkDefault" runat="server" />
                    <label class="text-[17px] text-slate-700">Set as default address</label>
                </div>

                <div class="mt-10 flex items-center justify-end gap-4">
                    <button type="button"
                        onclick="closeAddressModal()"
                        class="px-8 py-4 rounded-2xl border border-slate-300 bg-white text-slate-700 font-semibold text-lg hover:bg-slate-50">
                        Cancel
                    </button>

                    <asp:Button ID="btnSaveAddress" runat="server"
                        Text="Save Address"
                        OnClick="btnSaveAddress_Click"
                        CssClass="px-8 py-4 rounded-2xl bg-blue-600 text-white font-semibold text-lg hover:bg-blue-700 shadow-sm" />
                </div>
            </div>
        </div>
    </div>

    <script>
        function openAddAddressModal() {
            document.getElementById('modalTitle').textContent = 'Add New Address';
            var modal = document.getElementById('addressModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }

        function openEditAddressModal() {
            document.getElementById('modalTitle').textContent = 'Edit Address';
            var modal = document.getElementById('addressModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }

        function closeAddressModal() {
            var modal = document.getElementById('addressModal');
            modal.classList.remove('flex');
            modal.classList.add('hidden');
        }
    </script>

</asp:Content>