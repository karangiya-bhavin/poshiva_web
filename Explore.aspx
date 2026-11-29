<%@ Page Title="Explore Donations" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Explore.aspx.cs" Inherits="Explore" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Explore Page itself -->
    <style type="text/css">
        .explore-page {
            max-width: 1240px;
            margin: 0 auto;
            padding: 36px 20px 80px;
        }

        /* Hero / Header search */
        .explore-hero-card {
            background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);
            border-radius: 24px;
            padding: 40px 48px;
            margin-bottom: 36px;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 10px 30px -5px rgba(16, 185, 129, 0.1);
        }

        .explore-hero-card h1 {
            font-size: 38px;
            color: #064e3b;
            margin-bottom: 8px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }

        .explore-hero-card p {
            color: #475569;
            font-size: 15.5px;
            margin-bottom: 26px;
        }

        .search-inputs-bar {
            display: flex;
            gap: 12px;
            background: #ffffff;
            padding: 8px;
            border-radius: 16px;
            box-shadow: 0 4px 18px rgba(15, 23, 42, 0.06);
            border: 1px solid #cbd5e1;
            flex-wrap: wrap;
        }

        .search-box-field {
            display: flex;
            align-items: center;
            gap: 12px;
            flex: 1.6;
            min-width: 220px;
            padding: 0 16px;
        }

        .search-box-field i {
            color: #94a3b8;
            font-size: 16px;
        }

        .search-box-field input {
            width: 100%;
            border: none;
            outline: none;
            font-size: 14.5px;
            color: #0f172a;
            background: transparent;
        }

        .location-box-field {
            display: flex;
            align-items: center;
            gap: 10px;
            flex: 1;
            min-width: 180px;
            border-left: 1.5px solid #e2e8f0;
            padding: 0 16px;
        }

        .location-box-field i {
            color: #10b981;
            font-size: 16px;
        }

        .location-box-field input {
            width: 100%;
            border: none;
            outline: none;
            font-size: 14px;
            color: #0f172a;
            background: transparent;
        }

        .btn-search-main {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-weight: 700;
            font-size: 14px;
            padding: 12px 30px;
            border-radius: 12px;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            transition: all 0.2s;
        }

        .btn-search-main:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
        }

        /* Category Chips Bar */
        .category-circles-row {
            display: flex;
            gap: 14px;
            margin-bottom: 36px;
            overflow-x: auto;
            padding-bottom: 8px;
        }

        .cat-chip {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            padding: 10px 18px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.2s;
            font-size: 13.5px;
            font-weight: 600;
            color: #475569;
        }

        .cat-chip i {
            color: #10b981;
            font-size: 15px;
        }

        .cat-chip.active, .cat-chip:hover {
            border-color: #10b981;
            background: #ecfdf5;
            color: #064e3b;
        }

        .cat-chip.active {
            background: #10b981;
            color: #ffffff;
        }

        .cat-chip.active i {
            color: #ffffff;
        }

        /* Main Grid */
        .explore-layout {
            display: grid;
            grid-template-columns: 2.7fr 1fr;
            gap: 36px;
        }

        .results-header-pro {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            padding-bottom: 12px;
            border-bottom: 1px solid #e2e8f0;
        }

        .results-header-pro h3 {
            font-size: 22px;
            color: #064e3b;
            font-weight: 800;
        }

        .results-count {
            font-size: 13.5px;
            color: #64748b;
            font-weight: 500;
        }

        /* Listing Cards */
        .donations-list-cards {
            display: flex;
            flex-direction: column;
            gap: 22px;
        }

        .donation-item-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 22px;
            display: grid;
            grid-template-columns: 190px 1fr auto;
            gap: 24px;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
            transition: all 0.25s ease;
        }

        .donation-item-pro:hover {
            border-color: #a7f3d0;
            box-shadow: 0 12px 28px -4px rgba(16, 185, 129, 0.12);
            transform: translateY(-2px);
        }

        .d-item-thumb {
            width: 190px;
            height: 135px;
            border-radius: 14px;
            object-fit: cover;
            display: block;
        }

        .d-item-content h4 {
            font-size: 19px;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .d-item-desc {
            font-size: 13.5px;
            color: #64748b;
            margin-bottom: 14px;
            line-height: 1.5;
        }

        .d-item-tags {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            font-size: 12.5px;
            color: #334155;
        }

        .d-tag-pill {
            background: #f1f5f9;
            padding: 4px 10px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-weight: 500;
        }

        .d-tag-pill i {
            color: #10b981;
        }

        .d-item-actions {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 12px;
        }

        .status-badge-live {
            background: #d1fae5;
            color: #065f46;
            font-size: 11.5px;
            font-weight: 700;
            padding: 4px 12px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-claim-action {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-weight: 700;
            font-size: 13.5px;
            padding: 10px 22px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(16, 185, 129, 0.25);
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-claim-action:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 14px rgba(16, 185, 129, 0.35);
        }

        /* Filter Sidebar */
        .filter-sidebar-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 28px 24px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
            height: fit-content;
        }

        .f-side-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f1f5f9;
        }

        .f-side-title h4 {
            font-size: 16px;
            color: #0f172a;
        }

        .btn-clear-filters {
            font-size: 12.5px;
            color: #10b981;
            font-weight: 700;
            cursor: pointer;
            background: none;
            border: none;
        }

        .f-group {
            margin-bottom: 22px;
        }

        .f-lbl {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
            margin-bottom: 8px;
        }

        .f-check-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .f-check-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13.5px;
            color: #475569;
            cursor: pointer;
        }

        .f-check-item input {
            accent-color: #10b981;
            width: 16px;
            height: 16px;
        }

        .btn-apply-pro {
            width: 100%;
            background: #064e3b;
            color: #ffffff;
            font-weight: 700;
            font-size: 14px;
            padding: 11px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-apply-pro:hover {
            background: #047857;
        }

        .btn-request-food-pill {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            background: #f8fafc;
            border: 1.5px dashed #cbd5e1;
            padding: 12px;
            border-radius: 12px;
            margin-top: 16px;
            color: #475569;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-request-food-pill:hover {
            border-color: #10b981;
            color: #047857;
            background: #ecfdf5;
        }

        /* Pagination */
        .pagination-bar-pro {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-top: 40px;
        }

        .p-btn-pro {
            width: 40px;
            height: 40px;
            border: 1.5px solid #e2e8f0;
            border-radius: 10px;
            background: #ffffff;
            color: #334155;
            font-weight: 700;
            font-size: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
        }

        .p-btn-pro.active, .p-btn-pro:hover {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
        }

        @media (max-width: 992px) {
            .explore-layout { grid-template-columns: 1fr; }
            .donation-item-pro { grid-template-columns: 1fr; }
            .d-item-thumb { width: 100%; height: 180px; }
            .d-item-actions { align-items: flex-start; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="explore-page">
        <!-- Hero Search -->
        <div class="explore-hero-card">
            <h1>Find Surplus Food. Share Hope. Create Impact.</h1>
            <p>Direct live listings from certified caterers, banquet kitchens, grocers, and individual donors.</p>

            <div class="search-inputs-bar">
                <div class="search-box-field">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by item (e.g. Rice, Dal, Apples, Bread)..."></asp:TextBox>
                </div>
                <div class="location-box-field">
                    <i class="fa-solid fa-location-dot"></i>
                    <asp:TextBox ID="txtLocation" runat="server" placeholder="City or Pincode (e.g. Ahmedabad)"></asp:TextBox>
                </div>
                <asp:Button ID="btnSearch" runat="server" Text="Search Donations" CssClass="btn-search-main" OnClick="btnSearch_Click" />
            </div>
        </div>

        <!-- Category Filter Chips -->
        <div class="category-circles-row">
            <div class="cat-chip active" onclick="filterByChip(this, 'all')"><i class="fa-solid fa-layer-group"></i> All Items</div>
            <div class="cat-chip" onclick="filterByChip(this, 'cooked')"><i class="fa-solid fa-bowl-rice"></i> Cooked Meals</div>
            <div class="cat-chip" onclick="filterByChip(this, 'produce')"><i class="fa-solid fa-apple-whole"></i> Fresh Produce</div>
            <div class="cat-chip" onclick="filterByChip(this, 'bakery')"><i class="fa-solid fa-bread-slice"></i> Bakery &amp; Breads</div>
            <div class="cat-chip" onclick="filterByChip(this, 'groceries')"><i class="fa-solid fa-wheat-awn"></i> Grocery Staples</div>
            <div class="cat-chip" onclick="filterByChip(this, 'dairy')"><i class="fa-solid fa-bottle-droplet"></i> Dairy &amp; Beverages</div>
        </div>

        <!-- Main Layout -->
        <div class="explore-layout">
            <div>
                <div class="results-header-pro">
                    <div>
                        <h3>Live Available Donations</h3>
                        <asp:Label ID="lblResultsCount" runat="server" CssClass="results-count" Text="Showing live community parcels"></asp:Label>
                    </div>
                    <div>
                        <a href="DonateFood.aspx" style="font-size:12.5px; color:#047857; font-weight:700; text-decoration:none; background:#ecfdf5; padding:7px 14px; border-radius:9999px; border:1px solid #a7f3d0;">
                            <i class="fa-solid fa-plus"></i> Post Surplus Food
                        </a>
                    </div>
                </div>

                <!-- Dynamic Database Listings -->
                <div class="donations-list-cards" id="donationsList">
                    <asp:Repeater ID="rptDonations" runat="server" OnItemCommand="rptDonations_ItemCommand">
                        <ItemTemplate>
                            <div class="donation-item-pro"
                                 data-category='<%# Eval("CategorySlug") %>'
                                 data-title='<%# Convert.ToString(Eval("Title")).ToLowerInvariant() %>'>
                                <img src='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("FoodImageUrl"))) ? "Images/food-meal.jpg" : Eval("FoodImageUrl") %>'
                                     alt='<%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %>'
                                     class="d-item-thumb" />
                                <div class="d-item-content">
                                    <h4><%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %></h4>
                                    <p class="d-item-desc"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                                    <div class="d-item-tags">
                                        <span class="d-tag-pill"><i class="fa-solid fa-users"></i> <%# Eval("ServingsEstimated") %> Servings (<%# Eval("QuantityKg") %> kg)</span>
                                        <span class="d-tag-pill"><i class="fa-regular fa-clock"></i> <%# FormatTimeRemaining(Eval("MinutesRemaining")) %></span>
                                        <span class="d-tag-pill"><i class="fa-solid fa-leaf"></i> <%# Server.HtmlEncode(Convert.ToString(Eval("DietaryType"))) %></span>
                                        <span class="d-tag-pill"><i class="fa-solid fa-circle-check"></i> <%# Server.HtmlEncode(Convert.ToString(Eval("DonorName"))) %></span>
                                        <span class="d-tag-pill"><i class="fa-solid fa-location-dot"></i> <%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %></span>
                                    </div>
                                </div>
                                <div class="d-item-actions">
                                    <span class="status-badge-live" style='<%# GetStatusBadgeCss(Convert.ToString(Eval("DonationStatus"))) %>'>
                                        <%# Server.HtmlEncode(Convert.ToString(Eval("DonationStatus"))) %>
                                    </span>
                                    <a href='FoodDetails.aspx?id=<%# Eval("DonationId") %>'
                                       style="font-size:12px; color:#047857; font-weight:700; text-decoration:none; padding:6px 12px; background:#ecfdf5; border-radius:8px; border:1px solid #d1fae5;">
                                        <i class="fa-solid fa-eye"></i> View Details &rarr;
                                    </a>
                                    <asp:LinkButton ID="btnClaim" runat="server"
                                        CommandName="ClaimDonation"
                                        CommandArgument='<%# Eval("DonationId") %>'
                                        Visible='<%# CanClaimFood && string.Equals(Convert.ToString(Eval("DonationStatus")), "Available", StringComparison.OrdinalIgnoreCase) %>'
                                        CssClass="btn-claim-action"
                                        OnClientClick="return confirm('Confirm reserving this surplus food batch for rescue pickup?');">
                                        <i class="fa-solid fa-hand-holding-heart"></i> Claim Food
                                    </asp:LinkButton>
                                    <asp:Panel ID="pnlNgoClaimNote" runat="server"
                                        Visible='<%# !CanClaimFood && string.Equals(Convert.ToString(Eval("DonationStatus")), "Available", StringComparison.OrdinalIgnoreCase) %>'
                                        style="font-size:12px; color:#64748b; padding:6px 0;">
                                        Available to verified NGO accounts.
                                    </asp:Panel>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="pnlEmptyExplore" runat="server" Visible="false"
                        style="background:#ffffff; border:1.5px dashed #cbd5e1; border-radius:20px; padding:48px 24px; text-align:center;">
                        <div style="width:56px; height:56px; border-radius:16px; background:#ecfdf5; color:#10b981; display:inline-flex; align-items:center; justify-content:center; font-size:24px; margin-bottom:14px;">
                            <i class="fa-solid fa-bowl-food"></i>
                        </div>
                        <h4 style="font-size:18px; color:#0f172a; margin-bottom:6px;">No matching food listings right now</h4>
                        <p style="font-size:13.5px; color:#64748b; margin-bottom:18px;">Try clearing your filters, switching status to "All Listings", or posting a Food Need Alert.</p>
                        <asp:Button ID="btnEmptyReset" runat="server" Text="Show All Active Listings" CssClass="btn-claim-action" OnClick="btnResetFilter_Click" />
                    </asp:Panel>
                </div>
            </div>

            <!-- Filter Sidebar -->
            <div class="filter-sidebar-pro">
                <div class="f-side-title">
                    <h4>Filter Donations</h4>
                    <asp:LinkButton ID="btnResetSidebar" runat="server" CssClass="btn-clear-filters" OnClick="btnResetFilter_Click">Reset</asp:LinkButton>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Dietary Preference</label>
                    <asp:DropDownList ID="ddlDietaryFilter" runat="server" style="width:100%; padding:10px 12px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px; outline:none; background:#fff;">
                        <asp:ListItem Value="All" Selected="True">All Dietary Types</asp:ListItem>
                        <asp:ListItem Value="Vegetarian">Vegetarian</asp:ListItem>
                        <asp:ListItem Value="Vegan">Vegan</asp:ListItem>
                        <asp:ListItem Value="Bakery">Bakery</asp:ListItem>
                        <asp:ListItem Value="RawProduces">Raw Produce</asp:ListItem>
                        <asp:ListItem Value="Non-Vegetarian">Non-Vegetarian</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Quick Keyword Filter</label>
                    <input type="text" id="sideKeyword" placeholder="Instant filter by food name..." onkeyup="filterLive()" style="width:100%; padding:10px 12px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px; outline:none;" />
                </div>

                <div class="f-group">
                    <label class="f-lbl">Food Classification</label>
                    <div class="f-check-list">
                        <label class="f-check-item"><input type="checkbox" id="chkCooked" checked="checked" onchange="filterLive()" /> Cooked Meals</label>
                        <label class="f-check-item"><input type="checkbox" id="chkProduce" checked="checked" onchange="filterLive()" /> Fresh Produce</label>
                        <label class="f-check-item"><input type="checkbox" id="chkBakery" checked="checked" onchange="filterLive()" /> Bakery &amp; Breads</label>
                        <label class="f-check-item"><input type="checkbox" id="chkGroceries" checked="checked" onchange="filterLive()" /> Packaged Groceries</label>
                        <label class="f-check-item"><input type="checkbox" id="chkDairy" checked="checked" onchange="filterLive()" /> Dairy &amp; Beverages</label>
                    </div>
                </div>

                <asp:Button ID="btnApplyFilter" runat="server" Text="Apply Server Filters" CssClass="btn-apply-pro" OnClick="btnApplyFilter_Click" />

                <button type="button" class="btn-request-food-pill" onclick="openRequestModal()">
                    <i class="fa-solid fa-bullhorn"></i> Can't find? Request Food
                </button>
            </div>
        </div>
    </div>

    <!-- Interactive Request Food Modal -->
    <div class="modal-overlay" id="requestFoodModal" role="dialog" aria-modal="true" aria-labelledby="requestModalTitle" onclick="if (event.target === this) closeRequestModal();">
        <div class="modal-content-card">
            <button type="button" class="modal-close-x" aria-label="Close food need alert dialog" onclick="closeRequestModal()">&times;</button>
            <div style="display:flex; align-items:center; gap:12px; margin-bottom:16px;">
                <div style="width:44px; height:44px; border-radius:12px; background:#ecfdf5; color:#10b981; display:flex; align-items:center; justify-content:center; font-size:20px;">
                    <i class="fa-solid fa-bullhorn" aria-hidden="true"></i>
                </div>
                <div>
                    <h3 id="requestModalTitle" style="font-size:20px; color:#064e3b;">Post a Food Need Alert</h3>
                    <p style="font-size:12.5px; color:#64748b;">Let registered food donors and caterers know what your shelter requires.</p>
                </div>
            </div>

            <div style="display:flex; flex-direction:column; gap:14px;">
                <div>
                    <label style="font-size:13px; font-weight:600; color:#334155; display:block; margin-bottom:4px;">Organization / Shelter Name *</label>
                    <asp:TextBox ID="txtNeedOrg" runat="server" placeholder="e.g. Asha Children Home" style="width:100%; padding:10px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px; outline:none;"></asp:TextBox>
                </div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px;">
                    <div>
                        <label style="font-size:13px; font-weight:600; color:#334155; display:block; margin-bottom:4px;">Meals Needed *</label>
                        <asp:TextBox ID="txtNeedCount" runat="server" TextMode="Number" placeholder="e.g. 80" style="width:100%; padding:10px 12px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px; outline:none;"></asp:TextBox>
                    </div>
                    <div>
                        <label style="font-size:13px; font-weight:600; color:#334155; display:block; margin-bottom:4px;">Date Required *</label>
                        <asp:TextBox ID="txtNeedDate" runat="server" Text="Today by 7:00 PM" style="width:100%; padding:10px 12px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px; outline:none;"></asp:TextBox>
                    </div>
                </div>
                <div>
                    <label style="font-size:13px; font-weight:600; color:#334155; display:block; margin-bottom:4px;">Delivery Address *</label>
                    <asp:TextBox ID="txtNeedAddr" runat="server" placeholder="Street, Area, City" style="width:100%; padding:10px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px; outline:none;"></asp:TextBox>
                </div>
                <asp:Button ID="btnSubmitNeed" runat="server" Text="Broadcast Need to Donors" CssClass="btn-header-cta"
                    style="width:100%; justify-content:center; padding:12px;" OnClick="btnSubmitNeed_Click" />
            </div>
        </div>
    </div>

    <!-- Client-Side Live Filter & Modal Scripts -->
    <script type="text/javascript">
        function filterByChip(chip, cat) {
            document.querySelectorAll('.cat-chip').forEach(function(c) { c.classList.remove('active'); });
            chip.classList.add('active');

            var items = document.querySelectorAll('.donation-item-pro');
            var matched = 0;
            items.forEach(function(el) {
                var elCat = el.getAttribute('data-category');
                if (cat === 'all' || elCat === cat) {
                    el.style.display = 'grid';
                    matched++;
                } else {
                    el.style.display = 'none';
                }
            });
            showToast('Filter Applied', 'Showing ' + matched + ' matching parcels.', 'info');
        }

        function filterLive() {
            var kw = document.getElementById('sideKeyword').value.toLowerCase().trim();
            var allowCooked = document.getElementById('chkCooked').checked;
            var allowProduce = document.getElementById('chkProduce').checked;
            var allowBakery = document.getElementById('chkBakery').checked;
            var allowGroceries = document.getElementById('chkGroceries').checked;
            var allowDairy = document.getElementById('chkDairy').checked;

            var items = document.querySelectorAll('.donation-item-pro');
            items.forEach(function(el) {
                var cat = el.getAttribute('data-category');
                var title = el.getAttribute('data-title') || '';

                var catAllowed = (cat === 'cooked' && allowCooked) ||
                                 (cat === 'produce' && allowProduce) ||
                                 (cat === 'bakery' && allowBakery) ||
                                 (cat === 'groceries' && allowGroceries) ||
                                 (cat === 'dairy' && allowDairy);

                var kwMatched = !kw || title.indexOf(kw) !== -1;

                el.style.display = (catAllowed && kwMatched) ? 'grid' : 'none';
            });
        }

        function openRequestModal() {
            document.getElementById('requestFoodModal').classList.add('open');
        }

        function closeRequestModal() {
            document.getElementById('requestFoodModal').classList.remove('open');
        }
    </script>
</asp:Content>
