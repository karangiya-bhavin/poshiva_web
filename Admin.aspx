<%@ Page Title="Verification Approvals" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Admin.aspx.cs" Inherits="Admin" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .approval-page { max-width: 1200px; margin: 36px auto 80px; padding: 0 20px; }
        .approval-header, .approval-card { background: #fff; border: 1px solid #e2e8f0; border-radius: 18px; box-shadow: 0 8px 24px rgba(15, 23, 42, .05); }
        .approval-header { padding: 28px 32px; margin-bottom: 22px; }
        .approval-header h1 { color: #064e3b; font-size: 28px; margin: 0 0 8px; }
        .approval-header p { color: #64748b; margin: 0; }
        .approval-counts { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px; margin-bottom: 22px; }
        .approval-count { padding: 20px 24px; background: #ecfdf5; border: 1px solid #a7f3d0; border-radius: 16px; color: #065f46; }
        .approval-count strong { display: block; font-size: 27px; margin-bottom: 3px; }
        .approval-card { padding: 24px; margin-bottom: 20px; }
        .approval-card h2 { color: #0f172a; font-size: 19px; margin: 0 0 16px; }
        .approval-table-scroll { overflow-x: auto; }
        .approval-table { width: 100%; border-collapse: collapse; text-align: left; }
        .approval-table th { padding: 11px 12px; color: #64748b; background: #f8fafc; font-size: 11px; text-transform: uppercase; }
        .approval-table td { padding: 13px 12px; border-bottom: 1px solid #f1f5f9; color: #334155; font-size: 13px; vertical-align: middle; }
        .approval-actions { display: flex; gap: 8px; white-space: nowrap; }
        .approval-btn { border: 0; border-radius: 8px; padding: 8px 11px; color: #fff; font-weight: 700; cursor: pointer; }
        .approval-accept { background: #059669; }
        .approval-reject { background: #dc2626; }
        .approval-status { color: #92400e; background: #fef3c7; border-radius: 999px; padding: 4px 9px; font-size: 11px; font-weight: 700; }
        .approval-empty { color: #64748b; text-align: center; padding: 24px; }
        @media (max-width: 680px) { .approval-counts { grid-template-columns: 1fr; } .approval-header { padding: 22px; } .approval-card { padding: 16px; } }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="approval-page">
        <div class="approval-header">
            <h1><i class="fa-solid fa-shield-halved"></i> Verification approvals</h1>
            <p>Review restaurant FSSAI and organization accreditation applications. Admin actions are limited to approving or rejecting applications.</p>
        </div>

        <div class="approval-counts">
            <div class="approval-count">
                <strong><asp:Literal ID="litPendingRestaurants" runat="server" Text="0"></asp:Literal></strong>
                FSSAI applications awaiting review
            </div>
            <div class="approval-count">
                <strong><asp:Literal ID="litPendingOrganizations" runat="server" Text="0"></asp:Literal></strong>
                Organization applications awaiting review
            </div>
        </div>

        <section class="approval-card">
            <h2><i class="fa-solid fa-store"></i> Restaurant FSSAI applications</h2>
            <div class="approval-table-scroll">
                <table class="approval-table">
                    <thead>
                        <tr><th>Business</th><th>FSSAI license</th><th>Applicant</th><th>Location</th><th>Status</th><th>Decision</th></tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptAdminRestaurants" runat="server" OnItemCommand="rptAdminRestaurants_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td><strong><%# Server.HtmlEncode(Convert.ToString(Eval("RestaurantName"))) %></strong></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("FssaiLicenseNumber"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("FullName"))) %><br /><%# Server.HtmlEncode(Convert.ToString(Eval("Email"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %>, <%# Server.HtmlEncode(Convert.ToString(Eval("State"))) %></td>
                                    <td><span class="approval-status"><%# Server.HtmlEncode(Convert.ToString(Eval("VerificationStatus"))) %></span></td>
                                    <td>
                                        <div class="approval-actions">
                                            <asp:LinkButton ID="btnApproveRestaurant" runat="server" CommandName="ApproveRestaurant" CommandArgument='<%# Eval("RestaurantId") %>' Visible='<%# string.Equals(Convert.ToString(Eval("VerificationStatus")), "Pending", StringComparison.OrdinalIgnoreCase) %>' CssClass="approval-btn approval-accept">Approve</asp:LinkButton>
                                            <asp:LinkButton ID="btnRejectRestaurant" runat="server" CommandName="RejectRestaurant" CommandArgument='<%# Eval("RestaurantId") %>' Visible='<%# string.Equals(Convert.ToString(Eval("VerificationStatus")), "Pending", StringComparison.OrdinalIgnoreCase) %>' CssClass="approval-btn approval-reject" OnClientClick="return confirm('Reject this FSSAI application?');">Reject</asp:LinkButton>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
                <asp:Panel ID="pnlNoRestaurants" runat="server" Visible="false" CssClass="approval-empty">No FSSAI applications have been submitted.</asp:Panel>
            </div>
        </section>

        <section class="approval-card">
            <h2><i class="fa-solid fa-building-ngo"></i> Organization accreditation applications</h2>
            <div class="approval-table-scroll">
                <table class="approval-table">
                    <thead>
                        <tr><th>Organization</th><th>Registration number</th><th>Location</th><th>Daily capacity</th><th>Tax proof</th><th>Decision</th></tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptAdminNgos" runat="server" OnItemCommand="rptAdminNgos_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td><strong><%# Server.HtmlEncode(Convert.ToString(Eval("OrganizationName"))) %></strong><br /><%# Server.HtmlEncode(Convert.ToString(Eval("OfficialEmail"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("RegistrationNumber"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("City"))) %>, <%# Server.HtmlEncode(Convert.ToString(Eval("State"))) %></td>
                                    <td><%# Eval("OperatingCapacityDailyMeals") %> meals/day</td>
                                    <td>
                                        <asp:HyperLink ID="lnkNgoTaxProof" runat="server"
                                            NavigateUrl='<%# "NGOTaxDocument.aspx?id=" + Eval("NGOId") %>'
                                            Visible='<%# !string.IsNullOrWhiteSpace(Convert.ToString(Eval("TaxExemptionDocumentPath"))) %>'
                                            Target="_blank">View document</asp:HyperLink>
                                        <asp:Label ID="lblNgoNoTaxProof" runat="server" Text="Not provided"
                                            Visible='<%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("TaxExemptionDocumentPath"))) %>' />
                                    </td>
                                    <td>
                                        <div class="approval-actions">
                                            <asp:LinkButton ID="btnVerifyNgo" runat="server" CommandName="ApproveOrganization" CommandArgument='<%# Eval("NGOId") %>' CssClass="approval-btn approval-accept">Approve</asp:LinkButton>
                                            <asp:LinkButton ID="btnRejectNgo" runat="server" CommandName="RejectOrganization" CommandArgument='<%# Eval("NGOId") %>' CssClass="approval-btn approval-reject" OnClientClick="return confirm('Reject this organization application?');">Reject</asp:LinkButton>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
                <asp:Panel ID="pnlNoOrganizations" runat="server" Visible="false" CssClass="approval-empty">No organization applications are awaiting review.</asp:Panel>
            </div>
        </section>

    </div>
</asp:Content>
