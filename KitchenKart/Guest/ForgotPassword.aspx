<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="ForgotPassword.aspx.cs" Inherits="KitchenKart.Guest.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<script src="https://cdn.tailwindcss.com"></script>

<div class="min-h-[calc(100vh-64px)] bg-slate-50 flex items-center justify-center px-4 py-10">
    <div class="w-full max-w-md">
        <div class="bg-white border border-slate-200 rounded-3xl shadow-sm p-6 sm:p-8">

            <div class="flex items-center justify-center w-16 h-16 rounded-2xl bg-blue-100 mx-auto mb-6">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-8 h-8 text-blue-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 4.26a2 2 0 002.22 0L21 8m-18 8h18a2 2 0 002-2V8a2 2 0 00-2-2H3a2 2 0 00-2 2v6a2 2 0 002 2z" />
                </svg>
            </div>

            <div class="text-center mb-6">
                <h1 class="text-3xl sm:text-4xl font-bold text-slate-900">Forgot Password?</h1>
                <p class="mt-3 text-sm text-slate-500 leading-6">
                    Enter your registered email address and we will send you a secure password reset link.
                </p>
            </div>

            <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>

            <div class="mb-5">
                <label for="<%= txtEmail.ClientID %>" class="block text-sm font-semibold text-slate-700 mb-2">
                    Email Address
                </label>

                <div class="flex items-center gap-3 rounded-2xl border border-slate-300 bg-slate-50 px-4 py-3 focus-within:border-blue-500 focus-within:ring-4 focus-within:ring-blue-100 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5 text-slate-400 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 4.26a2 2 0 002.22 0L21 8m-18 8h18a2 2 0 002-2V8a2 2 0 00-2-2H3a2 2 0 00-2 2v6a2 2 0 002 2z" />
                    </svg>

                    <asp:TextBox ID="txtEmail" runat="server"
                        TextMode="Email"
                        MaxLength="100"
                        placeholder="name@example.com"
                        CssClass="w-full bg-transparent outline-none text-sm text-slate-800 placeholder-slate-400" />
                </div>

                <div class="mt-2 min-h-[20px]">
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email address is required."
                        Display="Dynamic"
                        CssClass="text-xs text-red-600" />

                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Please enter a valid email address."
                        Display="Dynamic"
                        CssClass="text-xs text-red-600" />
                </div>
            </div>

            <asp:Button ID="btnReset" runat="server"
                Text="Send Reset Link"
                OnClick="btnReset_Click"
                OnClientClick="handleSend(this)"
                CssClass="w-full rounded-2xl bg-slate-900 hover:bg-blue-600 text-white font-semibold text-sm py-3.5 transition cursor-pointer" />

            <div class="mt-5 text-center">
                <a href="Login.aspx" class="inline-flex items-center gap-2 text-sm text-slate-500 hover:text-blue-600 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7" />
                    </svg>
                    Back to login
                </a>
            </div>

            <div class="mt-6 pt-5 border-t border-slate-100 text-center">
                <p class="text-[11px] tracking-[0.2em] uppercase text-slate-300 font-semibold">
                    Secure Marketplace Encryption
                </p>
            </div>

        </div>
    </div>
</div>

<script>
    (function () {
        var lbl = document.getElementById('<%= lblMsg.ClientID %>');
        if (!lbl) return;

        var text = lbl.innerText.trim();
        if (!text) return;

        lbl.classList.add('block', 'mb-4', 'px-4', 'py-3', 'rounded-2xl', 'text-sm', 'font-medium', 'text-center');

        if ((lbl.className || '').indexOf('success') !== -1 || (lbl.className || '').indexOf('green') !== -1) {
            lbl.classList.add('bg-green-50', 'text-green-700', 'border', 'border-green-200');
        } else {
            lbl.classList.add('bg-red-50', 'text-red-700', 'border', 'border-red-200');
        }
    })();

    function handleSend(btn) {
        setTimeout(function () {
            var validators = document.querySelectorAll('[id$="rfvEmail"],[id$="revEmail"]');
            var hasError = false;

            validators.forEach(function (el) {
                if (el.innerText.trim() && el.style.display !== 'none') {
                    hasError = true;
                }
            });

            if (!hasError) {
                btn.disabled = true;
                btn.value = 'Sending...';
                btn.classList.add('opacity-70', 'cursor-not-allowed');
            }
        }, 10);
    }
</script>

</asp:Content>