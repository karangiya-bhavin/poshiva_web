<%@ Page Title="Restaurant Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="RestaurantOnboarding.aspx.cs" Inherits="RestaurantOnboarding" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .restaurant-onboarding { max-width: 760px; margin: 40px auto 80px; padding: 0 20px; }
        .restaurant-onboarding-card { padding: 34px; background: #fff; border: 1px solid #e2e8f0; border-radius: 22px; box-shadow: 0 10px 30px rgba(15, 23, 42, .06); }
        .restaurant-onboarding-card h1 { margin: 0 0 8px; color: #14532d; font-size: 28px; }
        .restaurant-onboarding-card > p { margin: 0 0 24px; color: #64748b; line-height: 1.6; }
        .restaurant-onboarding-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .restaurant-onboarding-field { margin-bottom: 16px; }
        .restaurant-onboarding-field label { display: block; margin-bottom: 6px; color: #334155; font-size: 13px; font-weight: 700; }
        .restaurant-onboarding-field input, .restaurant-onboarding-field textarea { box-sizing: border-box; width: 100%; padding: 12px 14px; border: 1.5px solid #cbd5e1; border-radius: 10px; font: inherit; }
        .restaurant-onboarding-field textarea { min-height: 94px; resize: vertical; }
        .restaurant-onboarding-submit { width: 100%; margin-top: 8px; padding: 14px; border: 0; border-radius: 10px; background: #16a34a; color: #fff; font-size: 15px; font-weight: 700; cursor: pointer; }
        @media (max-width: 620px) { .restaurant-onboarding-card { padding: 24px 18px; } .restaurant-onboarding-grid { grid-template-columns: 1fr; gap: 0; } }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="restaurant-onboarding">
        <div class="restaurant-onboarding-card">
            <h1>Restaurant details</h1>
            <p>Your account is registered. Complete your business and FSSAI details so an administrator can review your restaurant before you list food.</p>

            <asp:Label ID="lblOnboardingError" runat="server" CssClass="text-danger" Visible="false"></asp:Label>

            <div class="restaurant-onboarding-field">
                <label for="<%= txtRestaurantName.ClientID %>">Restaurant / Business Name *</label>
                <asp:TextBox ID="txtRestaurantName" runat="server" MaxLength="200" placeholder="Registered restaurant or food business name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvRestaurantName" runat="server" ControlToValidate="txtRestaurantName" ErrorMessage="Restaurant / business name is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="vgRestaurant"></asp:RequiredFieldValidator>
            </div>

            <div class="restaurant-onboarding-field">
                <label for="<%= txtFssaiLicense.ClientID %>">FSSAI License / Registration Number *</label>
                <asp:TextBox ID="txtFssaiLicense" runat="server" MaxLength="100" placeholder="Enter your FSSAI license number"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFssaiLicense" runat="server" ControlToValidate="txtFssaiLicense" ErrorMessage="FSSAI license number is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="vgRestaurant"></asp:RequiredFieldValidator>
            </div>

            <div class="restaurant-onboarding-grid">
                <div class="restaurant-onboarding-field">
                    <label for="<%= txtState.ClientID %>">State *</label>
                    <asp:TextBox ID="txtState" runat="server" placeholder="e.g. Gujarat"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" ErrorMessage="State is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="vgRestaurant"></asp:RequiredFieldValidator>
                </div>
                <div class="restaurant-onboarding-field">
                    <label for="<%= txtPincode.ClientID %>">Pincode *</label>
                    <asp:TextBox ID="txtPincode" runat="server" MaxLength="10" placeholder="e.g. 380001"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPincode" runat="server" ControlToValidate="txtPincode" ErrorMessage="Pincode is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="vgRestaurant"></asp:RequiredFieldValidator>
                </div>
            </div>

            <div class="restaurant-onboarding-field">
                <label for="<%= txtAddress.ClientID %>">Street Address *</label>
                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" placeholder="Enter your full restaurant address"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Street address is required." CssClass="text-danger" Display="Dynamic" ValidationGroup="vgRestaurant"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnSubmitRestaurant" runat="server" Text="Submit Details for FSSAI Review" CssClass="restaurant-onboarding-submit" ValidationGroup="vgRestaurant" OnClick="BtnSubmitRestaurant_Click" />
        </div>
    </div>
</asp:Content>
