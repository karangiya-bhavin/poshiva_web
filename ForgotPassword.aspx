<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Forgot Password Page itself -->
    <style type="text/css">
        .fp-wrapper {
            min-height: 80vh;
            background: url('Images/nature-bg.jpg') no-repeat center center;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 50px 20px;
            position: relative;
        }

        .fp-wrapper::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(255, 255, 255, 0.75);
            backdrop-filter: blur(4px);
        }

        .fp-card-box {
            position: relative;
            z-index: 2;
            max-width: 960px;
            width: 100%;
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(22, 163, 74, 0.2);
            display: grid;
            grid-template-columns: 1fr 1.15fr;
            overflow: hidden;
        }

        /* Left side */
        .fp-info-panel {
            background: linear-gradient(135deg, #f0fdf4 0%, #ecfdf5 100%);
            padding: 44px 36px;
            border-right: 1px solid #dcfce7;
        }

        .fp-info-panel h2 {
            font-size: 26px;
            color: #14532d;
            margin-bottom: 8px;
            font-weight: 800;
        }

        .fp-info-panel p.sub {
            font-size: 13.5px;
            color: #4b5563;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        .fp-points {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .fp-point-row {
            display: flex;
            align-items: flex-start;
            gap: 14px;
        }

        .fp-point-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #ffffff;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
            flex-shrink: 0;
        }

        .fp-point-row h4 {
            font-size: 14.5px;
            color: #1f2937;
            margin-bottom: 2px;
        }

        .fp-point-row p {
            font-size: 12.5px;
            color: #6b7280;
        }

        /* Right side */
        .fp-form-panel {
            padding: 44px 40px;
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .fp-lock-icon {
            width: 72px;
            height: 72px;
            margin: 0 auto 16px;
            display: block;
        }

        .fp-form-panel h3 {
            font-size: 24px;
            color: #14532d;
            margin-bottom: 6px;
            font-weight: 800;
        }

        .fp-form-panel p.desc {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 26px;
            line-height: 1.5;
        }

        .fp-input-wrap {
            text-align: left;
            margin-bottom: 20px;
        }

        .fp-input-wrap label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        .fp-box-with-icon {
            position: relative;
        }

        .fp-box-with-icon i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 14px;
        }

        .fp-box-with-icon input {
            width: 100%;
            padding: 12px 14px 12px 38px;
            font-size: 14px;
            border: 1.5px solid #d1d5db;
            border-radius: 10px;
            outline: none;
            transition: all 0.2s;
            font-family: inherit;
        }

        .fp-box-with-icon input:focus {
            border-color: #16a34a;
            box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.15);
        }

        .btn-send-otp {
            width: 100%;
            background-color: #16a34a;
            color: #ffffff;
            font-weight: 700;
            font-size: 14.5px;
            padding: 12px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(22, 163, 74, 0.25);
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-send-otp:hover {
            background-color: #15803d;
        }

        .fp-back-link {
            margin-top: 24px;
            padding-top: 18px;
            border-top: 1px solid #f3f4f6;
            font-size: 13px;
            color: #6b7280;
        }

        .btn-back-login {
            display: inline-block;
            margin-top: 8px;
            padding: 8px 24px;
            border: 1.5px solid #d1d5db;
            border-radius: 8px;
            color: #374151;
            font-weight: 600;
            font-size: 13px;
            transition: all 0.2s;
        }

        .btn-back-login:hover {
            border-color: #16a34a;
            color: #16a34a;
            background: #f0fdf4;
        }

        @media (max-width: 820px) {
            .fp-card-box { grid-template-columns: 1fr; }
            .fp-info-panel { border-right: none; border-bottom: 1px solid #dcfce7; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="fp-wrapper">
        <div class="fp-card-box">
            <!-- Left Info Panel -->
            <div class="fp-info-panel">
                <h2>Reset your password,<br /><span style="color:#16a34a;">regain access &#127807;</span></h2>
                <p class="sub">No worries! Enter your registered email address and we'll send you a secure OTP to reset your password.</p>

                <div class="fp-points">
                    <div class="fp-point-row">
                        <div class="fp-point-icon"><i class="fa-solid fa-shield-halved"></i></div>
                        <div>
                            <h4>Secure & Safe</h4>
                            <p>Your account is protected with end-to-end security protocols.</p>
                        </div>
                    </div>

                    <div class="fp-point-row">
                        <div class="fp-point-icon"><i class="fa-solid fa-bolt"></i></div>
                        <div>
                            <h4>Quick Recovery</h4>
                            <p>Reset your password in just a few simple steps.</p>
                        </div>
                    </div>

                    <div class="fp-point-row">
                        <div class="fp-point-icon"><i class="fa-solid fa-headset"></i></div>
                        <div>
                            <h4>We're Here to Help</h4>
                            <p>Need assistance? Our Support team is ready to help you anytime.</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Form Panel with .NET Validators -->
            <div class="fp-form-panel">
                <img src="Images/lock-icon.svg" alt="Lock Icon" class="fp-lock-icon" />
                <h3>Forgot Password?</h3>
                <p class="desc">Enter your registered email address and we'll send you an OTP to reset your password.</p>

                <div class="fp-input-wrap">
                    <label for="<%= txtForgotEmail.ClientID %>">Email Address *</label>
                    <div class="fp-box-with-icon">
                        <i class="fa-regular fa-envelope"></i>
                        <asp:TextBox ID="txtForgotEmail" runat="server" placeholder="Enter your registered email"></asp:TextBox>
                    </div>
                    <!-- ASP.NET Validation Controls -->
                    <asp:RequiredFieldValidator ID="rfvForgotEmail" runat="server" 
                        ControlToValidate="txtForgotEmail" 
                        ErrorMessage="Email Address is required" 
                        CssClass="text-danger" 
                        Display="Dynamic" 
                        ValidationGroup="vgForgot">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revForgotEmail" runat="server" 
                        ControlToValidate="txtForgotEmail" 
                        ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" 
                        ErrorMessage="Please enter a valid email address format" 
                        CssClass="text-danger" 
                        Display="Dynamic" 
                        ValidationGroup="vgForgot">
                    </asp:RegularExpressionValidator>
                </div>

                <!-- ASP.NET Server Button -->
                <asp:Button ID="btnSendOTP" runat="server" 
                    Text="Send OTP" 
                    CssClass="btn-send-otp" 
                    ValidationGroup="vgForgot" 
                    OnClick="BtnSendOTP_Click" />

                <div class="fp-back-link">
                    Remember your password?<br />
                    <a href="Login.aspx" class="btn-back-login">Back to Login</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
