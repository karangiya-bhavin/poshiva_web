<%@ Page Title="Contact Our Team" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Contact Page itself -->
    <style type="text/css">
        .contact-page {
            max-width: 1240px;
            margin: 0 auto;
            padding: 40px 20px 80px;
        }

        /* Hero */
        .contact-hero-pro {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);
            border-radius: 24px;
            padding: 48px;
            margin-bottom: 50px;
            border: 1.5px solid #a7f3d0;
            box-shadow: 0 12px 30px -5px rgba(16, 185, 129, 0.1);
        }

        .c-tag {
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

        .contact-hero-pro h1 {
            font-size: 44px;
            line-height: 1.15;
            color: #064e3b;
            margin-bottom: 16px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .contact-hero-pro p {
            font-size: 16.5px;
            color: #475569;
            margin-bottom: 28px;
            line-height: 1.6;
        }

        .response-stat-box {
            display: inline-flex;
            align-items: center;
            gap: 14px;
            background: #ffffff;
            padding: 12px 22px;
            border-radius: 14px;
            border: 1px solid #cbd5e1;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
        }

        .response-stat-box i {
            color: #10b981;
            font-size: 24px;
        }

        .hero-img-box {
            position: relative;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 20px 40px -10px rgba(15, 23, 42, 0.18);
        }

        .hero-img-box img {
            width: 100%;
            height: 360px;
            object-fit: cover;
            display: block;
        }

        /* 5 Quick Contact Cards */
        .c-grid-5 {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 20px;
            margin-bottom: 60px;
        }

        .c-card-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 26px 20px;
            text-align: center;
            transition: all 0.25s ease;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03);
        }

        .c-card-pro:hover {
            transform: translateY(-4px);
            border-color: #6ee7b7;
            box-shadow: 0 12px 24px -4px rgba(16, 185, 129, 0.12);
        }

        .c-icon-circle {
            width: 52px;
            height: 52px;
            border-radius: 16px;
            background: #ecfdf5;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            font-size: 22px;
        }

        .c-card-pro h3 {
            font-size: 16px;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .c-card-pro p {
            font-size: 13px;
            color: #64748b;
            line-height: 1.4;
        }

        .btn-live-chat-link {
            display: inline-block;
            margin-top: 10px;
            font-size: 13px;
            font-weight: 700;
            color: #10b981;
            cursor: pointer;
        }

        /* Form + Info Panel */
        .contact-layout-pro {
            display: grid;
            grid-template-columns: 1.6fr 1fr;
            gap: 36px;
            margin-bottom: 70px;
        }

        .form-card-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.04);
        }

        .form-card-pro h3 {
            font-size: 26px;
            color: #064e3b;
            margin-bottom: 6px;
            font-weight: 800;
        }

        .form-sub {
            color: #64748b;
            font-size: 14.5px;
            margin-bottom: 28px;
        }

        .f-group-pro {
            margin-bottom: 20px;
        }

        .f-row-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .f-label-pro {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
        }

        .f-input-pro, .f-select-pro, .f-textarea-pro {
            width: 100%;
            padding: 12px 16px;
            font-size: 14px;
            border: 1.5px solid #cbd5e1;
            border-radius: 10px;
            background: #f8fafc;
            color: #0f172a;
            outline: none;
            transition: all 0.2s;
        }

        .f-input-pro:focus, .f-select-pro:focus, .f-textarea-pro:focus {
            border-color: #10b981;
            background: #ffffff;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.15);
        }

        .f-textarea-pro {
            min-height: 130px;
            resize: vertical;
        }

        .btn-send-message {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 13px 32px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.2s;
        }

        .btn-send-message:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(16, 185, 129, 0.4);
        }

        .info-side-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.04);
        }

        .info-side-card h3 {
            font-size: 22px;
            color: #064e3b;
            margin-bottom: 24px;
            font-weight: 800;
        }

        .svc-item {
            display: flex;
            gap: 16px;
            margin-bottom: 24px;
        }

        .svc-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: #ecfdf5;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            flex-shrink: 0;
        }

        .svc-item h4 {
            font-size: 15px;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .svc-item p {
            font-size: 13px;
            color: #64748b;
            line-height: 1.4;
        }

        /* FAQ */
        .faq-wrap-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 48px;
            margin-bottom: 60px;
        }

        .faq-item-pro {
            border: 1.5px solid #e2e8f0;
            border-radius: 14px;
            margin-bottom: 14px;
            overflow: hidden;
            transition: all 0.2s;
        }

        .faq-item-pro.active {
            border-color: #6ee7b7;
            box-shadow: 0 4px 14px rgba(16, 185, 129, 0.08);
        }

        .faq-q-bar {
            padding: 18px 22px;
            font-size: 15.5px;
            font-weight: 700;
            color: #0f172a;
            display: flex;
            justify-content: space-between;
            align-items: center;
            cursor: pointer;
            background: #fafbfc;
        }

        .faq-item-pro.active .faq-q-bar {
            background: #ecfdf5;
            color: #064e3b;
        }

        .faq-ans-body {
            padding: 20px 22px;
            font-size: 14px;
            color: #475569;
            line-height: 1.6;
            display: none;
            background: #ffffff;
        }

        .faq-item-pro.active .faq-ans-body {
            display: block;
        }

        /* Map */
        .map-card-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 24px;
            position: relative;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.04);
        }

        .map-surface {
            height: 280px;
            border-radius: 16px;
            background: #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            background-image: radial-gradient(#cbd5e1 2px, transparent 2px), radial-gradient(#cbd5e1 2px, #f1f5f9 2px);
            background-size: 28px 28px;
            background-position: 0 0, 14px 14px;
        }

        .hq-pin-box {
            background: #ffffff;
            border: 1.5px solid #10b981;
            border-radius: 16px;
            padding: 18px 24px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 14px 30px rgba(0, 0, 0, 0.12);
            max-width: 420px;
        }

        .hq-pin-box i {
            font-size: 30px;
            color: #10b981;
        }

        @media (max-width: 992px) {
            .contact-hero-pro { grid-template-columns: 1fr; }
            .c-grid-5 { grid-template-columns: repeat(2, 1fr); }
            .contact-layout-pro { grid-template-columns: 1fr; }
            .f-row-2 { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contact-page">
        <!-- Hero -->
        <section class="contact-hero-pro">
            <div>
                <span class="c-tag">Dedicated Response Desk</span>
                <h1>We're Here to Help.<br />Let's Connect for a Better Tomorrow.</h1>
                <p>Have questions on food donation logistics, NGO verification, or corporate CSR partnerships? Our dedicated food rescue coordinators are ready to support you.</p>
                <div class="response-stat-box">
                    <i class="fa-solid fa-headset"></i>
                    <div>
                        <div style="font-size:11px; text-transform:uppercase; color:#64748b; font-weight:700;">Average Response Time</div>
                        <div style="font-size:14.5px; font-weight:800; color:#064e3b;">Within 2 to 4 business hours</div>
                    </div>
                </div>
            </div>
            <div class="hero-img-box">
                <img src="Images/hero-contact.jpg" alt="Poshiva Support Coordination" />
            </div>
        </section>

        <!-- 5 Channels -->
        <div class="c-grid-5">
            <div class="c-card-pro">
                <div class="c-icon-circle"><i class="fa-regular fa-envelope"></i></div>
                <h3>Email Support</h3>
                <p>support@poshiva.org</p>
                <a href="mailto:support@poshiva.org" class="btn-live-chat-link">Write to Us &rarr;</a>
            </div>
            <div class="c-card-pro">
                <div class="c-icon-circle"><i class="fa-solid fa-phone"></i></div>
                <h3>Helpline</h3>
                <p>+91 89765 43210</p>
                <a href="tel:18007674482" class="btn-live-chat-link">Call Free &rarr;</a>
            </div>
            <div class="c-card-pro">
                <div class="c-icon-circle"><i class="fa-solid fa-location-dot"></i></div>
                <h3>Headquarters</h3>
                <p>Ahmedabad, Gujarat</p>
                <span style="font-size:12px; color:#10b981; font-weight:600; display:block; margin-top:8px;">Open for visits</span>
            </div>
            <div class="c-card-pro">
                <div class="c-icon-circle"><i class="fa-regular fa-clock"></i></div>
                <h3>Office Hours</h3>
                <p>Mon - Sat (9AM - 6PM)</p>
                <span style="font-size:12px; color:#64748b; display:block; margin-top:8px;">Sun: Hotline Only</span>
            </div>
            <div class="c-card-pro">
                <div class="c-icon-circle"><i class="fa-regular fa-comments"></i></div>
                <h3>Live Chat</h3>
                <p>Talk with coordinators</p>
                <span class="btn-live-chat-link" onclick="startLiveChat()">Start Chat &rarr;</span>
            </div>
        </div>

        <!-- Form + Side Details -->
        <div class="contact-layout-pro">
            <div class="form-card-pro">
                <h3>Send Us an Official Message</h3>
                <p class="form-sub">Please fill out this form and our team will get in touch with you.</p>

                <!-- Server-Side Success Message -->
                <asp:Panel ID="pnlSuccess" runat="server" Visible="false" style="background:#ecfdf5; border:1.5px solid #a7f3d0; color:#064e3b; padding:16px 20px; border-radius:12px; margin-bottom:24px; font-weight:600; display:flex; align-items:center; gap:12px;">
                    <i class="fa-solid fa-circle-check" style="font-size:24px; color:#10b981;"></i>
                    <div>Thank you! Your inquiry has been received. Ticket #POSH-2026 has been generated.</div>
                </asp:Panel>

                <div class="f-row-2">
                    <div class="f-group-pro">
                        <label class="f-label-pro" for="<%= txtName.ClientID %>">Full Name *</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="f-input-pro" placeholder="e.g. Ramesh Patel"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Full Name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgContact"></asp:RequiredFieldValidator>
                    </div>

                    <div class="f-group-pro">
                        <label class="f-label-pro" for="<%= txtEmail.ClientID %>">Business / Personal Email *</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="f-input-pro" placeholder="e.g. ramesh@example.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgContact"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" ErrorMessage="Valid email address required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgContact"></asp:RegularExpressionValidator>
                    </div>
                </div>

                <div class="f-group-pro">
                    <label class="f-label-pro" for="<%= ddlSubject.ClientID %>">Department / Inquiry Category *</label>
                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="f-select-pro">
                        <asp:ListItem Value="" Text="Select inquiry category..."></asp:ListItem>
                        <asp:ListItem Value="Donation" Text="Surplus Food Donation Coordination"></asp:ListItem>
                        <asp:ListItem Value="NGO" Text="NGO Registration & On-Boarding"></asp:ListItem>
                        <asp:ListItem Value="CSR" Text="Corporate CSR & Fleet Partnerships"></asp:ListItem>
                        <asp:ListItem Value="Volunteer" Text="Volunteering & Student Chapters"></asp:ListItem>
                        <asp:ListItem Value="General" Text="General Inquiries"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="ddlSubject" InitialValue="" ErrorMessage="Please select a category" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgContact"></asp:RequiredFieldValidator>
                </div>

                <div class="f-group-pro">
                    <label class="f-label-pro" for="<%= txtMessage.ClientID %>">Message Details *</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="f-textarea-pro" placeholder="Tell us how we can assist you..."></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="Message cannot be empty" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgContact"></asp:RequiredFieldValidator>
                </div>

                <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px;">
                    <div style="font-size:12.5px; color:#64748b; display:flex; align-items:center; gap:6px;">
                        <i class="fa-solid fa-lock" style="color:#10b981;"></i> Your personal data is encrypted and confidential.
                    </div>
                    <asp:Button ID="btnSendMessage" runat="server" Text="Submit Inquiry" CssClass="btn-send-message" ValidationGroup="vgContact" OnClick="btnSendMessage_Click" />
                </div>
            </div>

            <!-- Side Panel -->
            <div class="info-side-card">
                <h3>Priority Inquiries</h3>
                <div class="svc-item">
                    <div class="svc-icon"><i class="fa-solid fa-handshake"></i></div>
                    <div>
                        <h4>Partnership & Collaboration</h4>
                        <p>Join forces with POSHIVA for CSR allocation and large-scale zero-waste banqueting initiatives.</p>
                    </div>
                </div>

                <div class="svc-item">
                    <div class="svc-icon"><i class="fa-solid fa-building-ngo"></i></div>
                    <div>
                        <h4>NGO Registration Fast-Track</h4>
                        <p>Need urgent verification for your orphanage or shelter? Get documented within 24 hours.</p>
                    </div>
                </div>

                <div class="svc-item">
                    <div class="svc-icon"><i class="fa-solid fa-truck"></i></div>
                    <div>
                        <h4>Emergency Banquet Food Relief</h4>
                        <p>Have surplus food from an event finishing tonight? Call our 24x7 emergency line directly.</p>
                    </div>
                </div>

                <div class="svc-item">
                    <div class="svc-icon"><i class="fa-solid fa-shield-halved"></i></div>
                    <div>
                        <h4>Food Safety Auditing</h4>
                        <p>All partner kitchens adhere to FSSAI guidelines for hygiene and temperature maintenance.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- FAQ -->
        <div class="faq-wrap-pro">
            <div style="text-align:center; max-width:650px; margin: 0 auto 36px;">
                <span class="c-tag">Knowledge Base</span>
                <h2 style="font-size:32px; color:#064e3b; font-weight:800;">Frequently Asked Questions</h2>
                <p style="color:#64748b; font-size:14.5px;">Everything you need to know about food rescue, safety compliance, and donations</p>
            </div>

            <div class="faq-item-pro active">
                <div class="faq-q-bar" onclick="toggleFaqPro(this)">
                    <span>How can I donate surplus food through POSHIVA?</span>
                    <i class="fa-solid fa-chevron-down"></i>
                </div>
                <div class="faq-ans-body">
                    Simply click "Donate Food", provide the food type, servings, and your address. Nearby verified NGOs are instantly alerted, and a certified volunteer collects the package in temperature-controlled crates within 60 to 90 minutes.
                </div>
            </div>

            <div class="faq-item-pro">
                <div class="faq-q-bar" onclick="toggleFaqPro(this)">
                    <span>Who qualifies to register as an NGO on POSHIVA?</span>
                    <i class="fa-solid fa-chevron-down"></i>
                </div>
                <div class="faq-ans-body">
                    Any registered non-profit trust, society, or Section 8 company in India with verified 80G/12A certificates and active community feeding or shelter operations can apply for accredited access.
                </div>
            </div>

            <div class="faq-item-pro">
                <div class="faq-q-bar" onclick="toggleFaqPro(this)">
                    <span>How is food quality and hygiene ensured?</span>
                    <i class="fa-solid fa-chevron-down"></i>
                </div>
                <div class="faq-ans-body">
                    Our field coordinators inspect food temperature, smell, and visual hygiene before accepting any parcel. Only food prepared within permissible shelf-life hours is transferred per FSSAI food donation guidelines.
                </div>
            </div>

            <div class="faq-item-pro">
                <div class="faq-q-bar" onclick="toggleFaqPro(this)">
                    <span>Is there any charge or subscription fee?</span>
                    <i class="fa-solid fa-chevron-down"></i>
                </div>
                <div class="faq-ans-body">
                    No. POSHIVA is 100% free for donors, volunteers, and accredited non-profit organizations. All operational logistics are supported through philanthropic grants and corporate CSR initiatives.
                </div>
            </div>
        </div>

        <!-- Map -->
        <div class="map-card-pro">
            <div class="map-surface">
                <div class="hq-pin-box">
                    <i class="fa-solid fa-location-dot"></i>
                    <div>
                        <div style="font-size:15px; font-weight:800; color:#064e3b;">POSHIVA National Operations Hub</div>
                        <div style="font-size:13px; color:#475569;">Ashram Road, Ahmedabad, Gujarat, India - 380001</div>
                        <div style="font-size:12px; color:#10b981; font-weight:700; margin-top:4px;"> Monitored 24/7 Operations Control</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Client-Side FAQ & Live Chat Script -->
    <script type="text/javascript">
        function toggleFaqPro(bar) {
            var item = bar.parentElement;
            item.classList.toggle('active');
        }

        function startLiveChat() {
            showToast('Live Support Connected', 'Agent Sneha from POSHIVA Response Desk is online. How may we assist you today?', 'info');
        }
    </script>
</asp:Content>
