<%@ Page Title="Password Updated" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="PasswordSuccess.aspx.cs" Inherits="PasswordSuccess" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Password Success Page itself -->
    <style type="text/css">
        .ps-wrapper {
            min-height: 80vh;
            background: url('Images/nature-bg.jpg') no-repeat center center;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 50px 20px;
            position: relative;
        }

        .ps-wrapper::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(255, 255, 255, 0.75);
            backdrop-filter: blur(4px);
        }

        .ps-card {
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

        .ps-check-img {
            width: 110px;
            height: 110px;
            margin: 0 auto 20px;
            display: block;
        }

        .ps-card h2 {
            font-size: 24px;
            color: #14532d;
            margin-bottom: 10px;
            font-weight: 800;
        }

        .ps-card p.sub {
            font-size: 14px;
            color: #4b5563;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        .btn-ps-action {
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

        .btn-ps-action:hover {
            background-color: #15803d;
            transform: translateY(-2px);
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ps-wrapper">
        <div class="ps-card">
            <img src="Images/check-success.svg" alt="Success Check" class="ps-check-img" />
            <h2>Password Updated Successfully!</h2>
            <p class="sub">Your password has been updated successfully. You can now login to your account with your new password.</p>

            <a href="Login.aspx" class="btn-ps-action">Go To Login &rarr;</a>
        </div>
    </div>
</asp:Content>
