<%@ Page Title="Notification Center" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Notifications.aspx.cs" Inherits="Notifications" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Notifications Page itself -->
    <style type="text/css">
        .notif-container-pro {
            max-width: 1260px;
            margin: 28px auto 70px;
            padding: 0 20px;
        }

        .notif-layout-pro {
            display: grid;
            grid-template-columns: 250px 1fr;
            gap: 28px;
        }

        /* Sidebar */
        .dash-sidebar-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 24px 18px;
            display: flex;
            flex-direction: column;
            gap: 6px;
            height: fit-content;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.03);
        }

        .side-brand-pro {
            padding: 0 10px 18px;
            border-bottom: 1px solid #f1f5f9;
            margin-bottom: 12px;
        }

        .side-brand-pro p {
            font-size: 11.5px;
            color: #64748b;
            line-height: 1.3;
            margin-top: 4px;
        }

        .dash-nav-pill {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: 14px;
            font-size: 13.5px;
            font-weight: 600;
            color: #475569;
            transition: all 0.2s;
        }

        .dash-nav-pill i {
            font-size: 16px;
            width: 20px;
            text-align: center;
            color: #94a3b8;
        }

        .dash-nav-pill:hover, .dash-nav-pill.active {
            background: #ecfdf5;
            color: #064e3b;
        }

        .dash-nav-pill.active {
            border-left: 4px solid #10b981;
            font-weight: 700;
        }

        .dash-nav-pill.active i {
            color: #10b981;
        }

        /* Top Bar */
        .notif-topbar-pro {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 18px 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
            flex-wrap: wrap;
            gap: 16px;
        }

        .notif-title-left h2 {
            font-size: 22px;
            color: #064e3b;
            margin-bottom: 2px;
            font-weight: 800;
        }

        .notif-title-left p {
            font-size: 13px;
            color: #64748b;
        }

        .btn-mark-all-pro {
            background: #ffffff;
            border: 1.5px solid #cbd5e1;
            color: #334155;
            font-weight: 700;
            font-size: 13px;
            padding: 9px 18px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-mark-all-pro:hover {
            border-color: #10b981;
            color: #064e3b;
            background: #ecfdf5;
        }

        /* Inner Layout */
        .notif-split-canvas {
            display: grid;
            grid-template-columns: 240px 1fr;
            gap: 24px;
        }

        .notif-category-panel {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 18px;
            display: flex;
            flex-direction: column;
            gap: 6px;
            height: fit-content;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .notif-cat-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 11px 14px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 600;
            color: #475569;
            cursor: pointer;
            transition: all 0.2s;
        }

        .notif-cat-item:hover, .notif-cat-item.active {
            background: #ecfdf5;
            color: #064e3b;
        }

        .notif-counter-pill {
            background: #e2e8f0;
            color: #475569;
            font-size: 11px;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 9999px;
        }

        .notif-cat-item.active .notif-counter-pill {
            background: #10b981;
            color: #ffffff;
        }

        /* List Items */
        .notif-cards-list {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.03);
        }

        .notif-entry-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 20px 24px;
            border-bottom: 1px solid #f1f5f9;
            transition: background 0.2s;
            cursor: pointer;
        }

        .notif-entry-row:last-child {
            border-bottom: none;
        }

        .notif-entry-row:hover {
            background: #fafbfc;
        }

        .notif-entry-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .green-unread-dot {
            width: 8px;
            height: 8px;
            background: #10b981;
            border-radius: 50%;
            flex-shrink: 0;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.2);
        }

        .green-unread-dot.read {
            background: transparent;
            box-shadow: none;
        }

        .notif-symbol-wrap {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: #ecfdf5;
            color: #10b981;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }

        .notif-text-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 3px;
        }

        .notif-text-desc {
            font-size: 13px;
            color: #64748b;
        }

        .notif-time-ago {
            font-size: 12.5px;
            color: #94a3b8;
            white-space: nowrap;
            margin-left: 16px;
        }

        @media (max-width: 992px) {
            .notif-layout-pro { grid-template-columns: 1fr; }
            .notif-split-canvas { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="notif-container-pro">
        <div class="notif-layout-pro">
            <!-- Sidebar -->
            <aside class="dash-sidebar-pro">
                <div class="side-brand-pro">
                    <img src="Images/logo.svg" alt="Poshiva" style="height:34px;" />
                    <p>Food Rescue & Distribution Network</p>
                </div>

                <a href="Dashboard.aspx" class="dash-nav-pill"><i class="fa-solid fa-gauge-high"></i> Dashboard</a>
                <a href="Explore.aspx" class="dash-nav-pill"><i class="fa-solid fa-compass"></i> Explore Donations</a>
                <a href="Explore.aspx" class="dash-nav-pill"><i class="fa-solid fa-hand-holding-heart"></i> My Donations</a>
                <a href="Impact.aspx" class="dash-nav-pill"><i class="fa-solid fa-chart-line"></i> Impact Report</a>
                <a href="NGOs.aspx" class="dash-nav-pill"><i class="fa-solid fa-building-ngo"></i> Nearby NGOs</a>
                <a href="Notifications.aspx" class="dash-nav-pill active"><i class="fa-regular fa-bell"></i> Notifications</a>
                <a href="Contact.aspx" class="dash-nav-pill"><i class="fa-regular fa-circle-question"></i> Help & Support</a>
            </aside>

            <!-- Main Area -->
            <div>
                <!-- Topbar -->
                <div class="notif-topbar-pro">
                    <div class="notif-title-left">
                        <h2>Notification Center</h2>
                        <p>Real-time dispatches regarding your surplus food pickups, claims, and community impact.</p>
                    </div>

                    <asp:LinkButton ID="btnMarkAllRead" runat="server" CssClass="btn-mark-all-pro" OnClick="btnMarkAllRead_Click">
                        <i class="fa-solid fa-check-double"></i> Mark all as read
                    </asp:LinkButton>
                </div>

                <!-- Inner Split Canvas -->
                <div class="notif-split-canvas">
                    <div class="notif-category-panel">
                        <div class="notif-cat-item active" onclick="filterNotifs(this, 'all')">
                            <span><i class="fa-solid fa-inbox" style="margin-right:8px; color:#10b981;"></i> All</span>
                            <span class="notif-counter-pill"><asp:Literal ID="litCntAll" runat="server" Text="0"></asp:Literal></span>
                        </div>
                        <div class="notif-cat-item" onclick="filterNotifs(this, 'unread')">
                            <span><i class="fa-regular fa-envelope" style="margin-right:8px;"></i> Unread</span>
                            <span class="notif-counter-pill"><asp:Literal ID="litCntUnread" runat="server" Text="0"></asp:Literal></span>
                        </div>
                        <div class="notif-cat-item" onclick="filterNotifs(this, 'donation')">
                            <span><i class="fa-solid fa-bowl-food" style="margin-right:8px;"></i> Donations</span>
                            <span class="notif-counter-pill"><asp:Literal ID="litCntDonation" runat="server" Text="0"></asp:Literal></span>
                        </div>
                        <div class="notif-cat-item" onclick="filterNotifs(this, 'pickup')">
                            <span><i class="fa-solid fa-truck" style="margin-right:8px;"></i> Pickups</span>
                            <span class="notif-counter-pill"><asp:Literal ID="litCntPickup" runat="server" Text="0"></asp:Literal></span>
                        </div>
                        <div class="notif-cat-item" onclick="filterNotifs(this, 'impact')">
                            <span><i class="fa-solid fa-chart-line" style="margin-right:8px;"></i> Impact</span>
                            <span class="notif-counter-pill"><asp:Literal ID="litCntImpact" runat="server" Text="0"></asp:Literal></span>
                        </div>
                        <div class="notif-cat-item" onclick="filterNotifs(this, 'system')">
                            <span><i class="fa-solid fa-gear" style="margin-right:8px;"></i> System</span>
                            <span class="notif-counter-pill"><asp:Literal ID="litCntSystem" runat="server" Text="0"></asp:Literal></span>
                        </div>
                    </div>

                    <!-- Notification List -->
                    <div class="notif-cards-list" id="notifList">
                        <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
                            <ItemTemplate>
                                <div class="notif-entry-row"
                                     data-cat='<%# Convert.ToString(Eval("Category")).ToLowerInvariant() %>'
                                     data-unread='<%# Convert.ToBoolean(Eval("IsRead")) ? "false" : "true" %>'>
                                    <div class="notif-entry-left">
                                        <div class='<%# Convert.ToBoolean(Eval("IsRead")) ? "green-unread-dot read" : "green-unread-dot" %>'></div>
                                        <div class="notif-symbol-wrap"><i class='<%# GetCategoryIcon(Convert.ToString(Eval("Category"))) %>'></i></div>
                                        <div>
                                            <div class="notif-text-title"><%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %></div>
                                            <div class="notif-text-desc"><%# Server.HtmlEncode(Convert.ToString(Eval("Message"))) %></div>
                                        </div>
                                    </div>
                                    <div style="display:flex; align-items:center; gap:10px;">
                                        <span class="notif-time-ago"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM, hh:mm tt") %></span>
                                        <asp:LinkButton ID="btnReadOne" runat="server"
                                            CommandName="MarkRead"
                                            CommandArgument='<%# Eval("NotificationId") %>'
                                            Visible='<%# !Convert.ToBoolean(Eval("IsRead")) %>'
                                            style="font-size:11.5px; font-weight:700; color:#047857; background:#ecfdf5; border:1px solid #a7f3d0; padding:5px 10px; border-radius:8px; white-space:nowrap;">
                                            Mark Read
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlEmptyNotif" runat="server" Visible="false" style="text-align:center; padding:40px 20px; color:#64748b;">
                            <i class="fa-regular fa-bell-slash" style="font-size:28px; color:#94a3b8; margin-bottom:10px;"></i>
                            <div style="font-weight:700; color:#0f172a; margin-bottom:4px;">No notifications yet</div>
                            <div style="font-size:13px;">Updates about your food donations and rescue pickups will appear here.</div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Client-Side Script -->
    <script type="text/javascript">
        function filterNotifs(btn, cat) {
            document.querySelectorAll('.notif-cat-item').forEach(function(b) { b.classList.remove('active'); });
            btn.classList.add('active');

            var rows = document.querySelectorAll('.notif-entry-row');
            rows.forEach(function(r) {
                var rCat = r.getAttribute('data-cat');
                var isUnread = r.getAttribute('data-unread') === 'true';

                if (cat === 'all') {
                    r.style.display = 'flex';
                } else if (cat === 'unread') {
                    r.style.display = isUnread ? 'flex' : 'none';
                } else if (rCat === cat) {
                    r.style.display = 'flex';
                } else {
                    r.style.display = 'none';
                }
            });
        }
    </script>
</asp:Content>
