<%@ Page Title="OTP Verified" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="OTPVerified.aspx.cs" Inherits="OTPVerified" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for OTP Verified Page itself -->
    <style type="text/css">
        .ov-wrapper {
            min-height: 80vh;
            background: url('Images/nature-bg.jpg') no-repeat center center;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 50px 20px;
            position: relative;
        }

        .ov-wrapper::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(255, 255, 255, 0.75);
            backdrop-filter: blur(4px);
        }

        .ov-card {
            position: relative;
            z-index: 2;
            max-width: 440px;
            width: 100%;
            background: #ffffff;
            border-radius: 24px;
            padding: 44px 36px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(22, 163, 74, 0.2);
            text-align: center;
        }

        .ov-check-img {
            width: 110px;
            height: 110px;
            margin: 0 auto 20px;
            display: block;
        }

        .ov-card h2 {
            font-size: 24px;
            color: #14532d;
            margin-bottom: 10px;
            font-weight: 800;
        }

        .ov-card p.sub {
            font-size: 14px;
            color: #4b5563;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        .btn-ov-action {
            width: 100%;
            background-color: #16a34a;
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 13px;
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

        .btn-ov-action:hover {
            background-color: #15803d;
            transform: translateY(-2px);
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ov-wrapper">
        <div class="ov-card">
            <img src="Images/check-success.svg" alt="Verified Success" class="ov-check-img" />
            <h2>OTP Verified Successfully!</h2>
            <p class="sub">
                <asp:Label ID="lblMessage" runat="server" Text="Your email has been verified successfully. You can now access your account."></asp:Label>
            </p>

            <asp:Button ID="btnAction" runat="server" Text="Go To Login &rarr;" CssClass="btn-ov-action" />
        </div>
    </div>
</asp:Content>
