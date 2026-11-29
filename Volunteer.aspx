<%@ Page Title="Volunteer Network" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Volunteer.aspx.cs" Inherits="Volunteer" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Volunteer Page itself -->
    <style type="text/css">
        .vol-page-pro {
            max-width: 1240px;
            margin: 0 auto;
            padding: 40px 20px 80px;
        }

        .vol-hero-card {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);
            border-radius: 28px;
            padding: 48px;
            margin-bottom: 50px;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 12px 30px -5px rgba(16, 185, 129, 0.1);
        }

        .v-tag {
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

        .vol-hero-card h1 {
            font-size: 44px;
            line-height: 1.15;
            color: #064e3b;
            margin-bottom: 16px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .vol-hero-card p {
            font-size: 16px;
            color: #475569;
            margin-bottom: 24px;
            line-height: 1.6;
        }

        .vol-stats-badge-row {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }

        .vs-pill {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 14px;
            padding: 10px 18px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .vs-pill i {
            color: #10b981;
            font-size: 20px;
        }

        .vs-val {
            font-size: 16px;
            font-weight: 800;
            color: #064e3b;
        }

        .vs-lbl {
            font-size: 11px;
            color: #64748b;
        }

        .hero-vol-photo {
            width: 100%;
            height: 380px;
            object-fit: cover;
            border-radius: 22px;
            box-shadow: 0 20px 40px -10px rgba(15, 23, 42, 0.18);
            display: block;
        }

        /* 5 Pillars */
        .why-vol-pro {
            text-align: center;
            margin-bottom: 70px;
        }

        .why-5-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 20px;
            margin-top: 36px;
        }

        .why-col-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 28px 18px;
            text-align: center;
            transition: all 0.25s ease;
        }

        .why-col-box:hover {
            transform: translateY(-4px);
            border-color: #6ee7b7;
            box-shadow: 0 10px 24px -4px rgba(16, 185, 129, 0.1);
        }

        .why-icon-bubble {
            width: 52px;
            height: 52px;
            border-radius: 16px;
            background: #ecfdf5;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto 16px;
        }

        .why-col-box h4 {
            font-size: 15px;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .why-col-box p {
            font-size: 12.5px;
            color: #64748b;
            line-height: 1.4;
        }

        /* 4 Roles */
        .roles-grid-pro {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-top: 36px;
            margin-bottom: 70px;
        }

        .role-tile-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
            transition: all 0.25s ease;
            display: flex;
            flex-direction: column;
        }

        .role-tile-pro:hover {
            transform: translateY(-5px);
            border-color: #6ee7b7;
            box-shadow: 0 14px 28px -4px rgba(16, 185, 129, 0.12);
        }

        .role-tile-pro img {
            width: 100%;
            height: 170px;
            object-fit: cover;
        }

        .role-tile-body {
            padding: 22px;
            display: flex;
            flex-direction: column;
            flex: 1;
            justify-content: space-between;
        }

        .role-tile-title {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .role-tile-desc {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 20px;
            line-height: 1.5;
        }

        .btn-role-enroll {
            background: #ecfdf5;
            color: #047857;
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

        .btn-role-enroll:hover {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
        }

        @media (max-width: 992px) {
            .vol-hero-card { grid-template-columns: 1fr; }
            .why-5-grid { grid-template-columns: repeat(2, 1fr); }
            .roles-grid-pro { grid-template-columns: 1fr 1fr; }
        }

        @media (max-width: 600px) {
            .why-5-grid { grid-template-columns: 1fr; }
            .roles-grid-pro { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="vol-page-pro">
        <!-- Hero -->
        <section class="vol-hero-card">
            <div>
                <span class="v-tag">Community Action</span>
                <h1>Be the Reason<br />Someone Smiles Today.</h1>
                <p>
                    Giving just two hours on your weekend can rescue hundreds of banquet servings and ensure that vulnerable children and elders in your neighborhood sleep with full, nourished bellies.
                </p>

                <div class="vol-stats-badge-row">
                    <div class="vs-pill">
                        <i class="fa-solid fa-users"></i>
                        <div>
                            <div class="vs-val"><asp:Literal ID="litTotalVolunteers" runat="server" Text="1"></asp:Literal>+</div>
                            <div class="vs-lbl">Verified Fleet Captains</div>
                        </div>
                    </div>
                    <div class="vs-pill">
                        <i class="fa-solid fa-city"></i>
                        <div>
                            <div class="vs-val">120+</div>
                            <div class="vs-lbl">City Chapters</div>
                        </div>
                    </div>
                    <div class="vs-pill">
                        <i class="fa-solid fa-medal"></i>
                        <div>
                            <div class="vs-val">100%</div>
                            <div class="vs-lbl">Recognition Certified</div>
                        </div>
                    </div>
                </div>
            </div>
            <div>
                <img src="Images/hero-volunteer.jpg" alt="Poshiva Volunteer Fleet" class="hero-vol-photo" />
            </div>
        </section>

        <!-- Why Volunteer -->
        <section class="why-vol-pro">
            <span class="v-tag">Benefits of Joining</span>
            <h2 style="font-size:34px; color:#064e3b; font-weight:800;">Make an Impact. Grow Together.</h2>
            <div class="why-5-grid">
                <div class="why-col-box">
                    <div class="why-icon-bubble"><i class="fa-solid fa-heart-pulse"></i></div>
                    <h4>Create Real Impact</h4>
                    <p>Witness the direct joy of delivering warm meals to orphanages and night shelters.</p>
                </div>
                <div class="why-col-box">
                    <div class="why-icon-bubble"><i class="fa-solid fa-graduation-cap"></i></div>
                    <h4>Learn & Grow</h4>
                    <p>Gain crisis logistics, community leadership, and cold-chain food management skills.</p>
                </div>
                <div class="why-col-box">
                    <div class="why-icon-bubble"><i class="fa-solid fa-people-roof"></i></div>
                    <h4>Meet Like-Minded</h4>
                    <p>Connect with a passionate community of changemakers, chefs, and student leaders.</p>
                </div>
                <div class="why-col-box">
                    <div class="why-icon-bubble"><i class="fa-regular fa-calendar-check"></i></div>
                    <h4>Flexible Scheduling</h4>
                    <p>Choose when you volunteer through the portal — whether 1 hour or 5 hours a week.</p>
                </div>
                <div class="why-col-box">
                    <div class="why-icon-bubble"><i class="fa-solid fa-certificate"></i></div>
                    <h4>Get Recognized</h4>
                    <p>Receive official volunteer service hours certificates recognized by universities and employers.</p>
                </div>
            </div>
        </section>

        <!-- 4 Roles -->
        <section>
            <div style="text-align:center;">
                <span class="v-tag">Open Opportunities</span>
                <h2 style="font-size:34px; color:#064e3b; font-weight:800;">Find Your Calling in the Food Rescue Fleet</h2>
            </div>

            <div class="roles-grid-pro">
                <div class="role-tile-pro">
                    <img src="Images/delivery-van.jpg" alt="Food Pickup & Transit" />
                    <div class="role-tile-body">
                        <div>
                            <div class="role-tile-title">Pickup & Transit Captain</div>
                            <div class="role-tile-desc">Collect packaged meals from banquet halls and caterers, verify temperature, and transport safely to NGO kitchens.</div>
                        </div>
                        <button type="button" class="btn-role-enroll" onclick="enrollRole('Pickup & Transit Captain')">
                            Join Fleet &rarr;
                        </button>
                    </div>
                </div>

                <div class="role-tile-pro">
                    <img src="Images/food-fruits.jpg" alt="Meal Distribution Volunteer" />
                    <div class="role-tile-body">
                        <div>
                            <div class="role-tile-title">Distribution Coordinator</div>
                            <div class="role-tile-desc">Assist partner NGOs in portioning, serving, and organizing community meal distributions with warmth and dignity.</div>
                        </div>
                        <button type="button" class="btn-role-enroll" onclick="enrollRole('Distribution Coordinator')">
                            Join Fleet &rarr;
                        </button>
                    </div>
                </div>

                <div class="role-tile-pro">
                    <img src="Images/hero-about.jpg" alt="Community Outreach Leader" />
                    <div class="role-tile-body">
                        <div>
                            <div class="role-tile-title">Community Ambassador</div>
                            <div class="role-tile-desc">Enroll local wedding banquets, colleges, and restaurants into the POSHIVA zero-waste donor pledge.</div>
                        </div>
                        <button type="button" class="btn-role-enroll" onclick="enrollRole('Community Ambassador')">
                            Join Fleet &rarr;
                        </button>
                    </div>
                </div>

                <div class="role-tile-pro">
                    <img src="Images/hero-contact.jpg" alt="Digital Dispatch Volunteer" />
                    <div class="role-tile-body">
                        <div>
                            <div class="role-tile-title">Digital Dispatch Officer</div>
                            <div class="role-tile-desc">Coordinate emergency donor alerts, match surplus notifications with nearby shelters, and manage live rescue desks online.</div>
                        </div>
                        <button type="button" class="btn-role-enroll" onclick="enrollRole('Digital Dispatch Officer')">
                            Join Fleet &rarr;
                        </button>
                    </div>
                </div>
            </div>
        </section>
        <!-- Volunteer Application Form -->
        <section id="volunteerApplySection" style="margin-top:52px; background:#ffffff; border:1px solid #e2e8f0; border-radius:24px; padding:36px 40px; box-shadow:0 8px 24px rgba(15,23,42,0.04);">
            <div style="margin-bottom:24px;">
                <span class="v-tag">Onboarding Pipeline</span>
                <h2 style="font-size:28px; color:#064e3b; font-weight:800;">Apply to Join the Rescue Fleet</h2>
                <p style="font-size:14px; color:#64748b;">Submit your availability and vehicle details. Applications are persisted directly to the POSHIVA Volunteer Onboarding Queue.</p>
            </div>

            <asp:Panel ID="pnlVolunteerSuccess" runat="server" Visible="false"
                style="background:#ecfdf5; border:1px solid #a7f3d0; color:#064e3b; padding:16px 20px; border-radius:12px; margin-bottom:20px; font-weight:600; font-size:14px;">
                <i class="fa-solid fa-circle-check" style="color:#10b981;"></i> Your volunteer application has been submitted! Our fleet coordinator will review it shortly.
            </asp:Panel>

            <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px; margin-bottom:16px;">
                <div>
                    <label style="font-size:13px; font-weight:700; color:#334155; display:block; margin-bottom:6px;">Preferred Role *</label>
                    <asp:DropDownList ID="ddlPreferredRole" runat="server" style="width:100%; padding:11px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px; background:#fff;">
                        <asp:ListItem Value="Pickup & Transit Captain">Pickup &amp; Transit Captain</asp:ListItem>
                        <asp:ListItem Value="Distribution Coordinator">Distribution Coordinator</asp:ListItem>
                        <asp:ListItem Value="Community Ambassador">Community Ambassador</asp:ListItem>
                        <asp:ListItem Value="Digital Dispatch Officer">Digital Dispatch Officer</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div>
                    <label style="font-size:13px; font-weight:700; color:#334155; display:block; margin-bottom:6px;">Weekly Availability (Hours) *</label>
                    <asp:TextBox ID="txtWeeklyHours" runat="server" TextMode="Number" Text="6" style="width:100%; padding:11px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px;"></asp:TextBox>
                </div>
            </div>

            <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px; margin-bottom:16px;">
                <div>
                    <label style="font-size:13px; font-weight:700; color:#334155; display:block; margin-bottom:6px;">Vehicle Type (Optional)</label>
                    <asp:TextBox ID="txtVehicleType" runat="server" placeholder="e.g. Hatchback / Two-Wheeler / Van" style="width:100%; padding:11px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px;"></asp:TextBox>
                </div>
                <div>
                    <label style="font-size:13px; font-weight:700; color:#334155; display:block; margin-bottom:6px;">Driving License Number (Optional)</label>
                    <asp:TextBox ID="txtLicenseNumber" runat="server" placeholder="e.g. DL-GJ01202000123" style="width:100%; padding:11px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px;"></asp:TextBox>
                </div>
            </div>

            <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px; margin-bottom:16px;">
                <div>
                    <label style="font-size:13px; font-weight:700; color:#334155; display:block; margin-bottom:6px;">Emergency Contact Name *</label>
                    <asp:TextBox ID="txtEmergencyName" runat="server" placeholder="Full name" style="width:100%; padding:11px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmergName" runat="server" ControlToValidate="txtEmergencyName" ErrorMessage="Emergency contact name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgVol" />
                </div>
                <div>
                    <label style="font-size:13px; font-weight:700; color:#334155; display:block; margin-bottom:6px;">Emergency Contact Phone *</label>
                    <asp:TextBox ID="txtEmergencyPhone" runat="server" placeholder="+91 98765 43210" style="width:100%; padding:11px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmergPhone" runat="server" ControlToValidate="txtEmergencyPhone" ErrorMessage="Emergency contact phone is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgVol" />
                </div>
            </div>

            <div style="margin-bottom:18px;">
                <label style="font-size:13.5px; color:#334155; display:inline-flex; align-items:center; gap:8px;">
                    <asp:CheckBox ID="chkHasVehicle" runat="server" Checked="true" /> I have access to a personal vehicle for food rescue pickups
                </label>
            </div>

            <asp:Button ID="btnSubmitVolunteer" runat="server" Text="Submit Volunteer Application" CssClass="btn-header-cta"
                style="padding:13px 28px; font-size:14.5px;" ValidationGroup="vgVol" OnClick="BtnSubmitVolunteer_Click" />
        </section>
    </div>

    <!-- Client-Side Enrollment Script -->
    <script type="text/javascript">
        function enrollRole(roleName) {
            var ddl = document.getElementById('<%= ddlPreferredRole.ClientID %>');
            if (ddl) {
                for (var i = 0; i < ddl.options.length; i++) {
                    if (ddl.options[i].value === roleName) {
                        ddl.selectedIndex = i;
                        break;
                    }
                }
            }
            var sec = document.getElementById('volunteerApplySection');
            if (sec) sec.scrollIntoView({ behavior: 'smooth' });
        }
    </script>
</asp:Content>
