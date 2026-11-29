<%@ Page Title="Food Rescue Listing Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="FoodDetails.aspx.cs" Inherits="FoodDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .detail-page-wrap {
            max-width: 1240px;
            margin: 0 auto;
            padding: 36px 24px 70px;
        }

        .back-nav-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #64748b;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 24px;
            text-decoration: none;
            transition: all 0.2s;
        }
        .back-nav-link:hover {
            color: #047857;
            transform: translateX(-3px);
        }

        .detail-layout-grid {
            display: grid;
            grid-template-columns: 1.3fr 1fr;
            gap: 36px;
        }

        /* Left Column: Visual & Description */
        .listing-photo-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
            margin-bottom: 28px;
        }

        .main-food-img {
            width: 100%;
            height: 380px;
            object-fit: cover;
            display: block;
        }

        .photo-overlay-chips {
            padding: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            border-bottom: 1px solid #f1f5f9;
        }

        .status-chip {
            padding: 6px 14px;
            border-radius: 9999px;
            font-size: 12.5px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .chip-available { background: #ecfdf5; color: #047857; border: 1px solid #a7f3d0; }
        .chip-veg { background: #f0fdf4; color: #15803d; border: 1px solid #bbf7d0; }
        .chip-temp { background: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; }

        .listing-desc-box {
            padding: 24px;
        }

        .listing-desc-box h2 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 12px;
        }

        .listing-desc-box p {
            font-size: 15px;
            color: #475569;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        /* Safety Checklist */
        .safety-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 20px;
            margin-top: 20px;
        }

        .safety-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #064e3b;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .check-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13.5px;
            color: #334155;
            margin-bottom: 8px;
        }

        .check-item i {
            color: #10b981;
            font-size: 14px;
        }

        /* Right Column: Timer, Actions & Donor */
        .action-sidebar-card {
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .countdown-card {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%);
            border-radius: 18px;
            padding: 28px;
            color: #ffffff;
            box-shadow: 0 10px 25px rgba(6, 78, 59, 0.2);
            text-align: center;
        }

        .cd-label {
            font-size: 12.5px;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #a7f3d0;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .cd-timer-digits {
            font-size: 34px;
            font-weight: 800;
            letter-spacing: 2px;
            font-family: monospace;
            color: #ffffff;
            margin-bottom: 8px;
        }

        .cd-sub {
            font-size: 13px;
            color: #d1fae5;
        }

        /* Quantity & Stats */
        .quick-facts-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 24px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .fact-mini-card {
            background: #f8fafc;
            border: 1px solid #f1f5f9;
            border-radius: 12px;
            padding: 14px;
        }

        .fact-val {
            font-size: 20px;
            font-weight: 800;
            color: #0f172a;
        }

        .fact-lbl {
            font-size: 12px;
            color: #64748b;
        }

        /* Donor Info */
        .donor-box-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 24px;
        }

        .donor-head {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 16px;
        }

        .donor-avatar-circle {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background: #ecfdf5;
            color: #047857;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .donor-name-text {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
        }

        .donor-badge-text {
            font-size: 12px;
            color: #059669;
            font-weight: 600;
        }

        .donor-loc-item {
            font-size: 13.5px;
            color: #475569;
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 10px;
        }

        .donor-loc-item i {
            color: #94a3b8;
            margin-top: 3px;
        }

        /* Claim Button */
        .btn-claim-primary {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-size: 16px;
            font-weight: 700;
            border: none;
            border-radius: 14px;
            cursor: pointer;
            box-shadow: 0 10px 24px rgba(16, 185, 129, 0.35);
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-claim-primary:hover {
            transform: translateY(-2px);
            background: linear-gradient(135deg, #34d399 0%, #047857 100%);
        }

        @media (max-width: 992px) {
            .detail-layout-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="detail-page-wrap">
        <a href="Explore.aspx" class="back-nav-link">
            <i class="fa-solid fa-arrow-left"></i> Back to Live Food Rescues Feed
        </a>

        <asp:HiddenField ID="hfDonationId" runat="server" />

        <asp:Panel ID="pnlNotFound" runat="server" Visible="false" style="background:#fff; border:1px solid #e2e8f0; border-radius:20px; padding:48px; text-align:center;">
            <h2 style="margin-bottom:8px;">No Food Listing Found</h2>
            <p style="color:#64748b; margin-bottom:18px;">This food rescue batch may have been removed or expired.</p>
            <a href="Explore.aspx" class="btn-header-cta">Browse Available Food</a>
        </asp:Panel>

        <asp:Panel ID="pnlDetailsContent" runat="server" CssClass="detail-layout-grid">
            <!-- Left Column: Details -->
            <div>
                <div class="listing-photo-card">
                    <asp:Image ID="imgFoodMain" runat="server" CssClass="main-food-img" ImageUrl="Images/food-meal.jpg" AlternateText="Surplus Meals" />
                    
                    <div class="photo-overlay-chips">
                        <span class="status-chip chip-available"><i class="fa-solid fa-circle-dot"></i> <asp:Literal ID="litStatusChip" runat="server" Text="Available"></asp:Literal></span>
                        <span class="status-chip chip-veg"><i class="fa-solid fa-leaf"></i> <asp:Literal ID="litDietaryChip" runat="server" Text="Vegetarian"></asp:Literal></span>
                        <span class="status-chip chip-temp"><i class="fa-solid fa-temperature-arrow-up"></i> <asp:Literal ID="litTempChip" runat="server" Text="Hot Insulated"></asp:Literal></span>
                    </div>

                    <div class="listing-desc-box">
                        <h2><asp:Literal ID="litTitle" runat="server"></asp:Literal></h2>
                        <p><asp:Literal ID="litDescription" runat="server"></asp:Literal></p>

                        <div class="safety-box">
                            <div class="safety-title">
                                <i class="fa-solid fa-shield-heart"></i> Poshiva Hygiene &amp; Handling Notes
                            </div>
                            <div class="check-item"><i class="fa-solid fa-circle-check"></i> <asp:Literal ID="litSpecialInstructions" runat="server"></asp:Literal></div>
                            <div class="check-item"><i class="fa-solid fa-circle-check"></i> Prepared: <asp:Literal ID="litPrepTime" runat="server"></asp:Literal></div>
                            <div class="check-item"><i class="fa-solid fa-circle-check"></i> Category: <asp:Literal ID="litCategoryName" runat="server"></asp:Literal></div>
                            <div class="check-item"><i class="fa-solid fa-circle-check"></i> Verified FSSAI-compliant rescue packaging</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column: Countdown, Stats, Actions -->
            <div class="action-sidebar-card">
                <!-- Countdown -->
                <div class="countdown-card">
                    <div class="cd-label">Safe Shelf-Life Window</div>
                    <div class="cd-timer-digits" id="liveTimer">--:--:--</div>
                    <div class="cd-sub"><asp:Literal ID="litExpirySub" runat="server"></asp:Literal></div>
                </div>

                <!-- Metrics -->
                <div class="quick-facts-box">
                    <div class="fact-mini-card">
                        <div class="fact-val"><asp:Literal ID="litServings" runat="server"></asp:Literal></div>
                        <div class="fact-lbl">Estimated Servings</div>
                    </div>
                    <div class="fact-mini-card">
                        <div class="fact-val"><asp:Literal ID="litQuantityKg" runat="server"></asp:Literal></div>
                        <div class="fact-lbl">Total Weight</div>
                    </div>
                </div>

                <!-- Donor Profile -->
                <div class="donor-box-card">
                    <div class="donor-head">
                        <div class="donor-avatar-circle"><i class="fa-solid fa-hotel"></i></div>
                        <div>
                            <div class="donor-name-text"><asp:Literal ID="litDonorName" runat="server"></asp:Literal></div>
                            <div class="donor-badge-text"><i class="fa-solid fa-circle-check"></i> Verified POSHIVA Donor</div>
                        </div>
                    </div>
                    <div class="donor-loc-item">
                        <i class="fa-solid fa-location-dot"></i>
                        <span><asp:Literal ID="litPickupAddress" runat="server"></asp:Literal></span>
                    </div>
                    <div class="donor-loc-item">
                        <i class="fa-solid fa-phone"></i>
                        <span><asp:Literal ID="litContactPhone" runat="server"></asp:Literal></span>
                    </div>
                </div>

                <!-- Claim Form -->
                <div style="background:#f8fafc; border:1px solid #e2e8f0; border-radius:14px; padding:16px; margin-bottom:16px; display:flex; flex-direction:column; gap:10px;">
                    <div>
                        <label style="font-size:12px; font-weight:700; color:#334155; display:block; margin-bottom:4px;">Beneficiary Group (Optional)</label>
                        <asp:TextBox ID="txtBeneficiaryGroup" runat="server" placeholder="e.g. Night Shelter / Community Kitchen"
                            style="width:100%; padding:9px 12px; border:1px solid #cbd5e1; border-radius:8px; font-size:13px;"></asp:TextBox>
                    </div>
                    <div>
                        <label style="font-size:12px; font-weight:700; color:#334155; display:block; margin-bottom:4px;">Pickup Notes (Optional)</label>
                        <asp:TextBox ID="txtClaimNotes" runat="server" placeholder="e.g. Arriving in 20 mins with insulated crates"
                            style="width:100%; padding:9px 12px; border:1px solid #cbd5e1; border-radius:8px; font-size:13px;"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnClaimFood" runat="server" Text="Claim Food for Rescue Pickup" CssClass="btn-claim-primary"
                    OnClick="btnClaimFood_Click" OnClientClick="return confirm('Confirm reserving this food batch for rescue pickup?');" />

                <asp:Panel ID="pnlAlreadyClaimed" runat="server" Visible="false"
                    style="background:#eff6ff; border:1px solid #bfdbfe; color:#1e40af; padding:14px; border-radius:12px; text-align:center; font-weight:700; font-size:13.5px;">
                    <i class="fa-solid fa-circle-info"></i> <asp:Literal ID="litClaimedStatusText" runat="server"></asp:Literal>
                </asp:Panel>
            </div>
        </asp:Panel>
    </div>

    <script type="text/javascript">
        (function () {
            var totalSecs = <%= RemainingSeconds %>;
            var el = document.getElementById('liveTimer');
            function renderTimer() {
                if (!el) return;
                if (totalSecs <= 0) {
                    el.innerText = '00:00:00';
                    return;
                }
                var hrs = Math.floor(totalSecs / 3600);
                var mins = Math.floor((totalSecs % 3600) / 60);
                var secs = totalSecs % 60;
                el.innerText =
                    (hrs < 10 ? '0' + hrs : hrs) + ':' +
                    (mins < 10 ? '0' + mins : mins) + ':' +
                    (secs < 10 ? '0' + secs : secs);
            }
            renderTimer();
            setInterval(function () {
                if (totalSecs > 0) totalSecs--;
                renderTimer();
            }, 1000);
        })();
    </script>
</asp:Content>
