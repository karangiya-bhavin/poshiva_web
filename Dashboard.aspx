<%@ Page Title="Donor Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="Dashboard" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Dashboard Page itself -->
    <style type="text/css">
        .dash-container-pro {
            max-width: 1400px;
            margin: 28px auto 70px;
            padding: 0 24px;
        }

        .dash-fullwidth-wrap {
            width: 100%;
        }

        /* Topbar */
        .dash-topbar-pro {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 16px 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
            flex-wrap: wrap;
            gap: 16px;
        }

        .dash-greet h2 {
            font-size: 22px;
            color: #064e3b;
            margin-bottom: 2px;
            font-weight: 800;
        }

        .dash-greet p {
            font-size: 13px;
            color: #64748b;
        }

        .dash-controls-right {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .search-shell-dash {
            display: flex;
            align-items: center;
            gap: 10px;
            background: #f8fafc;
            border: 1px solid #cbd5e1;
            padding: 8px 16px;
            border-radius: 12px;
            width: 220px;
        }

        .search-shell-dash input {
            border: none;
            background: transparent;
            outline: none;
            font-size: 13px;
            width: 100%;
        }

        .notif-bell-icon {
            position: relative;
            width: 40px;
            height: 40px;
            border-radius: 12px;
            border: 1.5px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #475569;
            transition: all 0.2s;
        }

        .notif-bell-icon:hover {
            border-color: #10b981;
            color: #10b981;
        }

        .notif-badge-dot {
            position: absolute;
            top: 7px;
            right: 7px;
            width: 8px;
            height: 8px;
            background: #ef4444;
            border-radius: 50%;
        }

        /* Hero Card + Streak */
        .dash-banner-grid {
            display: grid;
            grid-template-columns: 1.7fr 1fr;
            gap: 24px;
            margin-bottom: 24px;
        }

        .dash-welcome-banner {
            background: linear-gradient(135deg, #064e3b 0%, #047857 50%, #059669 100%);
            border-radius: 24px;
            padding: 36px 32px;
            color: #ffffff;
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-shadow: 0 12px 28px -5px rgba(6, 78, 59, 0.25);
        }

        .dash-welcome-banner h3 {
            color: #ffffff;
            font-size: 24px;
            margin-bottom: 10px;
            font-weight: 800;
        }

        .dash-welcome-banner p {
            color: #d1fae5;
            font-size: 14px;
            max-width: 440px;
            margin-bottom: 24px;
            line-height: 1.5;
        }

        .btn-banner-opp {
            align-self: flex-start;
            background: #ffffff;
            color: #064e3b;
            font-weight: 700;
            font-size: 13px;
            padding: 9px 20px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-banner-opp:hover {
            background: #f0fdf4;
            transform: translateY(-2px);
        }

        /* Streak Card */
        .streak-card-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 28px 24px;
            text-align: center;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.03);
        }

        .streak-tag {
            font-size: 13px;
            color: #d97706;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-bottom: 6px;
        }

        .streak-count {
            font-size: 38px;
            font-weight: 800;
            color: #064e3b;
            line-height: 1;
            margin-bottom: 6px;
        }

        .streak-sub {
            font-size: 12.5px;
            color: #64748b;
            margin-bottom: 20px;
        }

        .streak-calendar-row {
            display: flex;
            justify-content: center;
            gap: 8px;
        }

        .s-day-cell {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 6px;
        }

        .s-icon-check {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            background: #10b981;
            color: #ffffff;
            box-shadow: 0 2px 6px rgba(16, 185, 129, 0.3);
        }

        .s-day-name {
            font-size: 11px;
            color: #64748b;
            font-weight: 700;
        }

        /* 4 Metrics */
        .dash-stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 24px;
        }

        .stat-widget {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 22px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            transition: all 0.2s;
        }

        .stat-widget:hover {
            border-color: #a7f3d0;
            box-shadow: 0 8px 18px rgba(16, 185, 129, 0.08);
        }

        .sw-icon {
            width: 50px;
            height: 50px;
            border-radius: 14px;
            background: #ecfdf5;
            color: #10b981;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            flex-shrink: 0;
        }

        .sw-val {
            font-size: 26px;
            font-weight: 800;
            color: #064e3b;
            line-height: 1.1;
        }

        .sw-lbl {
            font-size: 12px;
            color: #64748b;
            margin-top: 2px;
        }

        .sw-trend {
            font-size: 11px;
            color: #059669;
            font-weight: 700;
        }

        /* Recent Activity + Quick Actions */
        .dash-sections-2col {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 24px;
            margin-bottom: 24px;
        }

        .activity-card-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 28px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.03);
        }

        .act-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f1f5f9;
        }

        .act-header h4 {
            font-size: 17px;
            color: #0f172a;
        }

        .donation-row-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 14px 0;
            border-bottom: 1px solid #f1f5f9;
        }

        .donation-row-item:last-child {
            border-bottom: none;
        }

        .d-row-left {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .d-row-img {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            object-fit: cover;
        }

        .d-row-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #0f172a;
        }

        .d-row-sub {
            font-size: 12px;
            color: #64748b;
        }

        .badge-verified-pill {
            background: #d1fae5;
            color: #065f46;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 6px;
        }

        /* Quick Action Grid */
        .qa-grid-pro {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-top: 18px;
        }

        .qa-tile {
            background: #f8fafc;
            border: 1.5px solid #e2e8f0;
            border-radius: 14px;
            padding: 16px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
        }

        .qa-tile:hover {
            border-color: #10b981;
            background: #ecfdf5;
            transform: translateY(-2px);
        }

        .qa-tile i {
            font-size: 22px;
            color: #10b981;
            margin-bottom: 8px;
            display: block;
        }

        .qa-tile span {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
        }

        @media (max-width: 992px) {
            .dash-layout-pro { grid-template-columns: 1fr; }
            .dash-banner-grid { grid-template-columns: 1fr; }
            .dash-stats-grid { grid-template-columns: 1fr 1fr; }
            .dash-sections-2col { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-container-pro">
        <div class="dash-fullwidth-wrap">
            <!-- Topbar -->
            <div class="dash-topbar-pro">
                    <div class="dash-greet">
                        <h2>Welcome back, <asp:Label ID="lblUserName" runat="server" Text="Food Hero"></asp:Label></h2>
                        <p>Thank you for championing zero waste in our community.</p>
                    </div>

                    <div class="dash-controls-right">
                        <div class="search-shell-dash" style="width:260px;">
                            <i class="fa-solid fa-magnifying-glass" style="color:#94a3b8;"></i>
                            <asp:TextBox ID="txtDashSearch" runat="server" placeholder="Search my donations..." style="border:none; background:transparent; outline:none; font-size:13px; width:100%;"></asp:TextBox>
                            <asp:LinkButton ID="btnDashSearch" runat="server" OnClick="btnDashSearch_Click" style="color:#047857; font-size:12px; font-weight:700;">Go</asp:LinkButton>
                        </div>

                        <a href="Notifications.aspx" class="notif-bell-icon" title="View Notifications">
                            <i class="fa-regular fa-bell"></i>
                            <asp:Panel ID="pnlNotifDot" runat="server" CssClass="notif-badge-dot" Visible="false"></asp:Panel>
                        </a>

                        <a href="DonateFood.aspx" class="btn-header-cta" style="padding:9px 18px;">
                            <i class="fa-solid fa-plus"></i> New Donation
                        </a>
                    </div>
                </div>

                <!-- Banner Grid -->
                <div class="dash-banner-grid">
                    <div class="dash-welcome-banner">
                        <div>
                            <h3>Every donation creates a ripple of hope.</h3>
                            <p>You have rescued <strong><asp:Literal ID="litBannerKg" runat="server" Text="0"></asp:Literal> kg</strong> of edible food and nourished <strong><asp:Literal ID="litBannerMeals" runat="server" Text="0"></asp:Literal></strong> people.</p>
                        </div>
                        <button type="button" class="btn-banner-opp" onclick="openCertificateModal()">
                            <i class="fa-solid fa-award"></i> View Food Hero Certificate &rarr;
                        </button>
                    </div>

                    <!-- Contribution Streak -->
                    <div class="streak-card-pro">
                        <div class="streak-tag">
                            <i class="fa-solid fa-fire"></i> Verified Impact
                        </div>
                        <div class="streak-count">Active</div>
                        <div class="streak-sub">Real-time community food rescue account</div>
                        <div class="streak-calendar-row">
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">M</span></div>
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">T</span></div>
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">W</span></div>
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">T</span></div>
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">F</span></div>
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">S</span></div>
                            <div class="s-day-cell"><div class="s-icon-check"><i class="fa-solid fa-check"></i></div><span class="s-day-name">S</span></div>
                        </div>
                    </div>
                </div>

                <!-- 4 Metrics -->
                <div class="dash-stats-grid">
                    <div class="stat-widget">
                        <div class="sw-icon"><i class="fa-solid fa-bowl-food"></i></div>
                        <div>
                            <div class="sw-val"><asp:Literal ID="litMealsShared" runat="server" Text="0"></asp:Literal></div>
                            <div class="sw-lbl">Meals Shared</div>
                            <div class="sw-trend"><asp:Literal ID="litTotalBatches" runat="server" Text="0 batches"></asp:Literal></div>
                        </div>
                    </div>

                    <div class="stat-widget">
                        <div class="sw-icon"><i class="fa-solid fa-people-roof"></i></div>
                        <div>
                            <div class="sw-val"><asp:Literal ID="litFamiliesHelped" runat="server" Text="0"></asp:Literal></div>
                            <div class="sw-lbl">Families Helped</div>
                            <div class="sw-trend"><asp:Literal ID="litActiveBatches" runat="server" Text="0 active"></asp:Literal></div>
                        </div>
                    </div>

                    <div class="stat-widget">
                        <div class="sw-icon"><i class="fa-solid fa-scale-balanced"></i></div>
                        <div>
                            <div class="sw-val"><asp:Literal ID="litFoodRescuedKg" runat="server" Text="0 kg"></asp:Literal></div>
                            <div class="sw-lbl">Food Rescued</div>
                            <div class="sw-trend">Verified Weight</div>
                        </div>
                    </div>

                    <div class="stat-widget">
                        <div class="sw-icon"><i class="fa-solid fa-leaf"></i></div>
                        <div>
                            <div class="sw-val"><asp:Literal ID="litCo2Saved" runat="server" Text="0 kg"></asp:Literal></div>
                            <div class="sw-lbl">CO2 Prevented</div>
                            <div class="sw-trend">Verified Audit</div>
                        </div>
                    </div>
                </div>

                <!-- Activity & Quick Actions -->
                <div class="dash-sections-2col">
                    <div class="activity-card-box">
                        <div class="act-header">
                            <h4>My Donations Ledger</h4>
                            <a href="Explore.aspx" style="font-size:13px; color:#10b981; font-weight:700;">Browse Live Feed &rarr;</a>
                        </div>

                        <asp:Repeater ID="rptUserDonations" runat="server">
                            <ItemTemplate>
                                <div class="donation-row-item">
                                    <div class="d-row-left">
                                        <div style="width:46px; height:46px; border-radius:12px; background:#ecfdf5; color:#047857; display:flex; align-items:center; justify-content:center; font-size:18px; flex-shrink:0;">
                                            <i class="fa-solid fa-box-open"></i>
                                        </div>
                                        <div>
                                            <div class="d-row-title">
                                                <a href='FoodDetails.aspx?id=<%# Eval("DonationId") %>' style="color:#0f172a; text-decoration:none;">
                                                    <%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %>
                                                </a>
                                            </div>
                                            <div class="d-row-sub">
                                                <%# Eval("QuantityKg") %> kg &bull; <%# Eval("ServingsEstimated") %> servings &bull; <%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %>
                                            </div>
                                        </div>
                                    </div>
                                    <div style="text-align:right;">
                                        <span class="badge-verified-pill" style='<%# GetStatusStyle(Convert.ToString(Eval("DonationStatus"))) %>'>
                                            <%# Server.HtmlEncode(Convert.ToString(Eval("DonationStatus"))) %>
                                        </span>
                                        <div style="font-size:11px; color:#94a3b8; margin-top:4px;">
                                            <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM yyyy") %>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlEmptyDash" runat="server" Visible="false" style="text-align:center; padding:28px 16px; color:#64748b;">
                            <p style="font-size:13.5px; margin-bottom:12px;">No donations found yet. Share your first surplus food batch!</p>
                            <a href="DonateFood.aspx" class="btn-header-cta" style="display:inline-flex;">+ Donate Surplus Food</a>
                        </asp:Panel>
                    </div>

                    <div class="activity-card-box">
                        <div class="act-header">
                            <h4>Rescue Coordination</h4>
                            <span style="font-size:12px; color:#10b981; font-weight:700;"><i class="fa-solid fa-truck-fast"></i> Network Active</span>
                        </div>

                        <div style="background:#ecfdf5; border:1px solid #a7f3d0; border-radius:16px; padding:18px; margin-bottom:20px;">
                            <div style="font-size:12px; font-weight:700; color:#047857; margin-bottom:4px;">24/7 Dispatch Ready</div>
                            <div style="font-size:16px; font-weight:800; color:#064e3b;">POSHIVA Verified NGO Fleet</div>
                            <div style="font-size:12.5px; color:#475569; margin: 6px 0 12px;"><i class="fa-solid fa-shield-halved" style="color:#10b981;"></i> FSSAI-certified insulated pickup vans</div>
                            <a href="DonateFood.aspx" class="btn-side-action" style="display:inline-block; text-align:center; text-decoration:none;">
                                Schedule a Pickup &rarr;
                            </a>
                        </div>

                        <h4 style="font-size:15px; color:#0f172a; margin-bottom:12px;">Quick Operations</h4>
                        <div class="qa-grid-pro">
                            <div class="qa-tile" onclick="location.href='DonateFood.aspx'">
                                <i class="fa-solid fa-plus-circle"></i>
                                <span>Add Food</span>
                            </div>
                            <div class="qa-tile" onclick="location.href='NGOs.aspx'">
                                <i class="fa-solid fa-building-ngo"></i>
                                <span>Find NGOs</span>
                            </div>
                            <div class="qa-tile" onclick="openCertificateModal()">
                                <i class="fa-solid fa-award"></i>
                                <span>Certificate</span>
                            </div>
                            <div class="qa-tile" onclick="shareImpactReferral()">
                                <i class="fa-solid fa-share-nodes"></i>
                                <span>Invite Donors</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    <!-- Interactive Certificate Modal -->
    <div class="modal-overlay" id="certificateModal">
        <div class="modal-content-card" style="max-width:560px;">
            <button type="button" class="modal-close-x" onclick="closeCertificateModal()">&times;</button>
            <div style="text-align:center; padding:10px 0;">
                <img src="Images/logo.svg" alt="Poshiva" style="height:44px; margin-bottom:12px;" />
                <div style="font-size:11px; text-transform:uppercase; letter-spacing:1.5px; color:#059669; font-weight:800;">Official Certificate of Recognition</div>
                <h3 style="font-size:24px; color:#064e3b; margin: 8px 0 16px;">Verified Community Food Hero</h3>

                <div style="background:#f8fafc; border:1px solid #e2e8f0; border-radius:16px; padding:20px; text-align:left; font-size:13.5px; color:#334155; line-height:1.6; margin-bottom:20px;">
                    This certificate is proudly awarded to <strong><asp:Literal ID="litCertName" runat="server"></asp:Literal></strong> for exemplary dedication to zero-waste humanitarian service, rescuing <strong><asp:Literal ID="litCertKg" runat="server"></asp:Literal></strong> of nutritious surplus food and preventing <strong><asp:Literal ID="litCertCo2" runat="server"></asp:Literal></strong> of greenhouse emissions.
                </div>

                <div style="display:flex; justify-content:space-between; align-items:center; font-size:12px; color:#64748b; padding:0 12px; margin-bottom:20px;">
                    <div>Date: <asp:Literal ID="litCertDate" runat="server"></asp:Literal></div>
                    <div>Certificate ID: <asp:Literal ID="litCertId" runat="server"></asp:Literal></div>
                </div>

                <button type="button" class="btn-header-cta" style="width:100%; justify-content:center; padding:12px;" onclick="downloadCert()">
                    <i class="fa-solid fa-print"></i> Print / Save Certificate as PDF
                </button>
            </div>
        </div>
    </div>

    <!-- Client-Side Scripts -->
    <script type="text/javascript">
        function openCertificateModal() {
            document.getElementById('certificateModal').classList.add('open');
        }

        function closeCertificateModal() {
            document.getElementById('certificateModal').classList.remove('open');
        }

        function downloadCert() {
            window.print();
        }

        function shareImpactReferral() {
            if (navigator.clipboard) {
                navigator.clipboard.writeText(window.location.origin + '/Register.aspx');
            }
            showToast('Referral Link Copied!', 'Share the registration link with caterers and restaurants to multiply food rescues.', 'success');
        }
    </script>
</asp:Content>
