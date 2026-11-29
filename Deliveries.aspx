<%@ Page Title="Live Deliveries & Hygiene Audits" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Deliveries.aspx.cs" Inherits="Deliveries" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .deliv-wrap { max-width: 1280px; margin: 32px auto 80px; padding: 0 24px; }
        .deliv-head {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%);
            color: #fff; border-radius: 22px; padding: 32px 36px; margin-bottom: 28px;
            display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px;
        }
        .deliv-head h1 { color: #fff; font-size: 28px; margin-bottom: 6px; }
        .deliv-head p { color: #d1fae5; font-size: 14px; }
        .deliv-card {
            background: #fff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px 28px;
            margin-bottom: 24px; box-shadow: 0 4px 12px rgba(15, 23, 42, 0.03);
        }
        .deliv-card h3 { font-size: 18px; color: #064e3b; margin-bottom: 16px; display: flex; align-items: center; gap: 8px; }
        .deliv-table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        .deliv-table th {
            text-align: left; padding: 12px 14px; background: #f8fafc; color: #475569;
            font-size: 12px; text-transform: uppercase; letter-spacing: 0.4px; border-bottom: 1px solid #e2e8f0;
        }
        .deliv-table td { padding: 14px; border-bottom: 1px solid #f1f5f9; color: #1e293b; }
        .audit-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 14px; margin-bottom: 14px; }
        @media (max-width: 820px) { .audit-grid { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="deliv-wrap">
        <div class="deliv-head">
            <div>
                <h1><i class="fa-solid fa-truck-fast"></i> Rescue Fleet Deliveries &amp; FSSAI Audits</h1>
                <p>Live cold-chain pickup missions, volunteer dispatch telemetry, and food quality inspection logs.</p>
            </div>
            <div style="display:flex; gap:10px;">
                <a href="Explore.aspx" class="btn-header-outline" style="background:#fff; color:#064e3b;">Browse Food Feed</a>
                <a href="Dashboard.aspx" class="btn-header-cta">Back to Dashboard</a>
            </div>
        </div>

        <!-- Pickup Deliveries Table -->
        <div class="deliv-card">
            <h3><i class="fa-solid fa-route" style="color:#10b981;"></i> Active &amp; Completed Pickup Missions</h3>
            <div style="overflow-x:auto;">
                <table class="deliv-table">
                    <thead>
                        <tr>
                            <th>Mission</th>
                            <th>Food Batch</th>
                            <th>Recipient NGO</th>
                            <th>Volunteer &amp; Vehicle</th>
                            <th>Temp</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptDeliveries" runat="server" OnItemCommand="rptDeliveries_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td><strong>#DEL-<%# Eval("DeliveryId") %></strong></td>
                                    <td>
                                        <a href='FoodDetails.aspx?id=<%# Eval("DonationId") %>' style="color:#047857; font-weight:700;">
                                            <%# Server.HtmlEncode(Convert.ToString(Eval("FoodTitle"))) %>
                                        </a><br />
                                        <small style="color:#64748b;"><%# Eval("ServingsEstimated") %> servings &bull; <%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %></small>
                                    </td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("NgoName"))) %></td>
                                    <td>
                                        <strong><%# Server.HtmlEncode(Convert.ToString(Eval("DriverName"))) %></strong><br />
                                        <small style="color:#64748b;"><%# Server.HtmlEncode(Convert.ToString(Eval("VehicleRegistrationPlate"))) %></small>
                                    </td>
                                    <td><%# Eval("ObservedTemperatureCelsius") == DBNull.Value ? "N/A" : Eval("ObservedTemperatureCelsius") + " °C" %></td>
                                    <td>
                                        <span style="background:#ecfdf5; color:#047857; padding:4px 10px; border-radius:9999px; font-size:12px; font-weight:700;">
                                            <%# Server.HtmlEncode(Convert.ToString(Eval("DeliveryStatus"))) %>
                                        </span>
                                    </td>
                                    <td>
                                        <asp:LinkButton ID="btnPickedUp" runat="server" CommandName="MarkPickedUp" CommandArgument='<%# Eval("DeliveryId") %>'
                                            Visible='<%# CanManageFleet && (string.Equals(Convert.ToString(Eval("DeliveryStatus")), "Assigned", StringComparison.OrdinalIgnoreCase) || string.Equals(Convert.ToString(Eval("DeliveryStatus")), "Dispatched", StringComparison.OrdinalIgnoreCase)) %>'
                                            style="background:#0ea5e9; color:#fff; padding:6px 12px; border-radius:8px; font-size:12px; font-weight:700; margin-right:6px;">
                                            Picked Up
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnDelivered" runat="server" CommandName="MarkDelivered" CommandArgument='<%# Eval("DeliveryId") %>'
                                            Visible='<%# CanManageFleet && (string.Equals(Convert.ToString(Eval("DeliveryStatus")), "PickedUp", StringComparison.OrdinalIgnoreCase) || string.Equals(Convert.ToString(Eval("DeliveryStatus")), "InTransit", StringComparison.OrdinalIgnoreCase)) %>'
                                            style="background:#10b981; color:#fff; padding:6px 12px; border-radius:8px; font-size:12px; font-weight:700;">
                                            Mark Delivered
                                        </asp:LinkButton>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
                <asp:Panel ID="pnlEmptyDeliveries" runat="server" Visible="false" style="text-align:center; padding:24px; color:#64748b;">
                    No pickup deliveries recorded yet.
                </asp:Panel>
            </div>
        </div>

        <!-- Log FSSAI Quality Audit (Admin / Volunteer) -->
        <asp:Panel ID="pnlAuditForm" runat="server" CssClass="deliv-card">
            <h3><i class="fa-solid fa-clipboard-check" style="color:#10b981;"></i> Log New FSSAI Food Quality Audit</h3>
            <div class="audit-grid">
                <div>
                    <label style="font-size:12.5px; font-weight:700; display:block; margin-bottom:4px;">Donation Batch</label>
                    <asp:DropDownList ID="ddlAuditDonation" runat="server" style="width:100%; padding:10px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px;"></asp:DropDownList>
                </div>
                <div>
                    <label style="font-size:12.5px; font-weight:700; display:block; margin-bottom:4px;">Hygiene Score (1-10)</label>
                    <asp:DropDownList ID="ddlHygieneScore" runat="server" style="width:100%; padding:10px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px;">
                        <asp:ListItem Value="10" Selected="True">10 / 10 (Pristine)</asp:ListItem>
                        <asp:ListItem Value="9">9 / 10 (Excellent)</asp:ListItem>
                        <asp:ListItem Value="8">8 / 10 (Good)</asp:ListItem>
                        <asp:ListItem Value="7">7 / 10 (Acceptable)</asp:ListItem>
                        <asp:ListItem Value="5">5 / 10 (Needs Review)</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div>
                    <label style="font-size:12.5px; font-weight:700; display:block; margin-bottom:4px;">Overall Status</label>
                    <asp:DropDownList ID="ddlAuditStatus" runat="server" style="width:100%; padding:10px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px;">
                        <asp:ListItem Value="CertifiedFit" Selected="True">CertifiedFit</asp:ListItem>
                        <asp:ListItem Value="NeedsAttention">NeedsAttention</asp:ListItem>
                        <asp:ListItem Value="RejectedUnfit">RejectedUnfit</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div style="display:flex; gap:20px; flex-wrap:wrap; margin-bottom:14px; font-size:13.5px; color:#334155;">
                <label><asp:CheckBox ID="chkPackPass" runat="server" Checked="true" /> Sealed Packaging Pass</label>
                <label><asp:CheckBox ID="chkTempPass" runat="server" Checked="true" /> Temperature Safe Pass</label>
                <label><asp:CheckBox ID="chkSensoryPass" runat="server" Checked="true" /> Sensory &amp; Aroma Pass</label>
            </div>
            <div style="display:flex; gap:12px; flex-wrap:wrap;">
                <asp:TextBox ID="txtAuditRemarks" runat="server" placeholder="Inspection notes (e.g. Verified at 66°C in stainless steel chafers)"
                    style="flex:1; min-width:240px; padding:10px 14px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:13.5px;"></asp:TextBox>
                <asp:Button ID="btnSubmitAudit" runat="server" Text="Save Quality Audit" CssClass="btn-header-cta" OnClick="BtnSubmitAudit_Click" />
            </div>
        </asp:Panel>

        <!-- Quality Audits Table -->
        <div class="deliv-card">
            <h3><i class="fa-solid fa-shield-heart" style="color:#10b981;"></i> Recent FSSAI Hygiene &amp; Quality Audits</h3>
            <div style="overflow-x:auto;">
                <table class="deliv-table">
                    <thead>
                        <tr>
                            <th>Audit ID</th>
                            <th>Food Batch</th>
                            <th>Auditor</th>
                            <th>Score</th>
                            <th>Status</th>
                            <th>Remarks</th>
                            <th>Audited At</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptAudits" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><strong>#AUD-<%# Eval("AuditId") %></strong></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("FoodTitle"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("AuditorName"))) %></td>
                                    <td><strong><%# Eval("HygieneIntegrityScore") %> / 10</strong></td>
                                    <td>
                                        <span style="background:#ecfdf5; color:#047857; padding:4px 10px; border-radius:9999px; font-size:12px; font-weight:700;">
                                            <%# Server.HtmlEncode(Convert.ToString(Eval("OverallStatus"))) %>
                                        </span>
                                    </td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("AuditRemarks"))) %></td>
                                    <td><%# Convert.ToDateTime(Eval("AuditedAt")).ToString("dd MMM, hh:mm tt") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
                <asp:Panel ID="pnlEmptyAudits" runat="server" Visible="false" style="text-align:center; padding:24px; color:#64748b;">
                    No quality audits logged yet.
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
