<%@ Page Title="Create New Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ResetPassword.aspx.cs" Inherits="ResetPassword" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Reset Password Page itself -->
    <style type="text/css">
        .rp-wrapper {
            min-height: 80vh;
            background: url('Images/nature-bg.jpg') no-repeat center center;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 50px 20px;
            position: relative;
        }

        .rp-wrapper::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(255, 255, 255, 0.75);
            backdrop-filter: blur(4px);
        }

        .rp-card {
            position: relative;
            z-index: 2;
            max-width: 440px;
            width: 100%;
            background: #ffffff;
            border-radius: 24px;
            padding: 40px 32px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(22, 163, 74, 0.2);
            text-align: center;
        }

        .rp-lock-img {
            width: 76px;
            height: 76px;
            margin: 0 auto 16px;
            display: block;
        }

        .rp-card h2 {
            font-size: 24px;
            color: #14532d;
            margin-bottom: 6px;
            font-weight: 800;
        }

        .rp-card p.sub {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 24px;
            line-height: 1.5;
        }

        .rp-field-wrap {
            text-align: left;
            margin-bottom: 18px;
        }

        .rp-field-wrap label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        .rp-input-box {
            position: relative;
        }

        .rp-input-box i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 14px;
        }

        .rp-input-box input {
            width: 100%;
            padding: 12px 14px 12px 38px;
            font-size: 14px;
            border: 1.5px solid #d1d5db;
            border-radius: 10px;
            outline: none;
            transition: all 0.2s;
            font-family: inherit;
        }

        .rp-input-box input:focus {
            border-color: #16a34a;
            box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.15);
        }

        .rp-security-hint {
            background: #f0fdf4;
            border: 1px solid #dcfce7;
            border-radius: 10px;
            padding: 10px 14px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12.5px;
            color: #15803d;
            margin-bottom: 24px;
            text-align: left;
        }

        .btn-update-pwd {
            width: 100%;
            background-color: #16a34a;
            color: #ffffff;
            font-weight: 700;
            font-size: 14.5px;
            padding: 13px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(22, 163, 74, 0.25);
            transition: all 0.2s;
        }

        .btn-update-pwd:hover {
            background-color: #15803d;
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="rp-wrapper">
        <div class="rp-card">
            <img src="Images/lock-icon.svg" alt="Lock Shield" class="rp-lock-img" />
            <h2>Create New Password</h2>
            <p class="sub">For your security, please create a new password to continue to your account.</p>

            <!-- New Password with .NET Validators -->
            <div class="rp-field-wrap">
                <label for="<%= txtNewPassword.ClientID %>">New Password *</label>
                <div class="rp-input-box">
                    <i class="fa-solid fa-lock"></i>
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" placeholder="Enter your new password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" 
                    ControlToValidate="txtNewPassword" 
                    ErrorMessage="New Password is required" 
                    CssClass="text-danger" 
                    Display="Dynamic" 
                    ValidationGroup="vgReset">
                </asp:RequiredFieldValidator>
            </div>

            <!-- Confirm Password with .NET CompareValidator -->
            <div class="rp-field-wrap">
                <label for="<%= txtConfirmNewPassword.ClientID %>">Confirm Password *</label>
                <div class="rp-input-box">
                    <i class="fa-solid fa-lock"></i>
                    <asp:TextBox ID="txtConfirmNewPassword" runat="server" TextMode="Password" placeholder="Confirm your new password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvConfirmNewPassword" runat="server" 
                    ControlToValidate="txtConfirmNewPassword" 
                    ErrorMessage="Please confirm your new password" 
                    CssClass="text-danger" 
                    Display="Dynamic" 
                    ValidationGroup="vgReset">
                </asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvNewPassword" runat="server" 
                    ControlToValidate="txtConfirmNewPassword" 
                    ControlToCompare="txtNewPassword" 
                    ErrorMessage="Passwords do not match" 
                    CssClass="text-danger" 
                    Display="Dynamic" 
                    ValidationGroup="vgReset">
                </asp:CompareValidator>
            </div>

            <div class="rp-security-hint">
                <i class="fa-solid fa-circle-check" style="color:#16a34a; font-size:16px;"></i>
                <span>Make sure it's stronger and keep it confidential.</span>
            </div>

            <asp:Button ID="btnUpdatePassword" runat="server" 
                Text="Update Password" 
                CssClass="btn-update-pwd" 
                ValidationGroup="vgReset" 
                OnClick="BtnUpdatePassword_Click" />
        </div>
    </div>
</asp:Content>
