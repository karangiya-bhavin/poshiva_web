<%@ Page Title="NGO Partner Onboarding" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="RegisterNGO.aspx.cs" Inherits="RegisterNGO" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .ngo-reg-wrap { max-width: 820px; margin: 36px auto 80px; padding: 0 20px; }
        .ngo-reg-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 36px 40px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.05);
        }
        .ngo-reg-head { margin-bottom: 26px; border-bottom: 1px solid #f1f5f9; padding-bottom: 18px; }
        .ngo-reg-head h1 { font-size: 28px; color: #064e3b; margin-bottom: 6px; }
        .ngo-reg-head p { font-size: 14px; color: #64748b; }
        .ngo-form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .ngo-field { margin-bottom: 16px; }
        .ngo-field label { display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 6px; }
        .ngo-field input, .ngo-field textarea {
            width: 100%; padding: 11px 14px; border: 1.5px solid #cbd5e1; border-radius: 10px;
            font-size: 14px; outline: none; transition: border-color 0.2s;
        }
        .ngo-field input:focus, .ngo-field textarea:focus { border-color: #10b981; }
        @media (max-width: 720px) { .ngo-form-grid { grid-template-columns: 1fr; } .ngo-reg-card { padding: 24px 20px; } }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ngo-reg-wrap">
        <a href="NGOs.aspx" style="display:inline-flex; align-items:center; gap:8px; color:#64748b; font-size:13.5px; font-weight:600; margin-bottom:18px;">
            <i class="fa-solid fa-arrow-left"></i> Back to NGO Directory
        </a>

        <div class="ngo-reg-card">
            <div class="ngo-reg-head">
                <span style="display:inline-block; background:#ecfdf5; color:#047857; font-size:11.5px; font-weight:700; padding:4px 12px; border-radius:9999px; margin-bottom:10px;">
                    <i class="fa-solid fa-building-ngo"></i> Section 8 / 12A / 80G Accreditation
                </span>
                <h1>Register Your NGO Partner</h1>
                <p>Join POSHIVA's verified non-profit network to claim surplus food batches and coordinate cold-chain pickups.</p>
            </div>

            <asp:Panel ID="pnlAlreadyNgo" runat="server" Visible="false"
                style="background:#ecfdf5; border:1px solid #a7f3d0; border-radius:16px; padding:24px; text-align:center;">
                <div style="width:52px; height:52px; border-radius:50%; background:#10b981; color:#fff; display:inline-flex; align-items:center; justify-content:center; font-size:22px; margin-bottom:12px;">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h3 style="color:#064e3b; margin-bottom:8px;"><asp:Literal ID="litExistingNgoName" runat="server"></asp:Literal></h3>
                <p style="font-size:13.5px; color:#334155; margin-bottom:14px;">
                    Registration No: <strong><asp:Literal ID="litExistingNgoReg" runat="server"></asp:Literal></strong> &bull;
                    Verification Status: <strong><asp:Literal ID="litExistingNgoStatus" runat="server"></asp:Literal></strong>
                </p>
                <div style="display:flex; justify-content:center; gap:12px; flex-wrap:wrap;">
                    <a href="Explore.aspx" class="btn-header-cta">Explore Surplus Food</a>
                    <a href="NGOs.aspx" class="btn-header-outline">View NGO Directory</a>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlNgoForm" runat="server">
                <div class="ngo-field">
                    <label>Organization Legal Name *</label>
                    <asp:TextBox ID="txtOrgName" runat="server" placeholder="e.g. Asha Children Welfare Trust"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvOrgName" runat="server" ControlToValidate="txtOrgName" ErrorMessage="Organization name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                </div>

                <div class="ngo-form-grid">
                    <div class="ngo-field">
                        <label>Govt / Trust Registration Number *</label>
                        <asp:TextBox ID="txtRegNumber" runat="server" placeholder="e.g. GJ-NGO-2024-8821"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRegNo" runat="server" ControlToValidate="txtRegNumber" ErrorMessage="Registration number is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                    </div>
                    <div class="ngo-field">
                        <label>80G / 12A Tax Exemption Number</label>
                        <asp:TextBox ID="txtTax80G" runat="server" placeholder="e.g. 80G-AHM-2024-1102"></asp:TextBox>
                    </div>
                </div>

                <div class="ngo-field">
                    <label for="<%= fuTaxExemptionDocument.ClientID %>">Tax exemption proof (optional)</label>
                    <asp:FileUpload ID="fuTaxExemptionDocument" runat="server" accept=".pdf,.jpg,.jpeg,.png" />
                    <small style="display:block; margin-top:6px; color:#64748b;">Upload a PDF, JPG, or PNG tax certificate, up to 5 MB.</small>
                </div>

                <div class="ngo-form-grid">
                    <div class="ngo-field">
                        <label>Official Email *</label>
                        <asp:TextBox ID="txtOfficialEmail" runat="server" TextMode="Email" placeholder="contact@ngo.org"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOffEmail" runat="server" ControlToValidate="txtOfficialEmail" ErrorMessage="Official email is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                    </div>
                    <div class="ngo-field">
                        <label>Official Phone *</label>
                        <asp:TextBox ID="txtOfficialPhone" runat="server" placeholder="+91 98765 43210"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOffPhone" runat="server" ControlToValidate="txtOfficialPhone" ErrorMessage="Official phone is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                    </div>
                </div>

                <div class="ngo-form-grid">
                    <div class="ngo-field">
                        <label>Daily Meal Distribution Capacity *</label>
                        <asp:TextBox ID="txtDailyCapacity" runat="server" TextMode="Number" Text="250"></asp:TextBox>
                    </div>
                    <div class="ngo-field">
                        <label>Pincode *</label>
                        <asp:TextBox ID="txtPincode" runat="server" placeholder="380001"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPin" runat="server" ControlToValidate="txtPincode" ErrorMessage="Pincode is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                    </div>
                </div>

                <div class="ngo-form-grid">
                    <div class="ngo-field">
                        <label>City *</label>
                        <asp:TextBox ID="txtCity" runat="server" placeholder="Ahmedabad"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                    </div>
                    <div class="ngo-field">
                        <label>State *</label>
                        <asp:TextBox ID="txtState" runat="server" placeholder="Gujarat"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" ErrorMessage="State is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                    </div>
                </div>

                <div class="ngo-field">
                    <label>Head Office / Kitchen Address *</label>
                    <asp:TextBox ID="txtHeadAddress" runat="server" TextMode="MultiLine" Rows="2" placeholder="Full street address"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAddr" runat="server" ControlToValidate="txtHeadAddress" ErrorMessage="Head office address is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgNgo" />
                </div>

                <asp:Label ID="lblNgoError" runat="server" CssClass="text-danger" Visible="false" style="margin-bottom:12px;" />

                <asp:Button ID="btnSubmitNgo" runat="server" Text="Submit NGO Accreditation Application" CssClass="btn-header-cta"
                    style="width:100%; justify-content:center; padding:14px; font-size:15px;" ValidationGroup="vgNgo" OnClick="BtnSubmitNgo_Click" />
            </asp:Panel>
        </div>
    </div>
</asp:Content>
