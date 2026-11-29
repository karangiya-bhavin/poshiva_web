<%@ Page Title="How It Works" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HowItWorks.aspx.cs" Inherits="HowItWorks" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for How It Works Page itself -->
    <style type="text/css">
        .hiw-page {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px 80px;
        }

        /* Hero */
        .hiw-hero {
            display: grid;
            grid-template-columns: 1.1fr 1fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(135deg, #f0fdf4 0%, #ffffff 100%);
            border-radius: 24px;
            padding: 48px;
            margin-bottom: 60px;
            border: 1px solid #dcfce7;
        }

        .hiw-tag {
            display: inline-block;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #15803d;
            background: #dcfce7;
            padding: 4px 12px;
            border-radius: 20px;
            margin-bottom: 16px;
        }

        .hiw-hero h1 {
            font-size: 44px;
            line-height: 1.2;
            color: #14532d;
            margin-bottom: 16px;
            font-weight: 800;
        }

        .hiw-hero p {
            font-size: 16px;
            color: #4b5563;
            margin-bottom: 24px;
            line-height: 1.6;
        }

        .hiw-badges-row {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .hiw-badge {
            background: #ffffff;
            border: 1px solid #dcfce7;
            padding: 8px 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            color: #15803d;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .hiw-hero-img {
            width: 100%;
            height: 380px;
            object-fit: cover;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        /* The 4-step process timeline */
        .process-section {
            text-align: center;
            margin-bottom: 70px;
        }

        .process-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-top: 40px;
            position: relative;
        }

        .process-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 18px;
            padding: 32px 20px;
            text-align: center;
            transition: all 0.25s;
            position: relative;
        }

        .process-card:hover {
            transform: translateY(-6px);
            border-color: #86efac;
            box-shadow: 0 12px 24px rgba(22, 163, 74, 0.08);
        }

        .process-num {
            width: 34px;
            height: 34px;
            background: #16a34a;
            color: #ffffff;
            font-weight: 800;
            font-size: 14px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
        }

        .process-icon {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background: #ecfdf5;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            margin: 0 auto 16px;
        }

        .process-card h3 {
            font-size: 17px;
            margin-bottom: 8px;
            color: #1f2937;
        }

        .process-card p {
            font-size: 13px;
            color: #6b7280;
            line-height: 1.5;
        }

        /* Roles Participations */
        .roles-section {
            margin-bottom: 70px;
            text-align: center;
        }

        .roles-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 28px;
            margin-top: 36px;
            text-align: left;
        }

        .role-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.02);
            transition: all 0.2s;
        }

        .role-card:hover {
            transform: translateY(-4px);
            border-color: #86efac;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.06);
        }

        .role-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .role-body {
            padding: 24px;
        }

        .role-title {
            font-size: 18px;
            font-weight: 700;
            color: #14532d;
            margin-bottom: 8px;
        }

        .role-desc {
            font-size: 13.5px;
            color: #6b7280;
            margin-bottom: 16px;
            line-height: 1.5;
        }

        .btn-role-learn {
            font-size: 13px;
            font-weight: 700;
            color: #16a34a;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        /* Safety & Trust */
        .trust-section {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 70px;
            text-align: center;
        }

        .trust-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-top: 32px;
        }

        .trust-box {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 14px;
            padding: 24px 16px;
            text-align: center;
            transition: all 0.2s;
        }

        .trust-box:hover {
            border-color: #86efac;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.04);
        }

        .trust-box i {
            font-size: 28px;
            color: #16a34a;
            margin-bottom: 12px;
        }

        .trust-box h4 {
            font-size: 15px;
            color: #1f2937;
            margin-bottom: 6px;
        }

        .trust-box p {
            font-size: 12.5px;
            color: #6b7280;
        }

        /* Testimonials */
        .testimonials-section {
            margin-bottom: 70px;
            text-align: center;
        }

        .testi-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-top: 36px;
            text-align: left;
        }

        .testi-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            padding: 26px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .testi-quote {
            font-size: 14px;
            color: #4b5563;
            line-height: 1.6;
            margin-bottom: 20px;
            font-style: italic;
        }

        .testi-user {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .testi-user-avatar {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            object-fit: cover;
        }

        .testi-name {
            font-size: 14px;
            font-weight: 700;
            color: #1f2937;
        }

        .testi-role {
            font-size: 12px;
            color: #16a34a;
        }

        /* CTA */
        .cta-bottom {
            background: linear-gradient(135deg, #14532d 0%, #15803d 100%);
            border-radius: 20px;
            padding: 44px;
            color: #ffffff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .cta-bottom h3 {
            color: #ffffff;
            font-size: 26px;
            margin-bottom: 6px;
        }

        .cta-bottom p {
            color: #dcfce7;
            font-size: 14.5px;
        }

        .cta-btns {
            display: flex;
            gap: 12px;
        }

        .btn-c-white {
            background: #ffffff;
            color: #15803d;
            font-weight: 700;
            font-size: 14px;
            padding: 12px 24px;
            border-radius: 9999px;
        }

        .btn-c-outline {
            border: 1.5px solid #86efac;
            color: #ffffff;
            font-weight: 700;
            font-size: 14px;
            padding: 11px 24px;
            border-radius: 9999px;
        }

        @media (max-width: 992px) {
            .hiw-hero { grid-template-columns: 1fr; }
            .process-grid { grid-template-columns: 1fr 1fr; }
            .roles-grid { grid-template-columns: 1fr; }
            .trust-grid { grid-template-columns: 1fr 1fr; }
            .testi-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="hiw-page">
        <!-- Hero -->
        <section class="hiw-hero">
            <div>
                <span class="hiw-tag">How It Works</span>
                <h1>Simple Steps,<br />Powerful Impact.</h1>
                <p>
                    POSHIVA makes food rescue effortless, reliable, and trackable. In just a few clicks, surplus meals from your kitchen, party, or restaurant reach communities fighting hunger.
                </p>
                <div class="hiw-badges-row">
                    <div class="hiw-badge"><i class="fa-solid fa-bolt"></i> Simple Process</div>
                    <div class="hiw-badge"><i class="fa-solid fa-shield-halved"></i> Trusted Network</div>
                    <div class="hiw-badge"><i class="fa-solid fa-chart-line"></i> Real Impact</div>
                </div>
            </div>
            <div>
                <img src="Images/hero-volunteer.jpg" alt="How Poshiva Works" class="hiw-hero-img" />
            </div>
        </section>

        <!-- 4 Step Process -->
        <section class="process-section">
            <span class="hiw-tag">The Process</span>
            <h2 style="font-size:32px; color:#14532d; font-weight:800;">How POSHIVA Works</h2>
            <div class="process-grid">
                <div class="process-card">
                    <div class="process-num">1</div>
                    <div class="process-icon"><i class="fa-solid fa-clipboard-list"></i></div>
                    <h3>List Your Food</h3>
                    <p>Add details about the food you want to donate, quantity, shelf life, and set your pickup location.</p>
                </div>
                <div class="process-card">
                    <div class="process-num">2</div>
                    <div class="process-icon"><i class="fa-solid fa-circle-check"></i></div>
                    <h3>NGO Accepts</h3>
                    <p>Nearby verified NGOs review your donation request and claim it instantly based on community need.</p>
                </div>
                <div class="process-card">
                    <div class="process-num">3</div>
                    <div class="process-icon"><i class="fa-solid fa-truck-ramp-box"></i></div>
                    <h3>Volunteer Picks Up</h3>
                    <p>A verified POSHIVA volunteer collects the packaged food from your location and transports it safely.</p>
                </div>
                <div class="process-card">
                    <div class="process-num">4</div>
                    <div class="process-icon"><i class="fa-solid fa-bowl-food"></i></div>
                    <h3>Food Reaches People</h3>
                    <p>Nutritious food is distributed to families, orphanages, and shelter homes, bringing smiles and hope.</p>
                </div>
            </div>
        </section>

        <!-- Who Can Participate -->
        <section class="roles-section">
            <span class="hiw-tag">Who Can Participate</span>
            <h2 style="font-size:32px; color:#14532d; font-weight:800;">Every Role Makes a Difference</h2>
            <div class="roles-grid">
                <div class="role-card">
                    <img src="Images/food-fruits.jpg" alt="Donors" class="role-img" />
                    <div class="role-body">
                        <div class="role-title">Donors</div>
                        <div class="role-desc">Share surplus cooked or packaged food from celebrations, homes, catering, or restaurants with complete ease.</div>
                        <a href="Explore.aspx" class="btn-role-learn">Learn More &rarr;</a>
                    </div>
                </div>

                <div class="role-card">
                    <img src="Images/hero-about.jpg" alt="NGOs" class="role-img" />
                    <div class="role-body">
                        <div class="role-title">NGOs</div>
                        <div class="role-desc">Register your non-profit, gain verified credentials, and receive timely food parcels to sustain your communities.</div>
                        <a href="NGOs.aspx" class="btn-role-learn">Learn More &rarr;</a>
                    </div>
                </div>

                <div class="role-card">
                    <img src="Images/hero-contact.jpg" alt="Volunteers" class="role-img" />
                    <div class="role-body">
                        <div class="role-title">Volunteers</div>
                        <div class="role-desc">Join as a local food rescue warrior to transport, pack, or distribute meals whenever you have spare time.</div>
                        <a href="Volunteer.aspx" class="btn-role-learn">Learn More &rarr;</a>
                    </div>
                </div>
            </div>
        </section>

        <!-- Safety & Trust -->
        <section class="trust-section">
            <span class="hiw-tag">Safety First</span>
            <h2 style="font-size:28px; color:#14532d; font-weight:800;">How We Ensure Safety & Trust</h2>
            <div class="trust-grid">
                <div class="trust-box">
                    <i class="fa-solid fa-stamp"></i>
                    <h4>Certified NGOs</h4>
                    <p>Verified documentation and transparent on-ground records.</p>
                </div>
                <div class="trust-box">
                    <i class="fa-solid fa-id-card"></i>
                    <h4>Verified Volunteers</h4>
                    <p>Background checked and trained in food hygiene standards.</p>
                </div>
                <div class="trust-box">
                    <i class="fa-solid fa-temperature-three-quarters"></i>
                    <h4>Food Safety</h4>
                    <p>Strict shelf life guidelines and temperature inspection protocols.</p>
                </div>
                <div class="trust-box">
                    <i class="fa-solid fa-location-crosshairs"></i>
                    <h4>Real-time Tracking</h4>
                    <p>Transparent pickup, transit, and distribution audit trails.</p>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="testimonials-section">
            <span class="hiw-tag">Success Stories</span>
            <h2 style="font-size:32px; color:#14532d; font-weight:800;">Real People. Real Impact.</h2>
            <div class="testi-grid">
                <div class="testi-card">
                    <div class="testi-quote">"POSHIVA made it completely effortless for our catering business to donate 200 meals after a banquet. Within 30 minutes, an NGO had collected it."</div>
                    <div class="testi-user">
                        <img src="Images/team1.jpg" alt="Priya Sharma" class="testi-user-avatar" />
                        <div>
                            <div class="testi-name">Priya Sharma</div>
                            <div class="testi-role">Restaurant Owner & Donor</div>
                        </div>
                    </div>
                </div>

                <div class="testi-card">
                    <div class="testi-quote">"As an NGO serving over 500 children every day, POSHIVA's daily fresh food notifications have helped us cut operational costs and nourish more lives."</div>
                    <div class="testi-user">
                        <img src="Images/team2.jpg" alt="Ramesh Patel" class="testi-user-avatar" />
                        <div>
                            <div class="testi-name">Ramesh Patel</div>
                            <div class="testi-role">Founder, Asha Orphanage NGO</div>
                        </div>
                    </div>
                </div>

                <div class="testi-card">
                    <div class="testi-quote">"Volunteering with POSHIVA has given true purpose to my weekends. Seeing the joy of children receiving hot meals is beyond words."</div>
                    <div class="testi-user">
                        <img src="Images/team3.jpg" alt="Arjun Singh" class="testi-user-avatar" />
                        <div>
                            <div class="testi-name">Arjun Singh</div>
                            <div class="testi-role">Volunteer Lead (100+ rescues)</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Bottom CTA -->
        <div class="cta-bottom">
            <div>
                <h3>Ready to Make a Difference?</h3>
                <p>Start your journey today and help build a hunger-free tomorrow.</p>
            </div>
            <div class="cta-btns">
                <a href="Explore.aspx" class="btn-c-white">Donate Food</a>
                <a href="Volunteer.aspx" class="btn-c-outline">Join as Volunteer</a>
            </div>
        </div>
    </div>
</asp:Content>
