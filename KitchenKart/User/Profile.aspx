<%@ Page Title="Profile"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Profile.aspx.cs"
    Inherits="KitchenKart.User.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="min-h-screen bg-slate-50 pb-20">
        <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pt-10">

            <!-- Profile Header Card -->
            <div class="bg-white border border-slate-200 rounded-[1.75rem] overflow-hidden shadow-sm">
                <div class="h-36 bg-blue-50"></div>

                <div class="px-8 pb-8 relative">
                    <div class="flex flex-col lg:flex-row lg:items-end lg:justify-between gap-6 -mt-14">

                        <!-- Left -->
                        <div class="flex items-end gap-5">
                            <div class="relative">
                                <img src="../Images/system/user-avatar.png"
                                    alt="Profile"
                                    class="w-28 h-28 rounded-full object-cover border-4 border-white shadow-md" />

                                <button type="button"
                                    class="absolute bottom-1 right-0 w-11 h-11 rounded-full bg-blue-600 text-white flex items-center justify-center shadow hover:bg-blue-700">
                                    <svg xmlns="http://www.w3.org/2000/svg"
                                        class="w-5 h-5"
                                        fill="none"
                                        viewBox="0 0 24 24"
                                        stroke="currentColor"
                                        stroke-width="2">
                                        <path stroke-linecap="round" stroke-linejoin="round" d="M3 7l1.664-1.664A2 2 0 016.078 5H8l1.293-1.293A1 1 0 0110 3h4a1 1 0 01.707.293L16 5h1.922a2 2 0 011.414.586L21 7m-1 0v11a2 2 0 01-2 2H6a2 2 0 01-2-2V7m16 0H4m8 3a4 4 0 100 8 4 4 0 000-8z" />
                                    </svg>
                                </button>
                            </div>

                            <div class="pb-2">
                                <h1 class="text-4xl font-bold text-slate-900 leading-tight">
                                    <asp:Label ID="lblFullName" runat="server" Text="Full Name" />
                                </h1>
                                <p class="mt-2 text-[18px] text-slate-500">
                                    <asp:Label ID="lblEmail" runat="server" Text="email@example.com" />
                                </p>
                            </div>
                        </div>

                        <!-- Right -->
                        <div class="pb-2">
                            <a href="EditProfile.aspx"
                                class="inline-flex items-center gap-3 px-7 py-4 rounded-2xl bg-blue-600 text-white font-semibold text-lg hover:bg-blue-700 shadow-sm">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-5 h-5"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor"
                                    stroke-width="2">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M15.232 5.232l3.536 3.536M9 11l6.232-6.232a2.5 2.5 0 113.536 3.536L12.536 14.536A4 4 0 019.95 15.95L7 17l1.05-2.95A4 4 0 019 11z" />
                                </svg>
                                Edit Profile
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Tabs -->
                <div class="border-t border-slate-200 px-6">
                    <div class="flex items-center gap-10 overflow-x-auto whitespace-nowrap">
                        <a href="Profile.aspx"
                            class="inline-flex items-center h-14 border-b-2 border-blue-600 text-blue-600 font-semibold text-[17px]">
                            Personal Information
                        </a>

                        <a href="ShippingAddresses.aspx"
                            class="inline-flex items-center h-14 border-b-2 border-transparent text-slate-500 hover:text-slate-700 font-semibold text-[17px]">
                            Shipping Addresses
                        </a>

                        <a href="PaymentMethods.aspx"
                            class="inline-flex items-center h-14 border-b-2 border-transparent text-slate-500 hover:text-slate-700 font-semibold text-[17px]">
                            Payment Methods
                        </a>

                        <a href="OrderHistory.aspx"
                            class="inline-flex items-center h-14 border-b-2 border-transparent text-slate-500 hover:text-slate-700 font-semibold text-[17px]">
                            Order History
                        </a>
                    </div>
                </div>
            </div>

            <!-- Personal Details -->
            <div class="mt-8 bg-white border border-slate-200 rounded-[1.75rem] p-8 shadow-sm">
                <h2 class="text-3xl font-bold text-slate-900 mb-8">Personal Details</h2>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-y-10 gap-x-16">
                    <div>
                        <p class="text-xs font-bold tracking-[0.18em] uppercase text-slate-400 mb-3">Full Name</p>
                        <p class="text-[19px] text-slate-900">
                            <asp:Label ID="lblFullNameDetails" runat="server" Text="Full Name" />
                        </p>
                    </div>

                    <div>
                        <p class="text-xs font-bold tracking-[0.18em] uppercase text-slate-400 mb-3">Email Address</p>
                        <p class="text-[19px] text-slate-900">
                            <asp:Label ID="lblEmailDetails" runat="server" Text="email@example.com" />
                        </p>
                    </div>

                    <div>
                        <p class="text-xs font-bold tracking-[0.18em] uppercase text-slate-400 mb-3">Phone Number</p>
                        <p class="text-[19px] text-slate-900">
                            <asp:Label ID="lblPhone" runat="server" Text="Not set" />
                        </p>
                    </div>

                    <div>
                        <p class="text-xs font-bold tracking-[0.18em] uppercase text-slate-400 mb-3">Date of Birth</p>
                        <p class="text-[19px] text-slate-900">
                            <asp:Label ID="lblDOB" runat="server" Text="Not set" />
                        </p>
                    </div>
                </div>

                <div class="mt-10 pt-8 border-t border-slate-200">
                    <h3 class="text-2xl font-bold text-slate-900 mb-5">Account Security</h3>

                    <div class="bg-slate-50 border border-slate-200 rounded-2xl px-5 py-5 flex items-center justify-between gap-4">
                        <div class="flex items-center gap-4">
                            <div class="w-14 h-14 rounded-2xl bg-white border border-slate-200 flex items-center justify-center text-slate-500">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-6 h-6"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor"
                                    stroke-width="2">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 11c1.657 0 3-1.343 3-3V7a3 3 0 10-6 0v1c0 1.657 1.343 3 3 3zm-7 2a2 2 0 00-2 2v5a2 2 0 002 2h14a2 2 0 002-2v-5a2 2 0 00-2-2H5z" />
                                </svg>
                            </div>

                            <div>
                                <p class="text-[18px] font-semibold text-slate-900">Password</p>
                                <p class="text-slate-500">Last changed 3 months ago</p>
                            </div>
                        </div>

                        <a href="ChangePassword.aspx"
                            class="text-blue-600 font-semibold hover:text-blue-700">
                            Change
                        </a>
                    </div>
                </div>
            </div>

            <!-- Quick Cards -->
            <div class="mt-8 grid grid-cols-1 md:grid-cols-2 gap-6">
                <a href="ShippingAddresses.aspx"
                    class="bg-white border border-slate-200 rounded-[1.5rem] p-6 flex items-center justify-between hover:shadow-sm transition">
                    <div class="flex items-center gap-4">
                        <div class="w-14 h-14 rounded-full bg-slate-100 flex items-center justify-center text-slate-500">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-6 h-6"
                                fill="currentColor"
                                viewBox="0 0 20 20">
                                <path fill-rule="evenodd" d="M5.05 4.05a7 7 0 119.9 9.9L10 18.9l-4.95-4.95a7 7 0 010-9.9zM10 11a2 2 0 100-4 2 2 0 000 4z" clip-rule="evenodd" />
                            </svg>
                        </div>

                        <div>
                            <p class="text-[19px] font-semibold text-slate-900">Shipping Addresses</p>
                            <p class="text-slate-500">2 addresses saved</p>
                        </div>
                    </div>

                    <div class="text-slate-400">
                        <svg xmlns="http://www.w3.org/2000/svg"
                            class="w-5 h-5"
                            fill="none"
                            viewBox="0 0 24 24"
                            stroke="currentColor"
                            stroke-width="2">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" />
                        </svg>
                    </div>
                </a>

                <a href="PaymentMethods.aspx"
                    class="bg-white border border-slate-200 rounded-[1.5rem] p-6 flex items-center justify-between hover:shadow-sm transition">
                    <div class="flex items-center gap-4">
                        <div class="w-14 h-14 rounded-full bg-slate-100 flex items-center justify-center text-slate-500">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="w-6 h-6"
                                fill="currentColor"
                                viewBox="0 0 20 20">
                                <path d="M4 4a2 2 0 00-2 2v1h16V6a2 2 0 00-2-2H4z" />
                                <path fill-rule="evenodd" d="M18 9H2v5a2 2 0 002 2h12a2 2 0 002-2V9zm-9 3a1 1 0 100-2 1 1 0 000 2z" clip-rule="evenodd" />
                            </svg>
                        </div>

                        <div>
                            <p class="text-[19px] font-semibold text-slate-900">Payment Methods</p>
                            <p class="text-slate-500">eSewa and Cash on Delivery</p>
                        </div>
                    </div>

                    <div class="text-slate-400">
                        <svg xmlns="http://www.w3.org/2000/svg"
                            class="w-5 h-5"
                            fill="none"
                            viewBox="0 0 24 24"
                            stroke="currentColor"
                            stroke-width="2">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" />
                        </svg>
                    </div>
                </a>
            </div>

            <!-- Logout -->
            <div class="mt-12 flex flex-col items-center">
                <asp:LinkButton ID="btnLogout"
                    runat="server"
                    OnClick="btnLogout_Click"
                    CssClass="w-full max-w-sm inline-flex items-center justify-center gap-3 px-8 py-4 rounded-2xl border border-slate-300 bg-white text-slate-700 font-semibold text-[22px] hover:bg-slate-50">
                    <svg xmlns="http://www.w3.org/2000/svg"
                        class="w-6 h-6"
                        fill="none"
                        viewBox="0 0 24 24"
                        stroke="currentColor"
                        stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M17 16l4-4m0 0l-4-4m4 4H9m4 4v1a2 2 0 01-2 2H5a2 2 0 01-2-2V7a2 2 0 012-2h6a2 2 0 012 2v1" />
                    </svg>
                    Log Out
                </asp:LinkButton>

                <p class="mt-5 text-slate-400">KitchenKart version 2.4.0</p>
            </div>

        </div>
    </section>

    <!-- Footer -->
    <div class="border-t border-slate-200 bg-white">
        <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8 text-center text-slate-500">
            © 2024 KitchenKart Inc. All rights reserved.
        </div>
    </div>

</asp:Content>