<%@ Page Title="About Our Mission" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for About Page itself -->
    <style type="text/css">
        .about-page-pro {
            max-width: 1240px;
            margin: 0 auto;
            padding: 40px 20px 80px;
        }

        .about-hero-card {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);
            border-radius: 28px;
            padding: 48px;
            margin-bottom: 60px;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 12px 30px -5px rgba(16, 185, 129, 0.1);
        }

        .a-tag {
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

        .about-hero-card h1 {
            font-size: 44px;
            line-height: 1.15;
            color: #064e3b;
            margin-bottom: 16px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .about-hero-card p {
            font-size: 16px;
            color: #475569;
            margin-bottom: 24px;
            line-height: 1.6;
        }

        .about-hero-img-box {
            width: 100%;
            height: 380px;
            object-fit: cover;
            border-radius: 22px;
            box-shadow: 0 20px 40px -10px rgba(15, 23, 42, 0.18);
        }

        /* Mission & Vision */
        .mv-grid-pro {
            display: grid;
            grid-template-columns: 1fr 1.25fr;
            gap: 50px;
            align-items: center;
            margin-bottom: 70px;
        }

        .mv-left-photo {
            width: 100%;
            height: 380px;
            object-fit: cover;
            border-radius: 24px;
            box-shadow: 0 16px 36px rgba(0, 0, 0, 0.08);
        }

        .mv-card-pro {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            padding: 26px;
            margin-bottom: 20px;
            transition: all 0.25s ease;
        }

        .mv-card-pro:hover {
            border-color: #6ee7b7;
            box-shadow: 0 10px 24px -4px rgba(16, 185, 129, 0.1);
            transform: translateY(-2px);
        }

        .mv-card-head-pro {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 10px;
        }

        .mv-icon-badge {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #ecfdf5;
            color: #10b981;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .mv-card-head-pro h3 {
            font-size: 19px;
            color: #064e3b;
        }

        .mv-card-pro p {
            font-size: 14px;
            color: #475569;
            line-height: 1.6;
        }

        /* Stats */
        .about-stats-strip-pro {
            background: #064e3b;
            color: #ffffff;
            border-radius: 24px;
            padding: 44px 32px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            text-align: center;
            margin-bottom: 70px;
            box-shadow: 0 16px 36px -5px rgba(6, 78, 59, 0.25);
        }

        .as-val-pro {
            font-size: 40px;
            font-weight: 800;
            color: #a7f3d0;
            line-height: 1.1;
            margin-bottom: 4px;
        }

        .as-lbl-pro {
            font-size: 13.5px;
            color: #d1fae5;
            font-weight: 600;
        }

        /* Team */
        .team-grid-pro {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-top: 36px;
        }

        .team-member-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
            transition: all 0.25s ease;
            text-align: center;
        }

        .team-member-card:hover {
            transform: translateY(-5px);
            border-color: #6ee7b7;
            box-shadow: 0 14px 28px -4px rgba(16, 185, 129, 0.12);
        }

        .team-member-card img {
            width: 100%;
            height: 240px;
            object-fit: cover;
        }

        .team-member-info {
            padding: 20px;
        }

        .team-member-name {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .team-member-title {
            font-size: 13px;
            color: #10b981;
            font-weight: 600;
        }

        @media (max-width: 992px) {
            .about-hero-card { grid-template-columns: 1fr; }
            .mv-grid-pro { grid-template-columns: 1fr; }
            .about-stats-strip-pro { grid-template-columns: 1fr 1fr; }
            .team-grid-pro { grid-template-columns: 1fr 1fr; }
        }

        @media (max-width: 600px) {
            .about-stats-strip-pro { grid-template-columns: 1fr; }
            .team-grid-pro { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="about-page-pro">
        <!-- Hero Section -->
        <section class="about-hero-card">
            <div>
                <span class="a-tag">Our Founding Purpose</span>
                <h1>We're on a Mission to Share More, Waste Less, and Help Everyone.</h1>
                <p>
                    POSHIVA is a technology-enabled food rescue movement connecting commercial catering kitchens, banquet halls, restaurants, and domestic donors with accredited NGOs to build a hunger-free and zero-waste nation.
                </p>

                <div style="display:flex; gap:12px; flex-wrap:wrap;">
                    <button type="button" class="btn-header-cta" onclick="openDonateModal()">
                        <i class="fa-solid fa-hand-holding-heart"></i> Partner as a Donor
                    </button>
                    <a href="HowItWorks.aspx" class="btn-header-outline">
                        Learn Our SOPs &rarr;
                    </a>
                </div>
            </div>
            <div>
                <img src="Images/hero-about.jpg" alt="Poshiva Team in Action" class="about-hero-img-box" />
            </div>
        </section>

        <!-- Mission & Vision -->
        <section class="mv-grid-pro">
            <div>
                <img src="Images/food-meal.jpg" alt="Healthy Dignity Food" class="mv-left-photo" />
            </div>
            <div>
                <span class="a-tag">Strategic Direction</span>
                <h2 style="font-size:34px; color:#064e3b; font-weight:800; margin-bottom:12px;">Why We Built POSHIVA</h2>
                <p style="color:#475569; font-size:15px; margin-bottom:26px; line-height:1.6;">
                    India produces hundreds of tons of surplus edible food every single night at banquets and weddings, while millions go to bed hungry. POSHIVA replaces fragmented, delayed calls with automated real-time dispatch and temperature-audited handling.
                </p>

                <div class="mv-card-pro">
                    <div class="mv-card-head-pro">
                        <div class="mv-icon-badge"><i class="fa-solid fa-bullseye"></i></div>
                        <h3>Our Mission</h3>
                    </div>
                    <p>To eliminate food insecurity and landfill waste by leveraging smart hyper-local logistics that move surplus nutrition from commercial kitchens to shelter tables within 90 minutes.</p>
                </div>

                <div class="mv-card-pro">
                    <div class="mv-card-head-pro">
                        <div class="mv-icon-badge"><i class="fa-solid fa-eye"></i></div>
                        <h3>Our Vision</h3>
                    </div>
                    <p>A circular ecosystem where no edible meal is ever discarded, hunger is eradicated with pride, and communities thrive through radical empathy and shared abundance.</p>
                </div>
            </div>
        </section>

        <!-- Stats Bar -->
        <div class="about-stats-strip-pro">
            <div>
                <div class="as-val-pro">2.3M+</div>
                <div class="as-lbl-pro">Meals Shared Equitably</div>
            </div>
            <div>
                <div class="as-val-pro">850+</div>
                <div class="as-lbl-pro">Accredited NGO Partners</div>
            </div>
            <div>
                <div class="as-val-pro">18,500+</div>
                <div class="as-lbl-pro">Active Rescuers</div>
            </div>
            <div>
                <div class="as-val-pro">1,250 Tons</div>
                <div class="as-lbl-pro">Food Waste Prevented</div>
            </div>
        </div>

        <!-- Leadership Team -->
        <section>
            <div style="text-align:center;">
                <span class="a-tag">Executive Leadership</span>
                <h2 style="font-size:34px; color:#064e3b; font-weight:800;">Stewards of the Zero Waste Movement</h2>
                <p style="color:#64748b; font-size:15px; margin-top:8px;">Meet the social entrepreneurs and operations engineers driving POSHIVA</p>
            </div>

            <div class="team-grid-pro">
                <div class="team-member-card">
                    <img src="Images/team1.jpg" alt="Ananya Verma" />
                    <div class="team-member-info">
                        <div class="team-member-name">Ananya Verma</div>
                        <div class="team-member-title">Founder & Executive Director</div>
                    </div>
                </div>

                <div class="team-member-card">
                    <img src="Images/team2.jpg" alt="Rohan Mehta" />
                    <div class="team-member-info">
                        <div class="team-member-name">Rohan Mehta</div>
                        <div class="team-member-title">Head of NGO Partnerships</div>
                    </div>
                </div>

                <div class="team-member-card">
                    <img src="Images/team3.jpg" alt="Sneha Patel" />
                    <div class="team-member-info">
                        <div class="team-member-name">Sneha Patel</div>
                        <div class="team-member-title">Community & Volunteer Lead</div>
                    </div>
                </div>

                <div class="team-member-card">
                    <img src="Images/team4.jpg" alt="Kabir Das" />
                    <div class="team-member-info">
                        <div class="team-member-name">Kabir Das</div>
                        <div class="team-member-title">Cold-Chain Logistics Director</div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
