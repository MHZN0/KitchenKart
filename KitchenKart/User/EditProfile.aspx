<%@ Page Title="Edit Profile"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="EditProfile.aspx.cs"
    Inherits="KitchenKart.User.EditProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="min-h-screen bg-slate-50 pb-20">
        <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 pt-10">

            <div class="bg-white border border-slate-200 rounded-[1.75rem] overflow-hidden shadow-sm">

                <div class="px-8 pt-8 pb-10 border-b border-slate-200">
                    <div class="text-sm text-slate-500 mb-8">
                        <a href="Home.aspx" class="hover:text-slate-700">Home</a>
                        <span class="mx-2">/</span>
                        <a href="Profile.aspx" class="hover:text-slate-700">Profile</a>
                        <span class="mx-2">/</span>
                        <span class="text-slate-900">Edit Profile</span>
                    </div>

                    <div class="flex flex-col items-center text-center">
                        <div class="relative">
                            <div class="w-28 h-28 rounded-full bg-blue-50 p-2 shadow-sm">
                                <img src="../Images/system/user-avatar.png"
                                    alt="Profile"
                                    class="w-full h-full rounded-full object-cover border-4 border-white" />
                            </div>
                        </div>

                        <h1 class="mt-6 text-4xl font-bold text-slate-900">Edit Your Profile</h1>
                        <p class="mt-2 text-[18px] text-slate-500">Keep your information up to date</p>
                    </div>
                </div>

                <div class="px-8 py-8">
                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="block mb-6 text-sm font-medium text-red-600"></asp:Label>

                    <div>
                        <div class="flex items-center gap-3 mb-8">
                            <div class="text-blue-600">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-6 h-6"
                                    fill="currentColor"
                                    viewBox="0 0 20 20">
                                    <path d="M10 2a4 4 0 100 8 4 4 0 000-8zM3 16a6 6 0 1112 0H3z" />
                                </svg>
                            </div>
                            <h2 class="text-2xl font-bold text-slate-900">Personal Information</h2>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block text-[17px] font-medium text-slate-700 mb-3">Full Name</label>
                                <asp:TextBox ID="txtFullName" runat="server"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                            </div>

                            <div>
                                <label class="block text-[17px] font-medium text-slate-700 mb-3">Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server"
                                    TextMode="Email"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                            </div>

                            <div>
                                <label class="block text-[17px] font-medium text-slate-700 mb-3">Phone Number</label>
                                <asp:TextBox ID="txtPhone" runat="server"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                            </div>

                            <div>
                                <label class="block text-[17px] font-medium text-slate-700 mb-3">Date of Birth</label>
                                <asp:TextBox ID="txtDob" runat="server"
                                    TextMode="Date"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                            </div>
                        </div>
                    </div>

                    <div class="mt-10 pt-8 border-t border-slate-200"></div>

                    <div>
                        <div class="flex items-center gap-3 mb-8">
                            <div class="text-blue-600">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="w-6 h-6"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor"
                                    stroke-width="2">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 11c1.657 0 3-1.343 3-3V7a3 3 0 10-6 0v1c0 1.657 1.343 3 3 3zm-7 2a2 2 0 00-2 2v5a2 2 0 002 2h14a2 2 0 002-2v-5a2 2 0 00-2-2H5z" />
                                </svg>
                            </div>
                            <h2 class="text-2xl font-bold text-slate-900">Security Settings</h2>
                        </div>

                        <div class="space-y-6">
                            <div>
                                <label class="block text-[17px] font-medium text-slate-700 mb-3">Current Password</label>
                                <asp:TextBox ID="txtCurrentPassword" runat="server"
                                    TextMode="Password"
                                    CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-[17px] font-medium text-slate-700 mb-3">New Password</label>
                                    <asp:TextBox ID="txtNewPassword" runat="server"
                                        TextMode="Password"
                                        CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                                </div>

                                <div>
                                    <label class="block text-[17px] font-medium text-slate-700 mb-3">Confirm New Password</label>
                                    <asp:TextBox ID="txtConfirmPassword" runat="server"
                                        TextMode="Password"
                                        CssClass="w-full rounded-2xl border border-slate-200 px-4 py-3 text-[18px] text-slate-900 outline-none focus:ring-2 focus:ring-blue-500" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-10 flex items-center justify-end gap-4">
                        <a href="Profile.aspx"
                            class="px-8 py-4 rounded-2xl border border-slate-300 bg-white text-slate-700 font-semibold text-lg hover:bg-slate-50">
                            Cancel
                        </a>

                        <asp:Button ID="btnSaveChanges" runat="server"
                            Text="Save Changes"
                            OnClick="btnSaveChanges_Click"
                            CssClass="px-8 py-4 rounded-2xl bg-blue-600 text-white font-semibold text-lg hover:bg-blue-700 cursor-pointer shadow-sm" />
                    </div>

                </div>
            </div>
        </div>
    </section>

</asp:Content>