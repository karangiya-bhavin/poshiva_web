<%@ Page Title="Sign In" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Login Page itself -->
    <style type="text/css">
        .auth-wrapper-pro {
            max-width: 1040px;
            margin: 40px auto 80px;
            padding: 0 20px;
        }

        .auth-card-split {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            background: #ffffff;
            border-radius: 28px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 20px 45px -10px rgba(15, 23, 42, 0.08);
            overflow: hidden;
        }

        /* Left Side */
        .auth-media-pane {
            background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);
            padding: 48px 40px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            border-right: 1px solid #d1fae5;
        }

        .auth-media-pane h2 {
            font-size: 32px;
            color: #064e3b;
            margin-bottom: 8px;
            font-weight: 800;
            line-height: 1.2;
        }

        .auth-media-pane p.sub {
            color: #475569;
            font-size: 14.5px;
            margin-bottom: 28px;
        }

        .auth-feat-row {
            display: flex;
            gap: 14px;
            margin-bottom: 18px;
        }

        .af-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: #ffffff;
            color: #10b981;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
        }

        .auth-feat-row h4 {
            font-size: 14.5px;
            color: #0f172a;
            margin-bottom: 2px;
        }

        .auth-feat-row p {
            font-size: 12.5px;
            color: #64748b;
        }

        .auth-van-photo {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            margin-top: 20px;
        }

        /* Right Form Pane */
        .auth-form-pane {
            padding: 48px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            text-align: center;
        }

        .auth-brand-emblem {
            height: 48px;
            margin-bottom: 16px;
        }

        .auth-form-pane h3 {
            font-size: 26px;
            color: #064e3b;
            margin-bottom: 4px;
            font-weight: 800;
        }

        .auth-form-pane p.desc {
            font-size: 13.5px;
            color: #64748b;
            margin-bottom: 20px;
        }

        .f-field {
            text-align: left;
            margin-bottom: 18px;
        }

        .f-field label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
        }

        .input-icon-shell {
            position: relative;
        }

        .input-icon-shell i.f-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 15px;
        }

        .input-icon-shell input {
            display: block;
            box-sizing: border-box;
            width: 100%;
            padding: 12px 14px 12px 42px;
            font-size: 14px;
            border: 1.5px solid #cbd5e1;
            border-radius: 10px;
            outline: none;
            background: #f8fafc;
            color: #0f172a;
            transition: all 0.2s;
        }

        .input-icon-shell input.f-password {
            padding-right: 42px;
        }

        .input-icon-shell input:focus {
            border-color: #10b981;
            background: #ffffff;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.15);
        }

        .toggle-pwd-btn {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            padding: 0;
            border: 0;
            background: transparent;
            color: #94a3b8;
            cursor: pointer;
            font-size: 14px;
        }

        .toggle-pwd-btn:hover {
            color: #334155;
        }

        .login-actions-row {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            font-size: 13px;
            margin-bottom: 24px;
        }

        .login-actions-row a {
            color: #10b981;
            font-weight: 700;
        }

        .btn-signin-submit {
            width: 100%;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 13px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.3);
            transition: all 0.2s;
        }

        .btn-signin-submit:hover {
            transform: translateY(-1px);
            box-shadow: 0 10px 22px rgba(16, 185, 129, 0.4);
        }

        .auth-switch-note {
            font-size: 13.5px;
            color: #64748b;
            margin-top: 24px;
        }

        .auth-switch-note a {
            color: #10b981;
            font-weight: 700;
        }

        @media (max-width: 860px) {
            .auth-card-split { grid-template-columns: 1fr; }
            .auth-media-pane { border-right: none; border-bottom: 1px solid #d1fae5; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-wrapper-pro">
        <div class="auth-card-split">
            <!-- Left Side Details -->
            <div class="auth-media-pane">
                <div>
                    <h2>Welcome Back!<br /><span style="color:#10b981;">Nourish Hope Together</span></h2>
                    <p class="sub">Log in to track your food donation impact, coordinate pickups, and access CSR verification receipts.</p>

                    <div class="auth-feat-row">
                        <div class="af-icon"><i class="fa-solid fa-utensils"></i></div>
                        <div>
                            <h4>Real-Time Pickup Dispatch</h4>
                            <p>Instant alerts to local volunteers and vetted NGO kitchens.</p>
                        </div>
                    </div>

                    <div class="auth-feat-row">
                        <div class="af-icon"><i class="fa-solid fa-certificate"></i></div>
                        <div>
                            <h4>Verified Impact Ledgers</h4>
                            <p>Download monthly 80G tax receipts and CO2 prevention audits.</p>
                        </div>
                    </div>
                </div>

                <img src="Images/delivery-van.jpg" alt="Poshiva Electric Delivery Van" class="auth-van-photo" />
            </div>

            <!-- Right Form Pane -->
            <div class="auth-form-pane">
                <img src="Images/logo.svg" alt="Poshiva Logo" class="auth-brand-emblem" />
                <h3>Sign In to Poshiva</h3>
                <p class="desc">Please enter your credentials to access your portal</p>

                <!-- Email Address with .NET Validators -->
                <div class="f-field">
                    <label for="<%= txtEmail.ClientID %>">Email Address *</label>
                    <div class="input-icon-shell">
                        <i class="fa-regular fa-envelope f-icon"></i>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" MaxLength="254" autocomplete="username" placeholder="name@organization.com"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email address is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgLogin"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$" ErrorMessage="Enter a valid email address format" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgLogin"></asp:RegularExpressionValidator>
                </div>

                <!-- Password with .NET Validators -->
                <div class="f-field">
                    <label for="<%= txtPassword.ClientID %>">Password *</label>
                    <div class="input-icon-shell">
                        <i class="fa-solid fa-lock f-icon"></i>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="f-password" TextMode="Password" autocomplete="current-password" placeholder="Enter your password"></asp:TextBox>
                        <button type="button" class="fa-regular fa-eye toggle-pwd-btn" id="eyeIcon" aria-label="Show password" aria-controls="<%= txtPassword.ClientID %>" onclick="togglePasswordVisibility()"></button>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgLogin"></asp:RequiredFieldValidator>
                </div>

                <div class="login-actions-row">
                    <a href="ForgotPassword.aspx">Forgot Password?</a>
                </div>

                <asp:Label ID="lblLoginError" runat="server" CssClass="text-danger" Visible="false" />
                <!-- ASP.NET Server Button -->
                <asp:Button ID="btnLogin" runat="server" Text="Sign In to Portal" CssClass="btn-signin-submit" ValidationGroup="vgLogin" OnClick="BtnLogin_Click" />

                <div class="auth-switch-note">
                    Don't have an account yet? <a href="Register.aspx">Create Free Account</a>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function togglePasswordVisibility() {
            var pwd = document.getElementById('<%= txtPassword.ClientID %>');
            var icon = document.getElementById('eyeIcon');
            if (!pwd || !icon) {
                return;
            }

            var showingPassword = pwd.type === 'password';
            pwd.type = showingPassword ? 'text' : 'password';
            icon.className = showingPassword
                ? 'fa-regular fa-eye-slash toggle-pwd-btn'
                : 'fa-regular fa-eye toggle-pwd-btn';
            icon.setAttribute('aria-label', showingPassword ? 'Hide password' : 'Show password');
        }
    </script>
</asp:Content>
