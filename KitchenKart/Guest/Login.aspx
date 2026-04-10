<%@ Page Title="Login"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="KitchenKart.Guest.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="min-h-[calc(100vh-4rem)] flex items-center justify-center px-4 sm:px-6 py-6 sm:py-10 bg-slate-50">
        <div class="w-full max-w-5xl bg-white rounded-[1.5rem] sm:rounded-[2rem] shadow-xl border border-slate-100 overflow-hidden">
            <div class="grid grid-cols-1 lg:grid-cols-2">

                <!-- Left Image Section -->
                <div class="relative hidden lg:block">
                    <img src="https://images.unsplash.com/photo-1556911220-bff31c812dba?auto=format&fit=crop&w=1200&q=80"
                        class="h-full w-full object-cover"
                        alt="Modern kitchen appliances" />

                    <div class="absolute inset-0 bg-gradient-to-t from-black/70 via-black/10 to-black/0"></div>

                    <div class="absolute top-6 left-6">
                        <span class="inline-flex items-center gap-2 rounded-full bg-white/15 text-white px-4 py-2 border border-white/20 backdrop-blur">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="h-5 w-5"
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

                            <span class="font-semibold">KitchenKart</span>
                        </span>
                    </div>

                    <div class="absolute bottom-8 left-8 right-8 text-white">
                        <h2 class="text-3xl font-extrabold leading-tight">
                            Upgrade Your Kitchen<br />
                            With Smart Appliances
                        </h2>
                        <p class="mt-3 text-sm text-white/80 max-w-sm">
                            Explore premium kitchen appliances and essentials designed for convenience, style, and modern living.
                        </p>
                    </div>
                </div>

                <!-- Right Login Section -->
                <div class="p-5 sm:p-8 lg:p-10">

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

                    <div class="mt-1 sm:mt-2">
                        <div class="h-11 w-11 sm:h-12 sm:w-12 rounded-2xl bg-blue-50 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg"
                                class="h-5 w-5 sm:h-6 sm:w-6 text-blue-600"
                                fill="none"
                                viewBox="0 0 24 24"
                                stroke="currentColor">
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    stroke-width="2"
                                    d="M12 11c1.1 0 2 .9 2 2v2a2 2 0 11-4 0v-2c0-1.1.9-2 2-2z" />
                                <path stroke-linecap="round"
                                    stroke-linejoin="round"
                                    stroke-width="2"
                                    d="M17 11V7a5 5 0 00-10 0v4" />
                            </svg>
                        </div>

                        <h1 class="mt-4 text-2xl sm:text-3xl font-extrabold tracking-tight text-slate-900">
                            Welcome Back
                        </h1>
                        <p class="mt-2 text-sm sm:text-base text-slate-600">
                            Please enter your details to sign in
                        </p>
                    </div>

                    <asp:Label ID="lblMsg"
                        runat="server"
                        CssClass="mt-5 block text-sm font-medium text-red-600 break-words" />

                    <div class="mt-6 sm:mt-8 space-y-5">

                        <!-- Email -->
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">
                                Email Address
                            </label>

                            <div class="flex items-center gap-3 rounded-2xl sm:rounded-full border border-slate-200 px-4 py-3 focus-within:ring-2 focus-within:ring-blue-600 bg-white">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="h-5 w-5 text-slate-400 shrink-0"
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

                                <asp:TextBox ID="txtEmail"
                                    runat="server"
                                    CssClass="w-full min-w-0 outline-none text-sm sm:text-base bg-transparent"
                                    Placeholder="name@example.com" />
                            </div>
                        </div>

                        <!-- Password -->
                        <div>
                            <div class="flex items-center justify-between gap-3">
                                <label class="block text-sm font-semibold text-slate-700 mb-2">
                                    Password
                                </label>

                                <a href="ForgotPassword.aspx"
                                    class="text-xs sm:text-sm font-semibold text-blue-600 hover:text-blue-700 whitespace-nowrap">
                                    Forgot Password?
                                </a>
                            </div>

                            <div class="relative flex items-center rounded-2xl sm:rounded-full border border-slate-200 px-4 py-3 focus-within:ring-2 focus-within:ring-blue-600 bg-white">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="h-5 w-5 text-slate-400 mr-2 shrink-0"
                                    fill="none"
                                    viewBox="0 0 24 24"
                                    stroke="currentColor">
                                    <path stroke-linecap="round"
                                        stroke-linejoin="round"
                                        stroke-width="2"
                                        d="M17 11V7a5 5 0 00-10 0v4m-1 0h12a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4a2 2 0 012-2z" />
                                </svg>

                                <asp:TextBox ID="txtPassword"
                                    runat="server"
                                    TextMode="Password"
                                    CssClass="w-full min-w-0 outline-none text-sm sm:text-base bg-transparent pr-10"
                                    Placeholder="••••••••" />

                                <button type="button"
                                    onclick="togglePw(this)"
                                    class="absolute right-4 text-slate-400 hover:text-slate-600"
                                    aria-label="Show or hide password">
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

                        <!-- Login Button -->
                        <asp:Button ID="btnLogin"
                            runat="server"
                            Text="Login →"
                            OnClick="btnLogin_Click"
                            CssClass="w-full rounded-2xl sm:rounded-full bg-blue-600 text-white font-semibold py-3 shadow-md hover:bg-blue-700 transition" />

                        <!-- Divider -->
                        <div class="flex items-center gap-3 sm:gap-4 pt-2">
                            <div class="h-px flex-1 bg-slate-200"></div>
                            <div class="text-xs sm:text-sm text-slate-500 text-center whitespace-nowrap">Or continue with</div>
                            <div class="h-px flex-1 bg-slate-200"></div>
                        </div>

                        <!-- Social Login -->
                        <div class="grid grid-cols-2 gap-3 sm:gap-4">
                            <button type="button"
                                class="rounded-2xl sm:rounded-full border border-slate-200 py-3 font-semibold hover:bg-slate-50 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="h-5 w-5"
                                    viewBox="0 0 24 24"
                                    fill="currentColor">
                                    <path d="M16.365 1.43c0 1.14-.42 2.19-1.12 2.95-.84.91-2.2 1.61-3.39 1.51-.15-1.09.31-2.23.99-3 .75-.87 2.03-1.49 3.13-1.46.03.13.39.83.39 2zM20.5 17.15c-.59 1.35-.87 1.95-1.63 3.13-1.06 1.63-2.55 3.66-4.4 3.67-1.64.02-2.06-1.06-4.28-1.05-2.21.01-2.67 1.07-4.31 1.05-1.85-.01-3.26-1.83-4.32-3.46C-1.46 15.8-.94 8.9 2.95 6.55c1.39-.84 2.91-1.3 4.34-1.3 1.64 0 2.67 1.09 4.02 1.09 1.31 0 2.11-1.09 4-1.09 1.27 0 2.62.35 3.98 1.12-3.49 2.09-2.92 7.08 1.21 8.78z" />
                                </svg>
                            </button>

                            <button type="button"
                                class="rounded-2xl sm:rounded-full border border-slate-200 py-3 font-semibold hover:bg-slate-50 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg"
                                    class="h-5 w-5"
                                    viewBox="0 0 48 48">
                                    <path fill="#FFC107" d="M43.611 20.083H42V20H24v8h11.303C33.659 32.657 29.24 36 24 36c-6.627 0-12-5.373-12-12s5.373-12 12-12c3.059 0 5.842 1.154 7.961 3.039l5.657-5.657C34.046 6.053 29.27 4 24 4 12.955 4 4 12.955 4 24s8.955 20 20 20 20-8.955 20-20c0-1.341-.138-2.65-.389-3.917z" />
                                    <path fill="#FF3D00" d="M6.306 14.691l6.571 4.819C14.655 15.108 18.961 12 24 12c3.059 0 5.842 1.154 7.961 3.039l5.657-5.657C34.046 6.053 29.27 4 24 4c-7.682 0-14.347 4.337-17.694 10.691z" />
                                    <path fill="#4CAF50" d="M24 44c5.164 0 9.86-1.977 13.409-5.197l-6.19-5.238C29.157 35.091 26.682 36 24 36c-5.219 0-9.625-3.317-11.287-7.946l-6.522 5.025C9.505 39.556 16.227 44 24 44z" />
                                    <path fill="#1976D2" d="M43.611 20.083H42V20H24v8h11.303c-.792 2.237-2.231 4.166-4.084 5.565l.003-.002 6.19 5.238C36.971 39.205 44 34 44 24c0-1.341-.138-2.65-.389-3.917z" />
                                </svg>
                            </button>
                        </div>

                        <p class="text-center text-sm text-slate-600 pt-2 leading-6">
                            Don't have an account?
                            <a href="Register.aspx" class="font-semibold text-blue-600 hover:text-blue-700">
                                Register
                            </a>
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <script>
        function togglePw(button) {
            var input = document.getElementById("<%= txtPassword.ClientID %>");
            var showIcon = button.querySelector(".show-icon");
            var hideIcon = button.querySelector(".hide-icon");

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