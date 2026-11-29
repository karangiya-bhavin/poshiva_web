<%@ Page Title="Verify OTP" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="VerifyOTP.aspx.cs" Inherits="VerifyOTP" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Verify OTP Page itself -->
    <style type="text/css">
        .otp-page-wrapper {
            min-height: 80vh;
            background: url('Images/nature-bg.jpg') no-repeat center center;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 50px 20px;
            position: relative;
        }

        .otp-page-wrapper::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(5px);
        }

        .otp-dialog-box {
            position: relative;
            z-index: 2;
            max-width: 480px;
            width: 100%;
            background: #ffffff;
            border-radius: 28px;
            padding: 40px 36px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.15);
            border: 1.5px solid #a7f3d0;
            text-align: center;
        }

        .btn-otp-back {
            position: absolute;
            top: 24px;
            left: 24px;
            padding: 6px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 13px;
            color: #475569;
            font-weight: 600;
            background: #ffffff;
        }

        .btn-otp-back:hover {
            border-color: #10b981;
            color: #10b981;
        }

        .otp-bubble-icon {
            width: 80px;
            height: 80px;
            margin: 16px auto 16px;
            border-radius: 50%;
            background: #ecfdf5;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: #10b981;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 8px 18px rgba(16, 185, 129, 0.15);
        }

        .otp-dialog-box h2 {
            font-size: 26px;
            color: #064e3b;
            margin-bottom: 6px;
            font-weight: 800;
        }

        .otp-dialog-box p.sub {
            font-size: 13.5px;
            color: #64748b;
            margin-bottom: 4px;
        }

        .otp-user-email-pill {
            font-size: 14px;
            font-weight: 700;
            color: #047857;
            margin-bottom: 24px;
            display: inline-block;
            background: #ecfdf5;
            padding: 4px 14px;
            border-radius: 9999px;
            border: 1px solid #a7f3d0;
        }

        .otp-digits-flex {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 16px;
        }

        .otp-box-digit {
            width: 48px;
            height: 54px;
            text-align: center;
            font-size: 24px;
            font-weight: 800;
            color: #064e3b;
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            outline: none;
            background: #f8fafc;
            transition: all 0.2s;
        }

        .otp-box-digit:focus {
            border-color: #10b981;
            background: #ffffff;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.2);
        }

        .otp-countdown-bar {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 22px;
        }

        .otp-countdown-bar a {
            color: #10b981;
            font-weight: 700;
        }

        .security-badge-shield {
            background: #f0fdf4;
            border: 1px solid #d1fae5;
            border-radius: 12px;
            padding: 12px 16px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12.5px;
            color: #047857;
            margin-bottom: 24px;
            text-align: left;
        }

        .btn-confirm-otp {
            width: 100%;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 13px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.3);
            transition: all 0.2s;
        }

        .btn-confirm-otp:hover {
            transform: translateY(-1px);
            box-shadow: 0 10px 22px rgba(16, 185, 129, 0.4);
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="otp-page-wrapper">
        <div class="otp-dialog-box">
            <a href="javascript:history.back()" class="btn-otp-back">&larr; Back</a>

            <div class="otp-bubble-icon">
                <i class="fa-regular fa-envelope-open"></i>
            </div>

            <h2>Enter 6-Digit OTP</h2>
            <p class="sub">We have transmitted a single-use verification code to</p>
            <asp:Label ID="lblUserEmail" runat="server" CssClass="otp-user-email-pill" Text="bhavin@gmail.com"></asp:Label>

            <!-- Auto-advancing 6 digit boxes synced to hidden/server ASP.NET input -->
            <div class="otp-digits-flex">
                <input type="text" class="otp-box-digit" maxlength="1" id="d1" oninput="digitEntered(this, 'd2')" onkeydown="digitBack(event, this, null)" autofocus />
                <input type="text" class="otp-box-digit" maxlength="1" id="d2" oninput="digitEntered(this, 'd3')" onkeydown="digitBack(event, this, 'd1')" />
                <input type="text" class="otp-box-digit" maxlength="1" id="d3" oninput="digitEntered(this, 'd4')" onkeydown="digitBack(event, this, 'd2')" />
                <input type="text" class="otp-box-digit" maxlength="1" id="d4" oninput="digitEntered(this, 'd5')" onkeydown="digitBack(event, this, 'd3')" />
                <input type="text" class="otp-box-digit" maxlength="1" id="d5" oninput="digitEntered(this, 'd6')" onkeydown="digitBack(event, this, 'd4')" />
                <input type="text" class="otp-box-digit" maxlength="1" id="d6" oninput="digitEntered(this, null)" onkeydown="digitBack(event, this, 'd5')" />
            </div>

            <!-- Underlying ASP.NET TextBox for server validation -->
            <asp:TextBox ID="txtOtpCode" runat="server" style="display:none;"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvOtp" runat="server" ControlToValidate="txtOtpCode" ErrorMessage="Please enter the complete 6-digit OTP" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgOtp"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revOtp" runat="server" ControlToValidate="txtOtpCode" ValidationExpression="^[0-9]{6}$" ErrorMessage="OTP must be 6 numeric digits" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgOtp"></asp:RegularExpressionValidator>

            <div class="otp-countdown-bar">
                Need a new code? <asp:LinkButton ID="lnkResend" runat="server" OnClick="BtnResend_Click">Generate a new OTP</asp:LinkButton>
            </div>

            <div class="security-badge-shield">
                <i class="fa-solid fa-shield-halved" style="font-size:18px;"></i>
                <div>For account security, this verification token expires in 5 minutes.</div>
            </div>

            <!-- ASP.NET Server Button -->
            <asp:Button ID="btnVerify" runat="server" Text="Verify & Proceed &rarr;" CssClass="btn-confirm-otp" ValidationGroup="vgOtp" OnClick="BtnVerify_Click" />

            <asp:Label ID="lblOtpError" runat="server" CssClass="text-danger" Visible="false" style="display:block; margin-top:12px; font-size:13px; font-weight:600;"></asp:Label>

            <asp:Panel ID="pnlOtpDisplay" runat="server" Visible="false" style="margin-top:18px; padding:12px 16px; background:#ecfdf5; border:1px dashed #10b981; border-radius:12px; color:#064e3b; font-size:13.5px;">
                Your verification OTP is: <asp:Label ID="lblDisplayOtp" runat="server" style="font-weight:800; font-size:18px; letter-spacing:3px; color:#047857; margin-left:6px;"></asp:Label>
            </asp:Panel>
        </div>
    </div>

    <!-- Client-Side Auto-Advance and Timer Script -->
    <script type="text/javascript">
        function syncOtp() {
            var val = '';
            for (var i = 1; i <= 6; i++) {
                var digit = document.getElementById('d' + i);
                val += digit ? Reflect.get(digit, 'value') || '' : '';
            }
            var otpCode = document.getElementById('<%= txtOtpCode.ClientID %>');
            if (otpCode) Reflect.set(otpCode, 'value', val);
        }

        // @ts-ignore Inline ASPX event handlers are JavaScript entry points.
        function digitEntered(current, nextId) {
            var value = Reflect.get(current, 'value') || '';
            Reflect.set(current, 'value', value.replace(/[^0-9]/g, ''));
            syncOtp();
            if (Reflect.get(current, 'value').length === 1 && nextId) {
                var next = document.getElementById(nextId);
                if (next instanceof HTMLElement) next.focus();
            }
        }

        // @ts-ignore Inline ASPX event handlers are JavaScript entry points.
        function digitBack(e, current, prevId) {
            if (e.key === 'Backspace' && !Reflect.get(current, 'value') && prevId) {
                var previous = document.getElementById(prevId);
                if (previous instanceof HTMLElement) previous.focus();
            }
        }

        // 5-min timer
        var secLeft = 285;
        setInterval(function() {
            if (secLeft > 0) {
                secLeft--;
                var m = Math.floor(secLeft / 60);
                var s = secLeft % 60;
                var timer = document.getElementById('timerCountdown');
                if (timer) timer.textContent = (m < 10 ? '0' : '') + m + ':' + (s < 10 ? '0' : '') + s;
            }
        }, 1000);

        function resendCode() {
            secLeft = 300;
            var toast = Function('return window.showToast')();
            if (typeof toast === 'function') {
                toast('New OTP Generated', 'A fresh system OTP has been generated.', 'info');
            }
        }
    </script>
</asp:Content>
