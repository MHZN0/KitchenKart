<%@ Page Title="Register"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Register.aspx.cs"
    Inherits="KitchenKart.Guest.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="min-h-[calc(100vh-80px)] bg-[#f7f8fb] px-4 sm:px-6 py-6 sm:py-10">
        <div class="max-w-6xl mx-auto">
            <div class="grid grid-cols-1 lg:grid-cols-2 bg-white rounded-[22px] sm:rounded-[28px] shadow-[0_18px_40px_rgba(15,23,42,0.08)] border border-slate-100 overflow-hidden">

                <!-- Left Image Panel -->
                <div class="relative hidden lg:block">
                    <img src="https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=1200&q=80"
                        alt="Modern kitchen appliances"
                        class="h-full w-full object-cover" />

                    <div class="absolute inset-0 bg-gradient-to-t from-black/70 via-black/10 to-transparent"></div>

                    <div class="absolute bottom-10 left-10 right-10 text-white">
                        <h2 class="text-4xl font-extrabold leading-tight">
                            Upgrade your kitchen with confidence.
                        </h2>
                        <p class="mt-5 text-lg leading-9 text-white/90 max-w-md">
                            Join KitchenKart and explore premium kitchen appliances and essentials built for comfort, convenience, and modern living.
                        </p>
                    </div>
                </div>

                <!-- Right Form Panel -->
                <div class="px-5 py-6 sm:px-8 sm:py-10 md:px-10 lg:px-12 lg:py-12">

                    <!-- Mobile Brand Header -->
                    <div class="lg:hidden mb-6 text-center">
                        <div class="mx-auto h-12 w-12 rounded-2xl bg-blue-50 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="h-6 w-6 text-blue-600"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor">
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    stroke-width="2"
                                    d="M5 8h14l-1 12H6L5 8z" />
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    stroke-width="2"
                                    d="M9 8V6a3 3 0 016 0v2" />
                            </svg>
                        </div>
                        <div class="mt-3 text-lg font-bold text-slate-900">KitchenKart</div>
                    </div>

                    <!-- Top Login Link -->
                    <div class="flex flex-col sm:flex-row sm:justify-end sm:items-center gap-3 text-slate-500 text-sm mb-6 sm:mb-8">
                        <span class="text-center sm:text-left">Already have an account?</span>
                        <a href="Login.aspx"
                            class="inline-flex items-center justify-center rounded-2xl bg-blue-100 text-blue-700 font-semibold px-5 py-2 hover:bg-blue-200 transition">
                            Login
                        </a>
                    </div>

                    <!-- Heading -->
                    <div>
                        <h1 class="text-3xl sm:text-4xl font-extrabold tracking-tight text-slate-900 text-center sm:text-left">
                            Create Your Account
                        </h1>
                        <p class="mt-3 text-slate-500 text-base sm:text-lg text-center sm:text-left">
                            Join KitchenKart for premium kitchen appliances and essentials
                        </p>
                    </div>

                    <asp:Label ID="lblMsg"
                        runat="server"
                        CssClass="mt-5 block text-sm font-medium text-red-600 break-words" />

                    <div class="mt-6 sm:mt-8 space-y-5">

                        <!-- Full Name -->
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-3">
                                Full Name
                            </label>

                            <div class="relative">
                                <span class="absolute inset-y-0 left-4 flex items-center text-slate-400">
                                    <svg xmlns="http://www.w3.org/2000/svg"
                                        class="h-5 w-5"
                                        fill="none"
                                        viewBox="0 0 24 24"
                                        stroke="currentColor">
                                        <path stroke-linecap="round"
                                            stroke-linejoin="round"
                                            stroke-width="2"
                                            d="M5.121 17.804A13.937 13.937 0 0112 16c2.5 0 4.847.655 6.879 1.804M15 10a3 3 0 11-6 0 3 3 0 016 0z" />
                                    </svg>
                                </span>

                                <asp:TextBox ID="txtFullName"
                                    runat="server"
                                    CssClass="block w-full rounded-2xl border border-slate-200 bg-slate-50 pl-12 pr-4 py-3.5 sm:py-4 text-sm sm:text-base text-slate-700 outline-none focus:ring-2 focus:ring-blue-600"
                                    Placeholder="Enter your full name" />
                            </div>
                        </div>

                        <!-- Email -->
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-3">
                                Email Address
                            </label>

                            <div class="relative">
                                <span class="absolute inset-y-0 left-4 flex items-center text-slate-400">
                                    <svg xmlns="http://www.w3.org/2000/svg"
                                        class="h-5 w-5"
                                        fill="none"
                                        viewBox="0 0 24 24"
                                        stroke="currentColor">
                                        <path stroke-linecap="round"
                                            stroke-linejoin="round"
                                            stroke-width="2"
                                            d="M4 6h16v12H4z" />
                                        <path stroke-linecap="round"
                                            stroke-linejoin="round"
                                            stroke-width="2"
                                            d="M22 6l-10 7L2 6" />
                                    </svg>
                                </span>

                                <asp:TextBox ID="txtEmail"
                                    runat="server"
                                    TextMode="Email"
                                    CssClass="block w-full rounded-2xl border border-slate-200 bg-slate-50 pl-12 pr-4 py-3.5 sm:py-4 text-sm sm:text-base text-slate-700 outline-none focus:ring-2 focus:ring-blue-600"
                                    Placeholder="name@example.com" />
                            </div>
                        </div>

                        <!-- Phone and DOB -->
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-3">
                                    Phone Number
                                </label>

                                <div class="relative">
                                    <span class="absolute inset-y-0 left-4 flex items-center text-slate-400">
                                        <svg xmlns="http://www.w3.org/2000/svg"
                                            class="h-5 w-5"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M3 5a2 2 0 012-2h3.28a2 2 0 011.97 1.515l.57 2.28a2 2 0 01-.54 1.94l-1.2 1.2a16 16 0 006.4 6.4l1.2-1.2a2 2 0 011.94-.54l2.28.57A2 2 0 0121 15.72V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
                                        </svg>
                                    </span>

                                    <asp:TextBox ID="txtPhoneNumber"
                                        runat="server"
                                        CssClass="block w-full rounded-2xl border border-slate-200 bg-slate-50 pl-12 pr-4 py-3.5 sm:py-4 text-sm sm:text-base text-slate-700 outline-none focus:ring-2 focus:ring-blue-600"
                                        Placeholder="+977 98XXXXXXXX" />
                                </div>
                            </div>

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-3">
                                    Date of Birth
                                </label>

                                <asp:TextBox ID="txtDateOfBirth"
                                    runat="server"
                                    TextMode="Date"
                                    CssClass="block w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3.5 sm:py-4 text-sm sm:text-base text-slate-700 outline-none focus:ring-2 focus:ring-blue-600" />
                            </div>
                        </div>

                        <!-- Passwords -->
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-3">
                                    Create Password
                                </label>

                                <div class="relative">
                                    <span class="absolute inset-y-0 left-4 flex items-center text-slate-400">
                                        <svg xmlns="http://www.w3.org/2000/svg"
                                            class="h-5 w-5"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M17 11V7a5 5 0 00-10 0v4m-1 0h12a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4a2 2 0 012-2z" />
                                        </svg>
                                    </span>

                                    <asp:TextBox ID="txtPassword"
                                        runat="server"
                                        TextMode="Password"
                                        CssClass="block w-full rounded-2xl border border-slate-200 bg-slate-50 pl-12 pr-12 py-3.5 sm:py-4 text-sm sm:text-base text-slate-700 outline-none focus:ring-2 focus:ring-blue-600"
                                        Placeholder="••••••••" />

                                    <button type="button"
                                        onclick="togglePassword('<%= txtPassword.ClientID %>', this)"
                                        class="absolute inset-y-0 right-4 flex items-center text-slate-400 hover:text-slate-600"
                                        aria-label="Toggle password visibility">
                                        <svg class="show-icon h-5 w-5"
                                            xmlns="http://www.w3.org/2000/svg"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M15 12a3 3 0 11-6 0 3 3 0 016 0" />
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                                        </svg>

                                        <svg class="hide-icon hidden h-5 w-5"
                                            xmlns="http://www.w3.org/2000/svg"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.542-7a9.956 9.956 0 012.23-3.592M6.7 6.7A9.956 9.956 0 0112 5c4.478 0 8.268 2.943 9.542 7a9.97 9.97 0 01-4.293 5.057M3 3l18 18" />
                                        </svg>
                                    </button>
                                </div>
                            </div>

                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-3">
                                    Confirm Password
                                </label>

                                <div class="relative">
                                    <span class="absolute inset-y-0 left-4 flex items-center text-slate-400">
                                        <svg xmlns="http://www.w3.org/2000/svg"
                                            class="h-5 w-5"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M17 11V7a5 5 0 00-10 0v4m-1 0h12a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4a2 2 0 012-2z" />
                                        </svg>
                                    </span>

                                    <asp:TextBox ID="txtConfirmPassword"
                                        runat="server"
                                        TextMode="Password"
                                        CssClass="block w-full rounded-2xl border border-slate-200 bg-slate-50 pl-12 pr-12 py-3.5 sm:py-4 text-sm sm:text-base text-slate-700 outline-none focus:ring-2 focus:ring-blue-600"
                                        Placeholder="••••••••" />

                                    <button type="button"
                                        onclick="togglePassword('<%= txtConfirmPassword.ClientID %>', this)"
                                        class="absolute inset-y-0 right-4 flex items-center text-slate-400 hover:text-slate-600"
                                        aria-label="Toggle password visibility">
                                        <svg class="show-icon h-5 w-5"
                                            xmlns="http://www.w3.org/2000/svg"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M15 12a3 3 0 11-6 0 3 3 0 016 0" />
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                                        </svg>

                                        <svg class="hide-icon hidden h-5 w-5"
                                            xmlns="http://www.w3.org/2000/svg"
                                            fill="none"
                                            viewBox="0 0 24 24"
                                            stroke="currentColor">
                                            <path stroke-linecap="round"
                                                stroke-linejoin="round"
                                                stroke-width="2"
                                                d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.542-7a9.956 9.956 0 012.23-3.592M6.7 6.7A9.956 9.956 0 0112 5c4.478 0 8.268 2.943 9.542 7a9.97 9.97 0 01-4.293 5.057M3 3l18 18" />
                                        </svg>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- Terms -->
                        <div class="flex items-start gap-3 pt-1">
                            <asp:CheckBox ID="chkTerms"
                                runat="server"
                                CssClass="mt-1 h-4 w-4 rounded border-slate-300 text-blue-600 focus:ring-blue-500 shrink-0" />

                            <label for="<%= chkTerms.ClientID %>" class="text-sm text-slate-500 leading-6">
                                I agree to the
                                <a href="#" class="text-blue-600 hover:text-blue-700">Terms of Service</a>
                                and
                                <a href="#" class="text-blue-600 hover:text-blue-700">Privacy Policy</a>
                            </label>
                        </div>

                        <!-- Button -->
                        <asp:Button ID="btnRegister"
                            runat="server"
                            Text="Register →"
                            OnClick="btnRegister_Click"
                            CssClass="w-full rounded-2xl bg-blue-600 text-white text-base sm:text-lg font-semibold py-3.5 sm:py-4 shadow-md hover:bg-blue-700 transition cursor-pointer" />
                    </div>
                </div>
            </div>

            <div class="text-center mt-8 sm:mt-10 text-sm text-slate-400 px-4">
                © 2024 KitchenKart Inc. All rights reserved.
            </div>
        </div>
    </section>

    <script>
        function togglePassword(inputId, button) {
            const input = document.getElementById(inputId);
            const showIcon = button.querySelector(".show-icon");
            const hideIcon = button.querySelector(".hide-icon");

            if (input.type === "password") {
                input.type = "text";
                showIcon.classList.add("hidden");
                hideIcon.classList.remove("hidden");
            } else {
                input.type = "password";
                hideIcon.classList.add("hidden");
                showIcon.classList.remove("hidden");
            }
        }
    </script>

</asp:Content>