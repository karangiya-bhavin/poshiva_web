<%@ Page Title="Zero Hunger & Food Rescue Movement" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Home Page itself -->
    <style type="text/css">
        /* Hero Section */
        .hero-banner-wrap {
            position: relative;
            background:
                radial-gradient(circle at 12% 18%, rgba(16, 185, 129, 0.14) 0%, transparent 45%),
                radial-gradient(circle at 88% 22%, rgba(52, 211, 153, 0.12) 0%, transparent 40%),
                linear-gradient(180deg, #ecfdf5 0%, #ffffff 100%);
            padding: 64px 20px 56px;
            overflow: hidden;
            border-bottom: 1px solid #e2e8f0;
        }

        .hero-grid-main {
            max-width: 1240px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 48px;
            align-items: center;
        }

        .hero-badge-live {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #ffffff;
            border: 1px solid #a7f3d0;
            padding: 6px 14px;
            border-radius: 9999px;
            font-size: 13px;
            font-weight: 700;
            color: #047857;
            margin-bottom: 20px;
            box-shadow: 0 2px 6px rgba(16, 185, 129, 0.12);
        }

        .hero-h1 {
            font-size: 54px;
            line-height: 1.14;
            color: #064e3b;
            font-weight: 800;
            letter-spacing: -1.5px;
            margin-bottom: 20px;
        }

        .hero-h1 span.gradient-txt {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-lead {
            font-size: 17.5px;
            color: #475569;
            line-height: 1.65;
            margin-bottom: 32px;
            max-width: 560px;
        }

        .hero-actions-row {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 36px;
            flex-wrap: wrap;
        }

        .btn-prime-donate {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 14px 34px;
            border-radius: 9999px;
            box-shadow: 0 10px 20px -3px rgba(16, 185, 129, 0.4);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.25s ease;
            border: none;
            cursor: pointer;
        }

        .btn-prime-donate:hover {
            transform: translateY(-2px);
            box-shadow: 0 14px 28px -3px rgba(16, 185, 129, 0.5);
            color: #ffffff;
        }

        .btn-second-explore {
            background: #ffffff;
            color: #047857;
            border: 1.5px solid #a7f3d0;
            font-weight: 700;
            font-size: 15px;
            padding: 13px 30px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.25s ease;
        }

        .btn-second-explore:hover {
            background: #f0fdf4;
            border-color: #10b981;
            transform: translateY(-2px);
        }

        /* Hero Image with Floating Badges */
        .hero-visual-container {
            position: relative;
        }

        .hero-banner-photo {
            width: 100%;
            height: 460px;
            object-fit: cover;
            border-radius: 28px;
            box-shadow: 0 25px 45px -10px rgba(15, 23, 42, 0.16);
            display: block;
        }

        .hero-stat-floating {
            position: absolute;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(8px);
            border-radius: 18px;
            padding: 12px 20px;
            display: flex;
            align-items: center;
            gap: 14px;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.1);
            border: 1px solid #d1fae5;
            animation: floatSlow 4s ease-in-out infinite alternate;
        }

        @keyframes floatSlow {
            from { transform: translateY(0); }
            to { transform: translateY(-8px); }
        }

        .fl-pos-top { top: 30px; right: -15px; }
        .fl-pos-mid { bottom: 130px; left: -25px; animation-delay: 1.5s; }
        .fl-pos-bot { bottom: 25px; right: 25px; animation-delay: 2.5s; }

        .stat-fl-icon {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            background: #ecfdf5;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .stat-fl-val {
            font-size: 16px;
            font-weight: 800;
            color: #064e3b;
            line-height: 1.1;
        }

        .stat-fl-lbl {
            font-size: 11.5px;
            color: #64748b;
        }

        /* Instant Food Rescue Impact Estimator */
        .calculator-strip {
            max-width: 1240px;
            margin: -36px auto 60px;
            padding: 0 20px;
            position: relative;
            z-index: 10;
        }

        .calc-box {
            background: #ffffff;
            border-radius: 20px;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 16px 36px -4px rgba(16, 185, 129, 0.12);
            padding: 24px 32px;
            display: grid;
            grid-template-columns: 1fr 1.1fr 1.2fr 1fr;
            gap: 20px;
            align-items: center;
        }

        .calc-field label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: #047857;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }

        .calc-field select, .calc-field input {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #e2e8f0;
            border-radius: 10px;
            font-size: 13.5px;
            outline: none;
            background: #f8fafc;
        }

        .calc-field select:focus, .calc-field input:focus {
            border-color: #10b981;
            background: #ffffff;
        }

        .btn-calc-go {
            background: #064e3b;
            color: #ffffff;
            font-weight: 700;
            font-size: 14px;
            padding: 12px 20px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
            text-align: center;
        }

        .btn-calc-go:hover {
            background: #047857;
        }

        /* 4 Simple Steps */
        .home-section-title {
            text-align: center;
            max-width: 700px;
            margin: 0 auto 40px;
        }

        .tag-pill-sub {
            display: inline-block;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #059669;
            background: #d1fae5;
            padding: 4px 14px;
            border-radius: 20px;
            margin-bottom: 12px;
        }

        .section-h2 {
            font-size: 34px;
            color: #064e3b;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 10px;
        }

        .section-desc {
            font-size: 15px;
            color: #64748b;
        }

        .steps-4-grid {
            max-width: 1240px;
            margin: 0 auto 70px;
            padding: 0 20px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }

        .step-tile-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 32px 22px;
            text-align: center;
            position: relative;
            transition: all 0.25s ease;
        }

        .step-tile-card:hover {
            transform: translateY(-6px);
            border-color: #6ee7b7;
            box-shadow: 0 12px 30px rgba(16, 185, 129, 0.1);
        }

        .st-badge-num {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: #10b981;
            color: #ffffff;
            font-weight: 800;
            font-size: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
        }

        .st-icon-bubble {
            width: 64px;
            height: 64px;
            border-radius: 18px;
            background: #ecfdf5;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            margin: 0 auto 18px;
        }

        .step-tile-card h3 {
            font-size: 17px;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .step-tile-card p {
            font-size: 13px;
            color: #64748b;
            line-height: 1.5;
        }

        /* Large Impact Counter */
        .impact-counter-wrap {
            background: linear-gradient(135deg, #064e3b 0%, #047857 50%, #059669 100%);
            border-radius: 28px;
            max-width: 1240px;
            margin: 0 auto 70px;
            padding: 56px 40px;
            color: #ffffff;
            text-align: center;
            box-shadow: 0 20px 40px -10px rgba(6, 78, 59, 0.3);
        }

        .counter-grid-4 {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-top: 40px;
        }

        .cnt-num {
            font-size: 44px;
            font-weight: 800;
            color: #a7f3d0;
            line-height: 1.1;
            margin-bottom: 4px;
        }

        .cnt-label {
            font-size: 14px;
            color: #d1fae5;
            font-weight: 600;
        }

        /* Filterable Fresh Donations Feed */
        .feed-container {
            max-width: 1240px;
            margin: 0 auto 70px;
            padding: 0 20px;
        }

        .feed-tabs-row {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 32px;
            flex-wrap: wrap;
        }

        .feed-tab-btn {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            color: #475569;
            padding: 8px 20px;
            border-radius: 9999px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }

        .feed-tab-btn.active, .feed-tab-btn:hover {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
        }

        .donations-grid-home {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }

        .d-home-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
            transition: all 0.25s ease;
            display: flex;
            flex-direction: column;
        }

        .d-home-card:hover {
            transform: translateY(-6px);
            border-color: #6ee7b7;
            box-shadow: 0 16px 32px -4px rgba(16, 185, 129, 0.15);
        }

        .d-home-thumb-wrap {
            position: relative;
            height: 180px;
            overflow: hidden;
        }

        .d-home-thumb-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }

        .d-home-card:hover .d-home-thumb-wrap img {
            transform: scale(1.06);
        }

        .d-fresh-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: rgba(6, 78, 59, 0.85);
            backdrop-filter: blur(4px);
            color: #ffffff;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 6px;
        }

        .d-card-content {
            padding: 20px;
            display: flex;
            flex-direction: column;
            flex: 1;
            justify-content: space-between;
        }

        .d-food-title {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .d-food-details {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 14px;
            line-height: 1.4;
        }

        .d-loc-row {
            font-size: 12px;
            color: #059669;
            font-weight: 600;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .btn-claim-card {
            background: #ecfdf5;
            color: #059669;
            border: 1.5px solid #a7f3d0;
            font-weight: 700;
            font-size: 13px;
            padding: 9px;
            border-radius: 10px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
            display: block;
            width: 100%;
        }

        .btn-claim-card:hover {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
        }

        /* 3 Persona Options */
        .persona-section {
            background: #f0fdf4;
            border-radius: 28px;
            max-width: 1240px;
            margin: 0 auto 70px;
            padding: 56px 40px;
            border: 1px solid #d1fae5;
            text-align: center;
        }

        .persona-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 28px;
            margin-top: 40px;
        }

        .persona-card {
            background: #ffffff;
            border: 1.5px solid #d1fae5;
            border-radius: 20px;
            padding: 36px 28px;
            text-align: center;
            transition: all 0.25s ease;
        }

        .persona-card:hover {
            transform: translateY(-4px);
            border-color: #10b981;
            box-shadow: 0 14px 28px rgba(16, 185, 129, 0.12);
        }

        .p-icon {
            font-size: 40px;
            color: #10b981;
            margin-bottom: 18px;
        }

        .persona-card h4 {
            font-size: 19px;
            color: #064e3b;
            margin-bottom: 10px;
        }

        .persona-card p {
            font-size: 13.5px;
            color: #64748b;
            margin-bottom: 24px;
            line-height: 1.5;
        }

        /* Partners Logos */
        .partners-wrap {
            max-width: 1240px;
            margin: 0 auto 70px;
            padding: 0 20px;
            text-align: center;
        }

        .partners-flex {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 24px;
            flex-wrap: wrap;
            margin-top: 32px;
        }

        .p-logo-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 12px 24px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03);
            display: flex;
            align-items: center;
            justify-content: center;
            height: 64px;
            width: 170px;
            transition: all 0.2s;
        }

        .p-logo-box:hover {
            transform: translateY(-2px);
            border-color: #a7f3d0;
            box-shadow: 0 8px 18px rgba(16, 185, 129, 0.1);
        }

        .p-logo-box img {
            max-height: 38px;
            max-width: 140px;
            object-fit: contain;
        }

        /* Newsletter Banner */
        .newsletter-bar-pro {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%);
            border-radius: 24px;
            max-width: 1240px;
            margin: 0 auto 70px;
            padding: 44px 48px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: #ffffff;
            flex-wrap: wrap;
            gap: 24px;
            box-shadow: 0 20px 40px -10px rgba(6, 78, 59, 0.25);
        }

        .nl-text h3 {
            color: #ffffff;
            font-size: 24px;
            margin-bottom: 6px;
        }

        .nl-text p {
            color: #d1fae5;
            font-size: 14px;
        }

        .nl-form-row {
            display: flex;
            gap: 10px;
            flex-grow: 1;
            max-width: 480px;
        }

        .nl-input {
            flex: 1;
            padding: 13px 20px;
            border-radius: 9999px;
            border: none;
            font-size: 14px;
            outline: none;
        }

        .btn-nl-submit {
            background: #0f172a;
            color: #ffffff;
            font-weight: 700;
            padding: 13px 26px;
            border-radius: 9999px;
            border: none;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.2s;
        }

        .btn-nl-submit:hover {
            background: #1e293b;
        }

        @media (max-width: 992px) {
            .hero-grid-main { grid-template-columns: 1fr; }
            .hero-h1 { font-size: 40px; }
            .calc-box { grid-template-columns: 1fr 1fr; }
            .steps-4-grid { grid-template-columns: 1fr 1fr; }
            .counter-grid-4 { grid-template-columns: 1fr 1fr; }
            .donations-grid-home { grid-template-columns: 1fr 1fr; }
            .persona-grid { grid-template-columns: 1fr; }
        }

        @media (max-width: 600px) {
            .hero-banner-wrap { padding: 36px 16px 40px; }
            .hero-h1 { font-size: 34px; letter-spacing: -0.8px; }
            .hero-banner-photo { height: 280px; border-radius: 20px; }
            .hero-stat-floating { position: static; margin-top: 10px; animation: none; }
            .calc-box { grid-template-columns: 1fr; padding: 20px; }
            .steps-4-grid { grid-template-columns: 1fr; }
            .counter-grid-4 { grid-template-columns: 1fr; }
            .donations-grid-home { grid-template-columns: 1fr; }
            .newsletter-bar-pro { padding: 28px 20px; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Banner -->
    <div class="hero-banner-wrap">
        <div class="hero-grid-main">
            <div>
                <div class="hero-badge-live">
                    <span class="pulse-dot"></span> Certified Food Rescue Network
                </div>
                <h1 class="hero-h1">Share More.<br />Waste Less.<br /><span class="gradient-txt">Help Everyone.</span></h1>
                <p class="hero-lead">
                    POSHIVA seamlessly connects restaurants, caterers, hotels, and individual donors with accredited NGOs and local volunteer fleets to eliminate food waste and feed hungry communities across India.
                </p>

                <div class="hero-actions-row">
                    <a href="DonateFood.aspx" class="btn-prime-donate">
                        <i class="fa-solid fa-heart"></i> Donate Surplus Food
                    </a>
                    <a href="Explore.aspx" class="btn-second-explore">
                        <i class="fa-solid fa-compass"></i> Explore Donations
                    </a>
                </div>
            </div>

            <!-- Hero Visual & Badges -->
            <div class="hero-visual-container">
                <img src="Images/hero-home.jpg" alt="Poshiva Food Rescue Initiative" class="hero-banner-photo" />

                <div class="hero-stat-floating fl-pos-top">
                    <div class="stat-fl-icon"><i class="fa-solid fa-bowl-food"></i></div>
                    <div>
                        <div class="stat-fl-val"><%= HeroLiveKg %></div>
                        <div class="stat-fl-lbl">Surplus Rescued</div>
                    </div>
                </div>

                <div class="hero-stat-floating fl-pos-mid">
                    <div class="stat-fl-icon"><i class="fa-solid fa-users"></i></div>
                    <div>
                        <div class="stat-fl-val"><%= HeroLiveMeals %></div>
                        <div class="stat-fl-lbl">Dignity Meals Served</div>
                    </div>
                </div>

                <div class="hero-stat-floating fl-pos-bot">
                    <div class="stat-fl-icon"><i class="fa-solid fa-leaf"></i></div>
                    <div>
                        <div class="stat-fl-val"><%= HeroLiveCo2 %></div>
                        <div class="stat-fl-lbl">Landfill CO2 Prevented</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Impact Calculator Strip -->
    <div class="calculator-strip">
        <div class="calc-box">
            <div class="calc-field">
                <label>Surplus Type</label>
                <select id="calcType">
                    <option value="cooked">Cooked Banquet / Meals</option>
                    <option value="fruits">Fresh Fruits & Produce</option>
                    <option value="grains">Pantry Grains & Staples</option>
                </select>
            </div>
            <div class="calc-field">
                <label>Quantity / Portions</label>
                <input type="number" id="calcQty" value="50" placeholder="Number of meals" />
            </div>
            <div class="calc-field">
                <label>Select City</label>
                <input type="text" id="calcCity" value="Ahmedabad" placeholder="Your City" />
            </div>
            <div>
                <button type="button" class="btn-calc-go" onclick="calculateInstantImpact()">
                    <i class="fa-solid fa-bolt"></i> Calculate Impact
                </button>
            </div>
        </div>
    </div>

    <!-- 4 Simple Steps -->
    <section>
        <div class="home-section-title">
            <span class="tag-pill-sub">Workflow</span>
            <h2 class="section-h2">Food Rescue in 4 Verified Steps</h2>
            <p class="section-desc">From listing surplus to feeding families in under 90 minutes</p>
        </div>

        <div class="steps-4-grid">
            <div class="step-tile-card">
                <div class="st-badge-num">1</div>
                <div class="st-icon-bubble"><i class="fa-solid fa-clipboard-check"></i></div>
                <h3>1. List Surplus Food</h3>
                <p>Provide food type, prepared time, and pickup address in 60 seconds.</p>
            </div>
            <div class="step-tile-card">
                <div class="st-badge-num">2</div>
                <div class="st-icon-bubble"><i class="fa-solid fa-building-ngo"></i></div>
                <h3>2. NGO Auto-Matches</h3>
                <p>Nearby accredited shelters claim the request based on urgent beneficiary need.</p>
            </div>
            <div class="step-tile-card">
                <div class="st-badge-num">3</div>
                <div class="st-icon-bubble"><i class="fa-solid fa-truck-fast"></i></div>
                <h3>3. Volunteer Quality Check</h3>
                <p>Trained food handlers verify hygiene, pack in temperature crates, and transport.</p>
            </div>
            <div class="step-tile-card">
                <div class="st-badge-num">4</div>
                <div class="st-icon-bubble"><i class="fa-solid fa-heart-circle-check"></i></div>
                <h3>4. Food Served with Dignity</h3>
                <p>Nutritious meals feed families, children, and homeless shelters immediately.</p>
            </div>
        </div>
    </section>

    <!-- Large Impact Counter -->
    <div class="impact-counter-wrap reveal">
        <h2 style="font-size:32px; color:#ffffff; font-weight:800;">Real-Time Humanitarian & Ecological Impact</h2>
        <p style="color:#a7f3d0; font-size:15px; margin-top:8px;">Live telemetry from our verified food rescue network.</p>
        <div class="counter-grid-4">
            <div>
                <div class="cnt-num"><%= TotalMealsFormatted %></div>
                <div class="cnt-label">Meals Shared Equitably</div>
            </div>
            <div>
                <div class="cnt-num"><%= VerifiedNgosCount %></div>
                <div class="cnt-label">Accredited NGO Partners</div>
            </div>
            <div>
                <div class="cnt-num"><%= ActiveVolunteersCount %></div>
                <div class="cnt-label">Active Field Volunteers</div>
            </div>
            <div>
                <div class="cnt-num"><%= AvailableListingsCount %></div>
                <div class="cnt-label">Live Surplus Listings Now</div>
            </div>
        </div>
    </div>

    <!-- Fresh Donations Near You -->
    <section class="feed-container reveal">
        <div class="home-section-title">
            <span class="tag-pill-sub">Live Broadcast</span>
            <h2 class="section-h2">Available Donations Near You</h2>
            <p class="section-desc">Active food parcels available for pickup right now</p>
        </div>

        <div class="feed-tabs-row">
            <button type="button" class="feed-tab-btn active" onclick="filterHomeFeed(this, 'all')">All Categories</button>
            <button type="button" class="feed-tab-btn" onclick="filterHomeFeed(this, 'cooked')">Cooked Meals</button>
            <button type="button" class="feed-tab-btn" onclick="filterHomeFeed(this, 'fruits')">Fresh Produce</button>
            <button type="button" class="feed-tab-btn" onclick="filterHomeFeed(this, 'grocery')">Packaged Groceries</button>
        </div>

        <div class="donations-grid-home">
            <asp:Repeater ID="rptHomeDonations" runat="server">
                <ItemTemplate>
                    <div class="d-home-card" data-cat='<%# GetCategoryFilterKey(Eval("CategorySlug")) %>'>
                        <div class="d-home-thumb-wrap">
                            <img src='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("FoodImageUrl"))) ? "Images/food-meal.jpg" : Eval("FoodImageUrl") %>' alt='<%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %>' />
                            <span class="d-fresh-badge"><%# Server.HtmlEncode(Convert.ToString(Eval("DietaryType"))) %></span>
                        </div>
                        <div class="d-card-content">
                            <div>
                                <h4 class="d-food-title"><%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %></h4>
                                <p class="d-food-details"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %> (<%# Eval("ServingsEstimated") %> servings &bull; <%# string.Format("{0:0.#}", Eval("QuantityKg")) %> kg)</p>
                                <div class="d-loc-row"><i class="fa-solid fa-location-dot"></i> <%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %> &bull; <%# FormatTimeAgo(Eval("CreatedAt")) %></div>
                            </div>
                            <a href='FoodDetails.aspx?id=<%# Eval("DonationId") %>' class="btn-claim-card" style="text-decoration:none;">
                                <i class="fa-solid fa-hand-holding-heart"></i> View &amp; Claim &rarr;
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlHomeEmpty" runat="server" Visible="false" style="text-align:center; padding:36px 20px; background:#f8fafc; border-radius:16px; border:1px dashed #cbd5e1; margin-top:16px;">
            <p style="color:#475569; font-weight:600; margin-bottom:14px;">All current surplus batches have been rescued! Have surplus food to share?</p>
            <a href="DonateFood.aspx" class="btn-prime-donate" style="display:inline-flex;"><i class="fa-solid fa-plus"></i> Post a Surplus Donation</a>
        </asp:Panel>
    </section>

    <!-- Persona Section -->
    <section class="persona-section">
        <span class="tag-pill-sub">Engage With Us</span>
        <h2 class="section-h2">Join the Zero Waste, Zero Hunger Coalition</h2>
        <p class="section-desc">Tailored onboarding pathways for individuals, companies, and non-profits</p>

        <div class="persona-grid">
            <div class="persona-card">
                <div class="p-icon"><i class="fa-solid fa-utensils"></i></div>
                <h4>Food Donors</h4>
                <p>Have surplus food from an event, catering kitchen, or grocery business? Avoid wastage and earn verified CSR certificates.</p>
                <button type="button" class="btn-prime-donate" style="width:100%; justify-content:center;" onclick="openDonateModal()">Donate Food</button>
            </div>

            <div class="persona-card">
                <div class="p-icon"><i class="fa-solid fa-building-ngo"></i></div>
                <h4>Registered NGOs</h4>
                <p>Get your shelter, orphanage, or food drive verified to receive free, automated, and safe food deliveries daily.</p>
                <a href="RegisterNGO.aspx" class="btn-second-explore" style="width:100%; justify-content:center; display:flex;">Register NGO</a>
            </div>

            <div class="persona-card">
                <div class="p-icon"><i class="fa-solid fa-hands-helping"></i></div>
                <h4>Field Volunteers</h4>
                <p>Spend 2 hours on your weekend helping transport, inspect, and distribute food across your city. Receive recognized honors.</p>
                <a href="Volunteer.aspx" class="btn-second-explore" style="width:100%; justify-content:center; display:flex;">Become Volunteer</a>
            </div>
        </div>
    </section>

    <!-- Trusted Partners -->
    <section class="partners-wrap">
        <span class="tag-pill-sub">Collaboration</span>
        <h2 class="section-h2">Supported by Trusted Foundations</h2>
        <div class="partners-flex">
            <div class="p-logo-box"><img src="Images/ngo-akshaya.svg" alt="Akshaya Patra Foundation" /></div>
            <div class="p-logo-box"><img src="Images/ngo-feeding-india.svg" alt="Feeding India" /></div>
            <div class="p-logo-box"><img src="Images/ngo-goonj.svg" alt="Goonj" /></div>
            <div class="p-logo-box"><img src="Images/ngo-robinhood.svg" alt="Robin Hood Army" /></div>
            <div class="p-logo-box"><img src="Images/ngo-bharat.svg" alt="Bharat Foundation" /></div>
            <div class="p-logo-box"><img src="Images/ngo-smile.svg" alt="Smile Foundation" /></div>
        </div>
    </section>

    <!-- Stay Updated Newsletter -->
    <div class="newsletter-bar-pro">
        <div class="nl-text">
            <h3>Stay Updated on Local Food Missions</h3>
            <p>Get weekly impact dispatches and urgent local food rescue alerts directly in your inbox.</p>
        </div>
        <div class="nl-form-row">
            <asp:TextBox ID="txtSubEmail" runat="server" CssClass="nl-input" placeholder="Enter your work or personal email"></asp:TextBox>
            <asp:Button ID="btnSubscribe" runat="server" Text="Subscribe" CssClass="btn-nl-submit" OnClick="btnSubscribe_Click" ValidationGroup="vgSub" />
        </div>
    </div>
    <div style="max-width:1240px; margin:-50px auto 40px; padding: 0 48px;">
        <asp:RequiredFieldValidator ID="rfvSub" runat="server" ControlToValidate="txtSubEmail" 
            ErrorMessage="Email is required for subscription" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgSub"></asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator ID="revSub" runat="server" ControlToValidate="txtSubEmail" 
            ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" ErrorMessage="Please provide a valid email format" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgSub"></asp:RegularExpressionValidator>
        <asp:Panel ID="pnlSubSuccess" runat="server" Visible="false" style="color:#059669; font-weight:700; margin-top:8px;">
            <i class="fa-solid fa-circle-check"></i> Thank you! You're subscribed to POSHIVA rescue updates.
        </asp:Panel>
    </div>

    <!-- Client-Side Scripts for Interactive Calculator & Feed Filtering -->
    <script type="text/javascript">
        function calculateInstantImpact() {
            var qty = parseInt(document.getElementById('calcQty').value) || 50;
            var meals = qty;
            var kg = (qty * 0.35).toFixed(1);
            var co2 = (qty * 0.82).toFixed(1);

            showToast('Impact Calculated!', 'By donating ' + qty + ' servings, you nourish ' + meals + ' people, save ' + kg + ' kg of edible food, and prevent ' + co2 + ' kg of greenhouse gases.', 'info');
        }

        function filterHomeFeed(btn, cat) {
            document.querySelectorAll('.feed-tab-btn').forEach(function(b) { b.classList.remove('active'); });
            btn.classList.add('active');

            var cards = document.querySelectorAll('.d-home-card');
            cards.forEach(function(c) {
                if (cat === 'all' || c.getAttribute('data-cat') === cat) {
                    c.style.display = 'flex';
                } else {
                    c.style.display = 'none';
                }
            });
        }

        function claimFoodItem(itemName) {
            window.location.href = 'Explore.aspx';
        }
    </script>
</asp:Content>
