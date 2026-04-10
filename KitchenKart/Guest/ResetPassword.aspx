<%@ Page Title="Reset Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="ResetPassword.aspx.cs" Inherits="KitchenKart.Guest.ResetPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<script src="https://cdn.tailwindcss.com"></script>

<asp:HiddenField ID="hfToken" runat="server" />

<div class="min-h-[calc(100vh-64px)] bg-slate-50 flex items-center justify-center px-4 py-10">
    <div class="w-full max-w-md">
        <div class="bg-white border border-slate-200 rounded-3xl shadow-sm p-6 sm:p-8">

            <div class="flex items-center justify-center w-16 h-16 rounded-2xl bg-indigo-100 mx-auto mb-6">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-8 h-8 text-indigo-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2h-1V9a5 5 0 00-10 0v2H6a2 2 0 00-2 2v6a2 2 0 002 2zm3-10V9a3 3 0 116 0v2H9z" />
                </svg>
            </div>

            <div class="text-center mb-6">
                <h1 class="text-3xl sm:text-4xl font-bold text-slate-900">Reset Password</h1>
                <p class="mt-3 text-sm text-slate-500 leading-6">
                    Enter your new password below to secure your KitchenKart account.
                </p>
            </div>

            <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>

            <div class="mb-5">
                <label for="<%= txtNewPassword.ClientID %>" class="block text-sm font-semibold text-slate-700 mb-2">
                    New Password
                </label>

                <div class="flex items-center gap-3 rounded-2xl border border-slate-300 bg-slate-50 px-4 py-3 focus-within:border-indigo-500 focus-within:ring-4 focus-within:ring-indigo-100 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5 text-slate-400 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2h-1V9a5 5 0 00-10 0v2H6a2 2 0 00-2 2v6a2 2 0 002 2zm3-10V9a3 3 0 116 0v2H9z" />
                    </svg>

                    <asp:TextBox ID="txtNewPassword" runat="server"
                        TextMode="Password"
                        placeholder="Enter new password"
                        onkeyup="checkStrength(this.value); checkMatch();"
                        CssClass="w-full bg-transparent outline-none text-sm text-slate-800 placeholder-slate-400" />

                    <button type="button" onclick="togglePwd('<%= txtNewPassword.ClientID %>', this)" class="text-slate-400 hover:text-indigo-600 transition">
                        <svg class="eye-show w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                            <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                        </svg>
                        <svg class="eye-hide w-5 h-5 hidden" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M13.875 18.825A10.05 10.05 0 0112 19c-5.523 0-10-7-10-7a18.69 18.69 0 014.224-4.932M9.88 9.88a3 3 0 104.24 4.24" />
                            <path stroke-linecap="round" stroke-linejoin="round" d="M6.1 6.1A9.956 9.956 0 0112 5c5.523 0 10 7 10 7a18.8 18.8 0 01-3.162 3.974M3 3l18 18" />
                        </svg>
                    </button>
                </div>

                <div id="strengthWrap" class="hidden mt-3">
                    <div class="w-full h-2 bg-slate-100 rounded-full overflow-hidden">
                        <div id="strengthBar" class="h-full w-0 rounded-full transition-all duration-300"></div>
                    </div>
                    <p id="strengthLabel" class="mt-2 text-xs font-medium text-slate-500"></p>
                </div>

                <ul id="reqList" class="hidden mt-3 space-y-1">
                    <li id="req-len" class="text-xs text-slate-400 flex items-center gap-2">
                        <span class="w-2 h-2 rounded-full bg-slate-300"></span>At least 6 characters
                    </li>
                    <li id="req-upper" class="text-xs text-slate-400 flex items-center gap-2">
                        <span class="w-2 h-2 rounded-full bg-slate-300"></span>One uppercase letter
                    </li>
                    <li id="req-num" class="text-xs text-slate-400 flex items-center gap-2">
                        <span class="w-2 h-2 rounded-full bg-slate-300"></span>One number
                    </li>
                </ul>
            </div>

            <div class="mb-5">
                <label for="<%= txtConfirmPassword.ClientID %>" class="block text-sm font-semibold text-slate-700 mb-2">
                    Confirm Password
                </label>

                <div class="flex items-center gap-3 rounded-2xl border border-slate-300 bg-slate-50 px-4 py-3 focus-within:border-indigo-500 focus-within:ring-4 focus-within:ring-indigo-100 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5 text-slate-400 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4" />
                        <path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2h-1V9a5 5 0 00-10 0v2H6a2 2 0 00-2 2v6a2 2 0 002 2z" />
                    </svg>

                    <asp:TextBox ID="txtConfirmPassword" runat="server"
                        TextMode="Password"
                        placeholder="Confirm new password"
                        onkeyup="checkMatch()"
                        CssClass="w-full bg-transparent outline-none text-sm text-slate-800 placeholder-slate-400" />

                    <button type="button" onclick="togglePwd('<%= txtConfirmPassword.ClientID %>', this)" class="text-slate-400 hover:text-indigo-600 transition">
                        <svg class="eye-show w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                            <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                        </svg>
                        <svg class="eye-hide w-5 h-5 hidden" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M13.875 18.825A10.05 10.05 0 0112 19c-5.523 0-10-7-10-7a18.69 18.69 0 014.224-4.932M9.88 9.88a3 3 0 104.24 4.24" />
                            <path stroke-linecap="round" stroke-linejoin="round" d="M6.1 6.1A9.956 9.956 0 0112 5c5.523 0 10 7 10 7a18.8 18.8 0 01-3.162 3.974M3 3l18 18" />
                        </svg>
                    </button>
                </div>

                <div id="matchMsg" class="hidden mt-2 text-xs font-medium"></div>
            </div>

            <asp:Button ID="btnResetPassword" runat="server"
                Text="Reset Password"
                OnClick="btnResetPassword_Click"
                OnClientClick="startLoading(this)"
                CssClass="w-full rounded-2xl bg-slate-900 hover:bg-indigo-600 text-white font-semibold text-sm py-3.5 transition cursor-pointer" />

            <div class="mt-5 text-center">
                <a href="Login.aspx" class="inline-flex items-center gap-2 text-sm text-slate-500 hover:text-indigo-600 transition">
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
        } else if ((lbl.className || '').indexOf('warning') !== -1) {
            lbl.classList.add('bg-yellow-50', 'text-yellow-700', 'border', 'border-yellow-200');
        } else {
            lbl.classList.add('bg-red-50', 'text-red-700', 'border', 'border-red-200');
        }
    })();

    function togglePwd(inputId, btn) {
        var input = document.getElementById(inputId);
        var show = btn.querySelector('.eye-show');
        var hide = btn.querySelector('.eye-hide');

        if (input.type === 'password') {
            input.type = 'text';
            show.classList.add('hidden');
            hide.classList.remove('hidden');
        } else {
            input.type = 'password';
            hide.classList.add('hidden');
            show.classList.remove('hidden');
        }
    }

    function setReq(id, met) {
        var el = document.getElementById(id);
        if (!el) return;

        var dot = el.querySelector('span');

        if (met) {
            el.classList.remove('text-slate-400');
            el.classList.add('text-green-600');
            dot.classList.remove('bg-slate-300');
            dot.classList.add('bg-green-500');
        } else {
            el.classList.remove('text-green-600');
            el.classList.add('text-slate-400');
            dot.classList.remove('bg-green-500');
            dot.classList.add('bg-slate-300');
        }
    }

    function checkStrength(val) {
        var wrap = document.getElementById('strengthWrap');
        var reqs = document.getElementById('reqList');
        var bar = document.getElementById('strengthBar');
        var label = document.getElementById('strengthLabel');

        if (!val) {
            wrap.classList.add('hidden');
            reqs.classList.add('hidden');
            return;
        }

        wrap.classList.remove('hidden');
        reqs.classList.remove('hidden');

        var len = val.length >= 6;
        var upper = /[A-Z]/.test(val);
        var num = /[0-9]/.test(val);
        var spec = /[^A-Za-z0-9]/.test(val);

        setReq('req-len', len);
        setReq('req-upper', upper);
        setReq('req-num', num);

        var score = [len, upper, num, spec, val.length >= 10].filter(Boolean).length;

        if (score <= 1) {
            bar.className = 'h-full rounded-full transition-all duration-300 bg-red-500';
            bar.style.width = '20%';
            label.textContent = 'Very weak';
            label.className = 'mt-2 text-xs font-medium text-red-500';
        } else if (score === 2) {
            bar.className = 'h-full rounded-full transition-all duration-300 bg-orange-500';
            bar.style.width = '40%';
            label.textContent = 'Weak';
            label.className = 'mt-2 text-xs font-medium text-orange-500';
        } else if (score === 3) {
            bar.className = 'h-full rounded-full transition-all duration-300 bg-yellow-500';
            bar.style.width = '60%';
            label.textContent = 'Fair';
            label.className = 'mt-2 text-xs font-medium text-yellow-500';
        } else if (score === 4) {
            bar.className = 'h-full rounded-full transition-all duration-300 bg-green-500';
            bar.style.width = '80%';
            label.textContent = 'Strong';
            label.className = 'mt-2 text-xs font-medium text-green-500';
        } else {
            bar.className = 'h-full rounded-full transition-all duration-300 bg-emerald-600';
            bar.style.width = '100%';
            label.textContent = 'Very strong';
            label.className = 'mt-2 text-xs font-medium text-emerald-600';
        }
    }

    function checkMatch() {
        var pw1 = document.getElementById('<%= txtNewPassword.ClientID %>');
        var pw2 = document.getElementById('<%= txtConfirmPassword.ClientID %>');
        var msg = document.getElementById('matchMsg');

        if (!pw2.value) {
            msg.classList.add('hidden');
            return;
        }

        msg.classList.remove('hidden');

        if (pw1.value === pw2.value) {
            msg.className = 'mt-2 text-xs font-medium text-green-600';
            msg.textContent = '✓ Passwords match';
        } else {
            msg.className = 'mt-2 text-xs font-medium text-red-600';
            msg.textContent = '✗ Passwords do not match';
        }
    }

    function startLoading(btn) {
        setTimeout(function () {
            btn.disabled = true;
            btn.value = 'Resetting...';
            btn.classList.add('opacity-70', 'cursor-not-allowed');
        }, 10);
    }
</script>

</asp:Content>