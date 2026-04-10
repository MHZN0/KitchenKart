<%@ Page Title="Notification"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Notification.aspx.cs"
    Inherits="KitchenKart.User.Notification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="max-w-5xl mx-auto px-6 py-10">

        <!-- Header -->
        <div class="flex justify-between items-start mb-8">

            <div>
                <h1 class="text-4xl font-bold text-slate-900">Notifications</h1>
                <p class="text-slate-500 mt-2">
                    Stay updated with your orders and special offers
                </p>
            </div>

            <asp:Button
                ID="btnMarkAll"
                runat="server"
                Text="✔ Mark all as read"
                CssClass="px-6 py-3 rounded-xl border border-slate-200 bg-white text-slate-700 font-semibold hover:bg-slate-50"
                OnClick="btnMarkAll_Click" />

        </div>


        <!-- Tabs -->
        <div class="border-b border-slate-200 mb-6">

            <div class="flex gap-8">

                <asp:Button
                    ID="btnAll"
                    runat="server"
                    Text="All Notifications"
                    CssClass="tabButton"
                    OnClick="btnAll_Click" />

                <asp:Button
                    ID="btnOrders"
                    runat="server"
                    Text="Order Updates"
                    CssClass="tabButton"
                    OnClick="btnOrders_Click" />

                <asp:Button
                    ID="btnPromo"
                    runat="server"
                    Text="Promotions"
                    CssClass="tabButton"
                    OnClick="btnPromo_Click" />

                <asp:Button
                    ID="btnAccount"
                    runat="server"
                    Text="Account"
                    CssClass="tabButton"
                    OnClick="btnAccount_Click" />

            </div>

        </div>


        <!-- Notification List -->
        <div class="bg-white border rounded-2xl overflow-hidden">

            <asp:Repeater ID="rptNotifications" runat="server">

                <ItemTemplate>

                    <div class="px-6 py-5 border-b flex justify-between">

                        <div>

                            <h3 class="text-lg font-semibold text-slate-900">
                                <%# Eval("Title") %>
                            </h3>

                            <p class="text-slate-600 mt-1">
                                <%# Eval("Message") %>
                            </p>

                            <p class="text-slate-400 text-sm mt-2">
                                <%# Eval("CreatedAt") %>
                            </p>

                        </div>

                        <span class="text-sm text-blue-600 font-semibold">
                            <%# Eval("Type") %>
                        </span>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </section>

</asp:Content>
