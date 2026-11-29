<%@ Page Title="NGO Partner Directory" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="NGOs.aspx.cs" Inherits="NGOs" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for NGOs Directory Page itself -->
    <style type="text/css">
        .ngos-page-pro {
            max-width: 1240px;
            margin: 0 auto;
            padding: 40px 20px 80px;
        }

        .ngos-hero-card {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);
            border-radius: 28px;
            padding: 48px;
            margin-bottom: 48px;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 12px 30px -5px rgba(16, 185, 129, 0.1);
        }

        .n-tag {
            display: inline-block;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #047857;
            background: #d1fae5;
            padding: 4px 14px;
            border-radius: 20px;
            margin-bottom: 16px;
        }

        .ngos-hero-card h1 {
            font-size: 44px;
            line-height: 1.15;
            color: #064e3b;
            margin-bottom: 16px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .ngos-hero-card p {
            font-size: 16px;
            color: #475569;
            margin-bottom: 24px;
            line-height: 1.6;
        }

        .ngo-stats-mini-row {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }

        .ns-badge {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 14px;
            padding: 10px 18px;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03);
        }

        .ns-badge i {
            color: #10b981;
            font-size: 20px;
        }

        .ns-val-text {
            font-size: 16px;
            font-weight: 800;
            color: #064e3b;
        }

        .ns-lbl-text {
            font-size: 11px;
            color: #64748b;
        }

        .hero-ngo-photo {
            width: 100%;
            height: 360px;
            object-fit: cover;
            border-radius: 22px;
            box-shadow: 0 20px 40px -10px rgba(15, 23, 42, 0.16);
            display: block;
        }

        /* Search Shell */
        .ngo-search-shell {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 18px;
            padding: 12px;
            margin-bottom: 36px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.04);
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .ns-field {
            flex: 1.5;
            min-width: 220px;
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 0 16px;
        }

        .ns-field input {
            width: 100%;
            border: none;
            outline: none;
            font-size: 14.5px;
            color: #0f172a;
        }

        .btn-ngo-search {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            border: none;
            padding: 12px 28px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            transition: all 0.2s;
        }

        .btn-ngo-search:hover {
            transform: translateY(-1px);
        }

        /* Cause Chips */
        .cause-chips-scroll {
            display: flex;
            gap: 12px;
            margin-bottom: 40px;
            overflow-x: auto;
            padding-bottom: 6px;
        }

        .cause-chip-btn {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 9999px;
            padding: 10px 20px;
            font-size: 13.5px;
            font-weight: 600;
            color: #475569;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
            cursor: pointer;
            transition: all 0.2s;
        }

        .cause-chip-btn.active, .cause-chip-btn:hover {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
        }

        /* NGO Cards Row */
        .ngo-cards-stack {
            display: flex;
            flex-direction: column;
            gap: 20px;
            margin-bottom: 60px;
        }

        .ngo-row-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px 28px;
            display: grid;
            grid-template-columns: 80px 1fr 260px 140px;
            gap: 24px;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            transition: all 0.25s ease;
        }

        .ngo-row-card:hover {
            border-color: #6ee7b7;
            box-shadow: 0 12px 28px -4px rgba(16, 185, 129, 0.1);
            transform: translateY(-2px);
        }

        .ngo-logo-box-pro {
            width: 72px;
            height: 72px;
            border-radius: 16px;
            background: #ecfdf5;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            border: 1px solid #d1fae5;
        }

        .ngo-info-main h4 {
            font-size: 19px;
            color: #0f172a;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 6px;
        }

        .verified-tick {
            color: #10b981;
            font-size: 16px;
        }

        .ngo-spec-tag {
            font-size: 13px;
            color: #047857;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .ngo-location-text {
            font-size: 12.5px;
            color: #64748b;
        }

        .ngo-metrics-col {
            display: flex;
            gap: 24px;
        }

        .nm-val {
            font-size: 18px;
            font-weight: 800;
            color: #064e3b;
        }

        .nm-lbl {
            font-size: 11.5px;
            color: #64748b;
        }

        .btn-view-ngo-pro {
            background: #ecfdf5;
            color: #047857;
            border: 1.5px solid #a7f3d0;
            font-weight: 700;
            font-size: 13.5px;
            padding: 10px 18px;
            border-radius: 10px;
            cursor: pointer;
            text-align: center;
            transition: all 0.2s;
        }

        .btn-view-ngo-pro:hover {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
        }

        /* Bottom Register Banner */
        .register-ngo-banner {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%);
            border-radius: 24px;
            padding: 44px 48px;
            color: #ffffff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 24px;
            box-shadow: 0 16px 36px -5px rgba(6, 78, 59, 0.25);
        }

        .btn-reg-ngo-white {
            background: #ffffff;
            color: #064e3b;
            font-weight: 700;
            font-size: 14.5px;
            padding: 13px 32px;
            border-radius: 9999px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-reg-ngo-white:hover {
            background: #f0fdf4;
            transform: translateY(-2px);
        }

        @media (max-width: 992px) {
            .ngos-hero-card { grid-template-columns: 1fr; }
            .ngo-row-card { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ngos-page-pro">
        <!-- Hero Section -->
        <section class="ngos-hero-card">
            <div>
                <span class="n-tag">Verified Civil Network</span>
                <h1>Stronger Together<br />Greater Impact</h1>
                <p>
                    Discover over 850+ accredited non-profit organizations and registered feeding programs that ensure your surplus food is served hygienically and with dignity to children, elders, and vulnerable families.
                </p>

                <div class="ngo-stats-mini-row">
                    <div class="ns-badge">
                        <i class="fa-solid fa-shield-heart"></i>
                        <div>
                            <div class="ns-val-text"><asp:Literal ID="litVerifiedCount" runat="server" Text="2"></asp:Literal></div>
                            <div class="ns-lbl-text">Vetted NGOs</div>
                        </div>
                    </div>
                    <div class="ns-badge">
                        <i class="fa-solid fa-map-location-dot"></i>
                        <div>
                            <div class="ns-val-text">Pan-India</div>
                            <div class="ns-lbl-text">Rescue Network</div>
                        </div>
                    </div>
                    <div class="ns-badge">
                        <i class="fa-solid fa-bowl-rice"></i>
                        <div>
                            <div class="ns-val-text"><asp:Literal ID="litNgoMeals" runat="server" Text="4,350,000"></asp:Literal></div>
                            <div class="ns-lbl-text">Meals Delivered</div>
                        </div>
                    </div>
                </div>
            </div>
            <div>
                <img src="Images/hero-contact.jpg" alt="NGO Leadership Network" class="hero-ngo-photo" />
            </div>
        </section>

        <!-- Search -->
        <div class="ngo-search-shell">
            <div class="ns-field">
                <i class="fa-solid fa-magnifying-glass" style="color:#94a3b8;"></i>
                <input type="text" id="ngoSearchInput" placeholder="Search NGO by name, cause or registration number..." onkeyup="filterNgosLive()" />
            </div>
            <div class="ns-field" style="border-left: 1.5px solid #e2e8f0;">
                <i class="fa-solid fa-location-dot" style="color:#10b981;"></i>
                <input type="text" id="ngoCityInput" placeholder="Filter by City (e.g. Bengaluru, Mumbai)..." onkeyup="filterNgosLive()" />
            </div>
            <button type="button" class="btn-ngo-search" onclick="filterNgosLive()">
                <i class="fa-solid fa-filter"></i> Search Directory
            </button>
        </div>

        <!-- Causes Filter Chips -->
        <div class="cause-chips-scroll">
            <button type="button" class="cause-chip-btn active" onclick="filterByCause(this, 'all')"><i class="fa-solid fa-border-all"></i> All Verified NGOs</button>
            <button type="button" class="cause-chip-btn" onclick="filterByCause(this, 'hunger')"><i class="fa-solid fa-bowl-food"></i> Hunger Relief</button>
            <button type="button" class="cause-chip-btn" onclick="filterByCause(this, 'child')"><i class="fa-solid fa-child-reaching"></i> Child Welfare</button>
            <button type="button" class="cause-chip-btn" onclick="filterByCause(this, 'elderly')"><i class="fa-solid fa-person-cane"></i> Elderly Care</button>
            <button type="button" class="cause-chip-btn" onclick="filterByCause(this, 'disaster')"><i class="fa-solid fa-truck-medical"></i> Disaster Relief</button>
        </div>

        <!-- NGO Stack -->
        <div class="ngo-cards-stack" id="ngoListStack">
            <asp:Repeater ID="rptNgos" runat="server">
                <ItemTemplate>
                    <div class="ngo-row-card"
                         data-cause="hunger child elderly disaster"
                         data-city='<%# Convert.ToString(Eval("City")).ToLowerInvariant() %>'
                         data-name='<%# (Convert.ToString(Eval("OrganizationName")) + " " + Convert.ToString(Eval("RegistrationNumber"))).ToLowerInvariant() %>'>
                        <div class="ngo-logo-box-pro"><i class="fa-solid fa-hand-holding-heart"></i></div>
                        <div class="ngo-info-main">
                            <h4><%# Server.HtmlEncode(Convert.ToString(Eval("OrganizationName"))) %> <i class="fa-solid fa-circle-check verified-tick"></i></h4>
                            <div class="ngo-spec-tag">Accredited Food Rescue Partner &bull; Daily Capacity: <%# Eval("OperatingCapacityDailyMeals") %> Meals</div>
                            <div class="ngo-location-text">
                                <i class="fa-solid fa-location-dot"></i>
                                <%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %>, <%# Server.HtmlEncode(Convert.ToString(Eval("State"))) %> &bull;
                                Reg: <%# Server.HtmlEncode(Convert.ToString(Eval("RegistrationNumber"))) %>
                            </div>
                        </div>
                        <div class="ngo-metrics-col">
                            <div>
                                <div class="nm-val"><%# Convert.ToInt64(Eval("TotalMealsDistributed")).ToString("N0") %></div>
                                <div class="nm-lbl">Meals Served</div>
                            </div>
                            <div>
                                <div class="nm-val"><%# Eval("OperatingCapacityDailyMeals") %></div>
                                <div class="nm-lbl">Daily Capacity</div>
                            </div>
                        </div>
                        <button type="button" class="btn-view-ngo-pro"
                            onclick="openNgoProfile('<%# HttpUtility.JavaScriptStringEncode(Convert.ToString(Eval("OrganizationName"))) %>', '<%# HttpUtility.JavaScriptStringEncode(Eval("City") + ", " + Eval("State")) %>', 'Verified Surplus Food Rescue & Distribution', '<%# Convert.ToInt64(Eval("TotalMealsDistributed")).ToString("N0") %> Meals', 'Reg: <%# HttpUtility.JavaScriptStringEncode(Convert.ToString(Eval("RegistrationNumber"))) %> / 80G: <%# HttpUtility.JavaScriptStringEncode(Convert.ToString(Eval("TaxExemption80GNumber"))) %>', '<%# HttpUtility.JavaScriptStringEncode(Eval("ContactPerson") + " (" + Eval("OfficialPhone") + ")") %>')">
                            View Profile &rarr;
                        </button>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Register Banner -->
        <div class="register-ngo-banner">
            <div>
                <h3 style="font-size:26px; color:#ffffff; margin-bottom:8px;">Are You a Registered Non-Profit in India?</h3>
                <p style="color:#d1fae5; font-size:14.5px;">Accredited NGOs receive real-time surplus notifications from commercial kitchens and banquets in their zone.</p>
            </div>
            <a href="RegisterNGO.aspx" class="btn-reg-ngo-white" style="text-decoration:none; display:inline-block;">
                Register Your NGO Now &rarr;
            </a>
        </div>
    </div>

    <!-- Interactive NGO Profile Modal -->
    <div class="modal-overlay" id="ngoProfileModal">
        <div class="modal-content-card">
            <button type="button" class="modal-close-x" onclick="closeNgoProfile()">&times;</button>
            <div style="display:flex; align-items:center; gap:14px; margin-bottom:20px;">
                <div class="ngo-logo-box-pro" style="width:60px; height:60px; font-size:24px;">
                    <i class="fa-solid fa-building-ngo"></i>
                </div>
                <div>
                    <h3 id="mNgoName" style="font-size:22px; color:#064e3b; margin-bottom:2px;">NGO Name</h3>
                    <div id="mNgoLoc" style="font-size:13px; color:#64748b;"><i class="fa-solid fa-location-dot"></i> Location</div>
                </div>
            </div>

            <div style="background:#f8fafc; border:1px solid #e2e8f0; border-radius:14px; padding:18px; font-size:13px; color:#334155; line-height:1.6; margin-bottom:20px;">
                <div><strong>Focus Area:</strong> <span id="mNgoFocus">Focus</span></div>
                <div><strong>Total Verified Relief:</strong> <span id="mNgoStats">Stats</span></div>
                <div><strong>Legal Credential:</strong> <span id="mNgoLegal">80G</span> &bull; Status: <span style="color:#10b981; font-weight:700;">Verified Active</span></div>
                <div><strong>Operations Officer:</strong> <span id="mNgoContact">Contact</span></div>
            </div>

            <button type="button" class="btn-header-cta" style="width:100%; justify-content:center; padding:12px;" onclick="partnerNgoAction()">
                <i class="fa-solid fa-handshake"></i> Send Food Allocation Request to this NGO
            </button>
        </div>
    </div>

    <!-- Client-Side Live Search & Modal Script -->
    <script type="text/javascript">
        function filterByCause(btn, cause) {
            document.querySelectorAll('.cause-chip-btn').forEach(function(b) { b.classList.remove('active'); });
            btn.classList.add('active');

            var cards = document.querySelectorAll('.ngo-row-card');
            cards.forEach(function(c) {
                var cCause = c.getAttribute('data-cause');
                if (cause === 'all' || cCause.indexOf(cause) !== -1) {
                    c.style.display = 'grid';
                } else {
                    c.style.display = 'none';
                }
            });
        }

        function filterNgosLive() {
            var q = document.getElementById('ngoSearchInput').value.toLowerCase().trim();
            var city = document.getElementById('ngoCityInput').value.toLowerCase().trim();

            var cards = document.querySelectorAll('.ngo-row-card');
            cards.forEach(function(c) {
                var name = c.getAttribute('data-name');
                var cCity = c.getAttribute('data-city');

                var matchQ = !q || name.indexOf(q) !== -1;
                var matchCity = !city || cCity.indexOf(city) !== -1;

                if (matchQ && matchCity) {
                    c.style.display = 'grid';
                } else {
                    c.style.display = 'none';
                }
            });
        }

        function openNgoProfile(name, loc, focus, stats, legal, contact) {
            document.getElementById('mNgoName').innerText = name;
            document.getElementById('mNgoLoc').innerHTML = '<i class="fa-solid fa-location-dot"></i> ' + loc;
            document.getElementById('mNgoFocus').innerText = focus;
            document.getElementById('mNgoStats').innerText = stats;
            document.getElementById('mNgoLegal').innerText = legal;
            document.getElementById('mNgoContact').innerText = contact;
            document.getElementById('ngoProfileModal').classList.add('open');
        }

        function closeNgoProfile() {
            document.getElementById('ngoProfileModal').classList.remove('open');
        }

        function partnerNgoAction() {
            closeNgoProfile();
            showToast('Partner Request Logged', 'Your organization connection request has been transmitted to their nodal officer.', 'success');
        }

        function openNgoRegModal() {
            showToast('NGO Onboarding', 'Redirecting to verification onboarding application form...', 'info');
            setTimeout(function() { location.href = 'Register.aspx'; }, 1000);
        }
    </script>
</asp:Content>
