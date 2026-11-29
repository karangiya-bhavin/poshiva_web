<%@ Page Title="Our Impact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Impact.aspx.cs" Inherits="Impact" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Impact Page itself -->
    <style type="text/css">
        .impact-page {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px 80px;
        }

        /* Hero */
        .impact-hero {
            display: grid;
            grid-template-columns: 1.1fr 1fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(135deg, #f0fdf4 0%, #ffffff 100%);
            border-radius: 24px;
            padding: 48px;
            margin-bottom: 50px;
            border: 1px solid #dcfce7;
        }

        .impact-tag {
            display: inline-block;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #15803d;
            background: #dcfce7;
            padding: 4px 12px;
            border-radius: 20px;
            margin-bottom: 14px;
        }

        .impact-hero h1 {
            font-size: 44px;
            color: #14532d;
            margin-bottom: 16px;
            font-weight: 800;
            line-height: 1.2;
        }

        .impact-hero p {
            font-size: 16px;
            color: #4b5563;
            margin-bottom: 24px;
        }

        .impact-hero-img {
            width: 100%;
            height: 360px;
            object-fit: cover;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        /* Impact Metric Grid */
        .impact-metrics-bar {
            background: linear-gradient(135deg, #14532d 0%, #15803d 100%);
            border-radius: 20px;
            padding: 40px 30px;
            color: #ffffff;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            text-align: center;
            margin-bottom: 60px;
        }

        .im-val {
            font-size: 38px;
            font-weight: 800;
            color: #86efac;
            margin-bottom: 4px;
        }

        .im-lbl {
            font-size: 14px;
            color: #dcfce7;
        }

        /* Why It Matters Grid */
        .why-matters-section {
            margin-bottom: 70px;
            text-align: center;
        }

        .wm-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-top: 36px;
        }

        .wm-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            padding: 26px 20px;
            text-align: center;
            transition: all 0.2s;
        }

        .wm-card:hover {
            transform: translateY(-4px);
            border-color: #86efac;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.05);
        }

        .wm-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            background: #f0fdf4;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto 16px;
        }

        .wm-card h4 {
            font-size: 16px;
            color: #1f2937;
            margin-bottom: 8px;
        }

        .wm-card p {
            font-size: 13px;
            color: #6b7280;
            line-height: 1.4;
        }

        /* Stories Comparison */
        .stories-section {
            margin-bottom: 70px;
        }

        .stories-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 32px;
            margin-top: 36px;
        }

        .story-box {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 18px;
            padding: 30px;
            display: flex;
            gap: 20px;
            align-items: center;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.02);
        }

        .story-box img {
            width: 100px;
            height: 100px;
            border-radius: 16px;
            object-fit: cover;
            flex-shrink: 0;
        }

        .story-text {
            font-size: 14px;
            color: #4b5563;
            line-height: 1.5;
            font-style: italic;
            margin-bottom: 12px;
        }

        .story-author {
            font-size: 14px;
            font-weight: 700;
            color: #14532d;
        }

        .story-role {
            font-size: 12px;
            color: #16a34a;
        }

        @media (max-width: 992px) {
            .impact-hero { grid-template-columns: 1fr; }
            .impact-metrics-bar { grid-template-columns: 1fr 1fr; }
            .wm-grid { grid-template-columns: 1fr 1fr; }
            .stories-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="impact-page">
        <!-- Hero -->
        <section class="impact-hero">
            <div>
                <span class="impact-tag">Our Impact</span>
                <h1>Join POSHIVA<br />Build Hunger-Free Tomorrow</h1>
                <p>
                    Through technology, logistics, and compassionate volunteers, we convert wasted food into nourishing meals and drastically lower harmful landfill emissions.
                </p>
                <div style="display:flex; gap:12px;">
                    <a href="Explore.aspx" class="btn-header-register" style="padding:12px 28px;">Donate Food Now</a>
                </div>
            </div>
            <div>
                <img src="Images/hero-home.jpg" alt="Impact on Hunger" class="impact-hero-img" />
            </div>
        </section>

        <!-- Metric Counter Bar -->
        <div class="impact-metrics-bar">
            <div>
                <div class="im-val">2.3M+</div>
                <div class="im-lbl">Meals Shared</div>
            </div>
            <div>
                <div class="im-val">18.5K+</div>
                <div class="im-lbl">Active Volunteers</div>
            </div>
            <div>
                <div class="im-val">1,250 Tons</div>
                <div class="im-lbl">Food Waste Prevented</div>
            </div>
            <div>
                <div class="im-val">3,450 Tons</div>
                <div class="im-lbl">CO2 Emissions Saved</div>
            </div>
        </div>

        <!-- Why It Matters -->
        <section class="why-matters-section">
            <span class="impact-tag">The Cause</span>
            <h2 style="font-size:32px; color:#14532d; font-weight:800;">Why It Matters: Food Waste is Solvable</h2>
            <p style="color:#6b7280; font-size:15px; margin-top:6px;">Food waste is a global challenge. Together, we can change it.</p>

            <div class="wm-grid">
                <div class="wm-card">
                    <div class="wm-icon"><i class="fa-solid fa-trash-can-arrow-up"></i></div>
                    <h4>Reduce Food Waste</h4>
                    <p>Prevent edible meals from ending up in rotting landfills.</p>
                </div>
                <div class="wm-card">
                    <div class="wm-icon"><i class="fa-solid fa-utensils"></i></div>
                    <h4>Feed the Hungry</h4>
                    <p>Provide warm, dignity-rich nutrition to malnourished families.</p>
                </div>
                <div class="wm-card">
                    <div class="wm-icon"><i class="fa-solid fa-water"></i></div>
                    <h4>Save Resources</h4>
                    <p>Preserve freshwater, labor, and soil nutrients invested in crops.</p>
                </div>
                <div class="wm-card">
                    <div class="wm-icon"><i class="fa-solid fa-hand-holding-hand"></i></div>
                    <h4>Build Community</h4>
                    <p>Cultivate civic responsibility, kindness, and circular charity.</p>
                </div>
            </div>
        </section>

        <!-- Impact Stories -->
        <section class="stories-section">
            <div style="text-align:center;">
                <span class="impact-tag">Testimonies</span>
                <h2 style="font-size:30px; color:#14532d; font-weight:800;">Real Stories of Change</h2>
            </div>

            <div class="stories-grid">
                <div class="story-box">
                    <img src="Images/team1.jpg" alt="Priya Sharma" />
                    <div>
                        <div class="story-text">"POSHIVA helped our community get fresh cooked food when we needed it most during seasonal challenges."</div>
                        <div class="story-author">Priya Sharma</div>
                        <div class="story-role">NGO Community Volunteer</div>
                    </div>
                </div>

                <div class="story-box">
                    <img src="Images/team2.jpg" alt="Ramesh Patel" />
                    <div>
                        <div class="story-text">"Thanks to POSHIVA, over 120 children in our shelter receive nutritious and delicious meals on a daily basis."</div>
                        <div class="story-author">Ramesh Patel</div>
                        <div class="story-role">Beneficiary Program Director</div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
