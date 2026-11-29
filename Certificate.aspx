<%@ Page Title="80G Tax Exemption Certificate" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Certificate.aspx.cs" Inherits="Certificate" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .cert-page-wrap {
            max-width: 920px;
            margin: 36px auto 80px;
            padding: 0 20px;
        }

        .cert-toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            gap: 12px;
            flex-wrap: wrap;
        }

        .cert-paper {
            background: #ffffff;
            border: 2px solid #047857;
            border-radius: 20px;
            padding: 48px;
            box-shadow: 0 20px 45px -10px rgba(15, 23, 42, 0.1);
            position: relative;
            overflow: hidden;
        }

        .cert-paper::before {
            content: "";
            position: absolute;
            inset: 10px;
            border: 1.5px dashed #a7f3d0;
            border-radius: 14px;
            pointer-events: none;
        }

        .cert-head {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            border-bottom: 2px solid #ecfdf5;
            padding-bottom: 24px;
            margin-bottom: 28px;
            gap: 20px;
            flex-wrap: wrap;
        }

        .cert-title {
            font-size: 28px;
            color: #064e3b;
            font-weight: 800;
            margin-bottom: 4px;
        }

        .cert-meta-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin: 28px 0;
        }

        .cert-stat-box {
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            border-radius: 14px;
            padding: 18px;
            text-align: center;
        }

        .cert-stat-val {
            font-size: 24px;
            font-weight: 800;
            color: #047857;
        }

        .cert-stat-lbl {
            font-size: 12px;
            color: #475569;
            font-weight: 600;
            margin-top: 4px;
        }

        .cert-footer {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-top: 36px;
            padding-top: 24px;
            border-top: 1px solid #e2e8f0;
            gap: 20px;
            flex-wrap: wrap;
        }

        @media print {
            .site-header, .site-footer, .cert-toolbar, .skip-link {
                display: none !important;
            }
            body {
                background: #ffffff !important;
            }
            .cert-page-wrap {
                margin: 0;
                padding: 0;
                max-width: 100%;
            }
            .cert-paper {
                box-shadow: none;
            }
        }

        @media (max-width: 640px) {
            .cert-paper { padding: 28px 20px; }
            .cert-meta-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="cert-page-wrap">
        <div class="cert-toolbar">
            <a href="Profile.aspx" class="btn-header-outline">
                <i class="fa-solid fa-arrow-left"></i> Back to Profile
            </a>
            <div style="display:flex; gap:10px;">
                <a href="Dashboard.aspx" class="btn-header-outline">Dashboard</a>
                <button type="button" class="btn-header-cta" onclick="window.print()">
                    <i class="fa-solid fa-print"></i> Print / Save as PDF
                </button>
            </div>
        </div>

        <div class="cert-paper">
            <div class="cert-head">
                <div>
                    <img src="Images/logo.svg" alt="POSHIVA Logo" style="height:40px; margin-bottom:12px;" />
                    <div class="cert-title">Section 80G Food Rescue Certificate</div>
                    <div style="font-size:13.5px; color:#64748b;">Issued under Section 80G(5)(vi) &amp; 12A of the Income Tax Act</div>
                </div>
                <div style="text-align:right;">
                    <div style="font-size:12px; color:#64748b; text-transform:uppercase; font-weight:700;">Certificate ID</div>
                    <div style="font-size:16px; font-weight:800; color:#0f172a;"><asp:Literal ID="litCertNumber" runat="server" /></div>
                    <div style="font-size:12.5px; color:#64748b; margin-top:4px;">Issued: <asp:Literal ID="litIssuedDate" runat="server" /></div>
                </div>
            </div>

            <p style="font-size:15px; color:#334155; line-height:1.7;">
                This certifies that <strong><asp:Literal ID="litDonorName" runat="server" /></strong>
                (<asp:Literal ID="litDonorEmail" runat="server" />, <asp:Literal ID="litDonorCity" runat="server" />)
                is a verified contributor to the <strong>POSHIVA Foundation Food Rescue Network</strong>
                (Reg. Section 8 Not-For-Profit &bull; 80G Ref: <strong>80G-AHM-2025-9981</strong>).
            </p>

            <div class="cert-meta-grid">
                <div class="cert-stat-box">
                    <div class="cert-stat-val"><asp:Literal ID="litTotalMeals" runat="server" /></div>
                    <div class="cert-stat-lbl">Verified Meals Donated</div>
                </div>
                <div class="cert-stat-box">
                    <div class="cert-stat-val"><asp:Literal ID="litTotalKg" runat="server" /></div>
                    <div class="cert-stat-lbl">Surplus Food Rescued</div>
                </div>
                <div class="cert-stat-box">
                    <div class="cert-stat-val"><asp:Literal ID="litCo2Saved" runat="server" /></div>
                    <div class="cert-stat-lbl">CO2 Emissions Prevented</div>
                </div>
            </div>

            <p style="font-size:13.5px; color:#475569; line-height:1.6;">
                Total non-cancelled batches recorded: <strong><asp:Literal ID="litTotalBatches" runat="server" /></strong>.
                Estimated CSR &amp; 80G Fair-Market Contribution Value: <strong>&#8377;<asp:Literal ID="litEstimatedValue" runat="server" /></strong>
                (computed at &#8377;45 per rescued meal serving).
            </p>

            <div class="cert-footer">
                <div style="font-size:12px; color:#64748b;">
                    POSHIVA Foundation &bull; Ashram Road, Ahmedabad, Gujarat - 380001<br />
                    PAN: AABTP8821K &bull; FSSAI Food Rescue Compliance Partner
                </div>
                <div style="text-align:right;">
                    <div style="font-family:var(--font-heading); font-weight:800; color:#064e3b; font-size:15px;">Authorized Signatory</div>
                    <div style="font-size:12px; color:#64748b;">POSHIVA Compliance &amp; Audit Desk</div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
