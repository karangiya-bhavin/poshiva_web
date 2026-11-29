<%@ Page Title="My Account & Organization Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="UserProfile" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .profile-page-wrap {
            max-width: 1200px;
            margin: 0 auto;
            padding: 36px 24px 70px;
        }

        .profile-header-banner {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%);
            border-radius: 20px;
            padding: 36px 40px;
            color: #ffffff;
            margin-bottom: 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 24px;
        }

        .p-user-meta {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .p-avatar-img {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            border: 3px solid rgba(255, 255, 255, 0.4);
            object-fit: cover;
        }

        .p-user-name {
            font-size: 24px;
            font-weight: 800;
            color: #ffffff;
            margin-bottom: 4px;
        }

        .p-user-sub {
            font-size: 14px;
            color: #d1fae5;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .role-pill-badge {
            background: #ffffff;
            color: #064e3b;
            font-size: 11.5px;
            font-weight: 800;
            padding: 3px 10px;
            border-radius: 9999px;
            text-transform: uppercase;
        }

        .profile-tabs-strip {
            display: flex;
            gap: 12px;
            border-bottom: 1.5px solid #e2e8f0;
            margin-bottom: 32px;
        }

        .p-tab-btn {
            background: none;
            border: none;
            padding: 12px 20px;
            font-size: 14.5px;
            font-weight: 600;
            color: #64748b;
            cursor: pointer;
            border-bottom: 2.5px solid transparent;
            margin-bottom: -2px;
            transition: all 0.2s;
        }

        .p-tab-btn.active {
            color: #047857;
            border-bottom-color: #10b981;
            font-weight: 700;
        }

        .profile-content-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 36px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            margin-bottom: 32px;
        }

        .f-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group-p {
            margin-bottom: 20px;
        }

        .lbl-pro {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
        }

        .in-pro {
            width: 100%;
            padding: 12px 16px;
            border: 1.5px solid #cbd5e1;
            border-radius: 10px;
            font-size: 14px;
            color: #1e293b;
            background: #ffffff;
            box-sizing: border-box;
        }

        .in-pro:focus {
            outline: none;
            border-color: #10b981;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.12);
        }

        .btn-save-pro {
            background: #047857;
            color: #ffffff;
            border: none;
            padding: 12px 28px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 14.5px;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn-save-pro:hover {
            background: #064e3b;
        }

        /* Certificate Box */
        .tax-cert-card {
            background: #f8fafc;
            border: 1.5px dashed #cbd5e1;
            border-radius: 16px;
            padding: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }

        .cert-info h4 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .cert-info p {
            font-size: 13px;
            color: #64748b;
            margin: 0;
        }

        .btn-cert-download {
            background: #ffffff;
            border: 1.5px solid #cbd5e1;
            color: #047857;
            padding: 10px 18px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-cert-download:hover {
            border-color: #10b981;
            background: #ecfdf5;
        }

        @media (max-width: 768px) {
            .f-grid-2 { grid-template-columns: 1fr; }
            .tax-cert-card { flex-direction: column; gap: 16px; align-items: flex-start; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="profile-page-wrap">
        <!-- Profile Banner -->
        <div class="profile-header-banner">
            <div class="p-user-meta">
                <img src="Images/user-avatar.jpg" alt="User Profile" class="p-avatar-img" />
                <div>
                    <div class="p-user-name">Rohit Sharma</div>
                    <div class="p-user-sub">
                        <span>Grand Palace Banquet Hall</span> &bull; 
                        <span class="role-pill-badge">Accredited Donor</span>
                    </div>
                </div>
            </div>
            <div>
                <span style="font-size:13px; color:#a7f3d0;"><i class="fa-solid fa-shield-check"></i> FSSAI Hygiene Certified</span>
            </div>
        </div>

        <!-- Tab Controls -->
        <div class="profile-tabs-strip">
            <button type="button" class="p-tab-btn active" onclick="switchProfileTab('details', event)"><i class="fa-regular fa-user"></i> Profile Details</button>
            <button type="button" class="p-tab-btn" onclick="switchProfileTab('security', event)"><i class="fa-solid fa-lock"></i> Security & Password</button>
            <button type="button" class="p-tab-btn" onclick="switchProfileTab('tax', event)"><i class="fa-solid fa-file-invoice-dollar"></i> 80G Tax Certificates</button>
        </div>

        <!-- Section 1: Profile Details -->
        <div id="p-tab-details" class="profile-content-card tab-content-area">
            <h3 style="font-size:18px; margin-bottom:20px; color:#0f172a;">Personal & Organization Information</h3>
            
            <div class="f-grid-2">
                <div class="form-group-p">
                    <label class="lbl-pro">Contact Person Name *</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="in-pro" Text="Rohit Sharma"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group-p">
                    <label class="lbl-pro">Organization / Company Name</label>
                    <asp:TextBox ID="txtOrg" runat="server" CssClass="in-pro" Text="Grand Palace Banquet Hall"></asp:TextBox>
                </div>
            </div>

            <div class="f-grid-2">
                <div class="form-group-p">
                    <label class="lbl-pro">Registered Email Address *</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="in-pro" Text="demo@poshiva.org" TextMode="Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group-p">
                    <label class="lbl-pro">Mobile Number *</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="in-pro" Text="+91 98765 43210"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>

            <div class="form-group-p">
                <label class="lbl-pro">Default Pickup Street Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="in-pro" Text="Plot 45, SG Highway, Bodakdev, Ahmedabad, Gujarat - 380054"></asp:TextBox>
            </div>

            <asp:Button ID="btnSaveProfile" runat="server" Text="Save Profile Changes" CssClass="btn-save-pro" OnClick="BtnSaveProfile_Click" />
        </div>

        <!-- Section 2: Security & Password -->
        <div id="p-tab-security" class="profile-content-card tab-content-area" style="display:none;">
            <h3 style="font-size:18px; margin-bottom:20px; color:#0f172a;">Change Account Password</h3>

            <div class="form-group-p" style="max-width:480px;">
                <label class="lbl-pro">Current Password *</label>
                <asp:TextBox ID="txtCurrentPass" runat="server" CssClass="in-pro" TextMode="Password"></asp:TextBox>
            </div>

            <div class="form-group-p" style="max-width:480px;">
                <label class="lbl-pro">New Password *</label>
                <asp:TextBox ID="txtNewPass" runat="server" CssClass="in-pro" TextMode="Password"></asp:TextBox>
            </div>

            <div class="form-group-p" style="max-width:480px;">
                <label class="lbl-pro">Confirm New Password *</label>
                <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="in-pro" TextMode="Password"></asp:TextBox>
                <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPass" ControlToCompare="txtNewPass" ErrorMessage="Passwords must match exactly" CssClass="text-danger" Display="Dynamic"></asp:CompareValidator>
            </div>

            <asp:Button ID="btnUpdatePass" runat="server" Text="Update Security Password" CssClass="btn-save-pro" OnClick="BtnUpdatePass_Click" />
        </div>

        <!-- Section 3: 80G Tax Certificates -->
        <div id="p-tab-tax" class="profile-content-card tab-content-area" style="display:none;">
            <h3 style="font-size:18px; margin-bottom:12px; color:#0f172a;">Govt 80G / 12A Tax Exemption Certificates</h3>
            <p style="color:#64748b; font-size:14px; margin-bottom:24px;">All corporate and individual surplus food donations are eligible for 100% tax deductions under Income Tax Section 80G.</p>

            <div class="tax-cert-card">
                <div class="cert-info">
                    <h4>Annual Food Rescue Tax Exemption Certificate - FY 2025-26</h4>
                    <p>Total Surplus Value Donated: ₹3,45,000 &bull; Issued by Poshiva Trust &bull; Ref: 80G-AHM-2025-9981</p>
                </div>
                <button type="button" class="btn-cert-download" onclick="window.showToast('Certificate Downloaded', 'Your 80G Tax Exemption PDF has been generated.', 'success')">
                    <i class="fa-solid fa-file-pdf"></i> Download PDF
                </button>
            </div>

            <div class="tax-cert-card">
                <div class="cert-info">
                    <h4>Individual Food Rescue Receipt #PSH-8821</h4>
                    <p>Donation of 120 Cooked Servings &bull; Date: October 12, 2026 &bull; Verified Receiver: Swastik Foundation</p>
                </div>
                <button type="button" class="btn-cert-download" onclick="window.showToast('Receipt Downloaded', 'Donation verification receipt downloaded.', 'success')">
                    <i class="fa-solid fa-download"></i> Download Receipt
                </button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        // @ts-ignore Inline ASPX event handlers are JavaScript entry points.
        function switchProfileTab(tabId, e) {
            var btns = document.querySelectorAll('.p-tab-btn');
            btns.forEach(function (b) {
                if (b instanceof HTMLElement) b.classList.remove('active');
            });
            if (e && e.target instanceof HTMLElement) e.target.classList.add('active');

            var areas = document.querySelectorAll('.tab-content-area');
            areas.forEach(function (a) {
                if (a instanceof HTMLElement) a.style.display = 'none';
            });

            var target = document.getElementById('p-tab-' + tabId);
            if (target) target.style.display = 'block';
        }
    </script>
</asp:Content>
