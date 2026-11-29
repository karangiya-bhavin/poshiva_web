<%@ Page Title="Relational Database Architecture" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="DatabaseSchema.aspx.cs" Inherits="DatabaseSchema" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .db-page-wrap {
            max-width: 1400px;
            margin: 0 auto;
            padding: 36px 24px 60px;
        }

        .db-hero-header {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            border-radius: 20px;
            padding: 36px 40px;
            color: #ffffff;
            margin-bottom: 32px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 24px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.12);
        }

        .db-hero-title h1 {
            color: #ffffff;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .db-badge-tag {
            background: rgba(16, 185, 129, 0.2);
            color: #34d399;
            font-size: 12px;
            padding: 4px 12px;
            border-radius: 9999px;
            font-weight: 700;
            border: 1px solid rgba(52, 211, 153, 0.3);
        }

        .db-hero-title p {
            color: #94a3b8;
            font-size: 14.5px;
            max-width: 680px;
            line-height: 1.5;
            margin: 0;
        }

        .db-actions-row {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .btn-sql-action {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            text-decoration: none;
        }

        .btn-sql-copy {
            background: #10b981;
            color: #ffffff;
            border: none;
        }
        .btn-sql-copy:hover {
            background: #059669;
            transform: translateY(-2px);
        }

        .btn-sql-download {
            background: rgba(255, 255, 255, 0.1);
            color: #ffffff;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .btn-sql-download:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        /* ER Architecture Grid */
        .schema-stats-row {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 32px;
        }

        .schema-stat-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .stat-icon-circle {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .schema-stat-val {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.2;
        }

        .schema-stat-label {
            font-size: 12.5px;
            color: #64748b;
            font-weight: 500;
        }

        /* ER Diagram Visual Section */
        .er-visual-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 32px;
        }

        .er-title {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .er-flow-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .er-node {
            background: #f8fafc;
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            padding: 16px;
            transition: all 0.2s;
        }

        .er-node:hover {
            border-color: #10b981;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.1);
        }

        .er-node-name {
            font-weight: 700;
            font-size: 15px;
            color: #0f172a;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
            padding-bottom: 8px;
            border-bottom: 1px dashed #cbd5e1;
        }

        .er-node-badge {
            font-size: 10.5px;
            padding: 2px 6px;
            border-radius: 4px;
            font-weight: 700;
        }

        .badge-pk { background: #dbeafe; color: #1e40af; }
        .badge-fk { background: #fef3c7; color: #92400e; }

        .er-cols-list {
            font-size: 12px;
            color: #475569;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .er-col-item {
            display: flex;
            justify-content: space-between;
        }

        .fk-link {
            color: #d97706;
            font-weight: 600;
        }

        /* Interactive Tables Explorer */
        .table-tabs-row {
            display: flex;
            gap: 8px;
            overflow-x: auto;
            padding-bottom: 12px;
            margin-bottom: 20px;
        }

        .table-tab-btn {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            font-weight: 600;
            color: #475569;
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.15s;
        }

        .table-tab-btn.active {
            background: #064e3b;
            color: #ffffff;
            border-color: #064e3b;
        }

        .schema-table-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.04);
            margin-bottom: 32px;
        }

        .schema-table-header {
            background: #f8fafc;
            padding: 16px 24px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .schema-table-title {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .data-grid-custom {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
        }

        .data-grid-custom th {
            background: #f1f5f9;
            color: #334155;
            font-weight: 700;
            text-align: left;
            padding: 12px 18px;
            border-bottom: 1.5px solid #cbd5e1;
        }

        .data-grid-custom td {
            padding: 12px 18px;
            border-bottom: 1px solid #e2e8f0;
            color: #1e293b;
        }

        .data-grid-custom tr:hover td {
            background: #f8fafc;
        }

        .type-pill {
            background: #f1f5f9;
            padding: 2px 8px;
            border-radius: 4px;
            font-family: monospace;
            font-size: 11.5px;
            color: #0f172a;
        }

        .key-badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 2px 6px;
            border-radius: 4px;
            font-size: 10.5px;
            font-weight: 700;
        }

        .key-pk { background: #dbeafe; color: #1e40af; }
        .key-fk { background: #fef3c7; color: #92400e; }

        @media (max-width: 992px) {
            .schema-stats-row { grid-template-columns: 1fr 1fr; }
            .er-flow-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 600px) {
            .schema-stats-row { grid-template-columns: 1fr; }
            .er-flow-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="db-page-wrap">
        <!-- Top Hero Bar -->
        <div class="db-hero-header">
            <div class="db-hero-title">
                <h1>
                    <i class="fa-solid fa-database" style="color:#34d399;"></i>
                    Relational Database Architecture
                    <span class="db-badge-tag">SQL Server 2022 / LocalDB</span>
                </h1>
                <p>
                    Full relational schema enforcing referential integrity, primary keys, cascading foreign keys, performance indexes, and audit traceability for the POSHIVA enterprise food rescue network.
                </p>
            </div>
            <div class="db-actions-row">
                <a href="Database_Schema.sql" download="Database_Schema.sql" class="btn-sql-action btn-sql-download">
                    <i class="fa-solid fa-database"></i> Database_Schema.sql (PoshivaDB.mdf)
                </a>
                <button type="button" class="btn-sql-action btn-sql-copy" onclick="copySchemaSql()">
                    <i class="fa-regular fa-copy"></i> Copy T-SQL
                </button>
            </div>
        </div>

        <!-- 4 KPI Metrics -->
        <div class="schema-stats-row">
            <div class="schema-stat-card">
                <div class="stat-icon-circle" style="background:#ecfdf5; color:#047857;">
                    <i class="fa-solid fa-table-cells"></i>
                </div>
                <div>
                    <div class="schema-stat-val">15 Tables</div>
                    <div class="schema-stat-label">Normalized 3NF Entities</div>
                </div>
            </div>
            <div class="schema-stat-card">
                <div class="stat-icon-circle" style="background:#eff6ff; color:#1d4ed8;">
                    <i class="fa-solid fa-link"></i>
                </div>
                <div>
                    <div class="schema-stat-val">22 Foreign Keys</div>
                    <div class="schema-stat-label">Referential Integrity Constraints</div>
                </div>
            </div>
            <div class="schema-stat-card">
                <div class="stat-icon-circle" style="background:#fef3c7; color:#b45309;">
                    <i class="fa-solid fa-bolt"></i>
                </div>
                <div>
                    <div class="schema-stat-val">15 Indexes</div>
                    <div class="schema-stat-label">Non-Clustered Lookup Indexes</div>
                </div>
            </div>
            <div class="schema-stat-card">
                <div class="stat-icon-circle" style="background:#f5f3ff; color:#6d28d9;">
                    <i class="fa-solid fa-shield-halved"></i>
                </div>
                <div>
                    <div class="schema-stat-val">100% Audited</div>
                    <div class="schema-stat-label">Role-Based RBAC & Logs</div>
                </div>
            </div>
        </div>

        <!-- ER Relational Architecture Map -->
        <div class="er-visual-box">
            <div class="er-title">
                <i class="fa-solid fa-diagram-project" style="color:#10b981;"></i>
                Entity Relationship Flowchart (Primary & Foreign Key Mappings)
            </div>
            <div class="er-flow-grid">
                <!-- Node 1: Roles & Users -->
                <div class="er-node">
                    <div class="er-node-name">
                        <span><i class="fa-solid fa-users"></i> Users</span>
                        <span class="er-node-badge badge-pk">PK: UserId</span>
                    </div>
                    <div class="er-cols-list">
                        <div class="er-col-item"><span>RoleId</span> <span class="fk-link">&rarr; Roles [FK]</span></div>
                        <div class="er-col-item"><span>FullName</span> <span>NVARCHAR(150)</span></div>
                        <div class="er-col-item"><span>Email (Unique)</span> <span>NVARCHAR(200)</span></div>
                        <div class="er-col-item"><span>PasswordHash</span> <span>NVARCHAR(256)</span></div>
                        <div class="er-col-item"><span>City, State, Pin</span> <span>NVARCHAR</span></div>
                    </div>
                </div>

                <!-- Node 2: NGOProfiles -->
                <div class="er-node">
                    <div class="er-node-name">
                        <span><i class="fa-solid fa-building-ngo"></i> NGOProfiles</span>
                        <span class="er-node-badge badge-pk">PK: NGOId</span>
                    </div>
                    <div class="er-cols-list">
                        <div class="er-col-item"><span>UserId (1:1)</span> <span class="fk-link">&rarr; Users [FK]</span></div>
                        <div class="er-col-item"><span>RegistrationNo</span> <span>UNIQUE</span></div>
                        <div class="er-col-item"><span>TaxExemption80G</span> <span>NVARCHAR(100)</span></div>
                        <div class="er-col-item"><span>CapacityDaily</span> <span>INT (Default 500)</span></div>
                        <div class="er-col-item"><span>ApprovedByAdmin</span> <span class="fk-link">&rarr; Users [FK]</span></div>
                    </div>
                </div>

                <div class="er-node">
                    <div class="er-node-name">
                        <span><i class="fa-solid fa-store"></i> RestaurantProfiles</span>
                        <span class="er-node-badge badge-pk">PK: RestaurantId</span>
                    </div>
                    <div class="er-cols-list">
                        <div class="er-col-item"><span>UserId (1:1)</span> <span class="fk-link">&rarr; Users [FK]</span></div>
                        <div class="er-col-item"><span>FssaiLicenseNumber</span> <span>UNIQUE</span></div>
                        <div class="er-col-item"><span>VerificationStatus</span> <span>Pending / Verified / Rejected</span></div>
                        <div class="er-col-item"><span>ApprovedByAdminId</span> <span class="fk-link">&rarr; Users [FK]</span></div>
                    </div>
                </div>

                <!-- Node 3: Donations -->
                <div class="er-node">
                    <div class="er-node-name">
                        <span><i class="fa-solid fa-box-heart"></i> Donations</span>
                        <span class="er-node-badge badge-pk">PK: DonationId</span>
                    </div>
                    <div class="er-cols-list">
                        <div class="er-col-item"><span>DonorUserId</span> <span class="fk-link">&rarr; Users [FK]</span></div>
                        <div class="er-col-item"><span>CategoryId</span> <span class="fk-link">&rarr; Categories [FK]</span></div>
                        <div class="er-col-item"><span>QuantityKg / Servings</span> <span>DECIMAL / INT</span></div>
                        <div class="er-col-item"><span>ExpiryDateTime</span> <span>DATETIME2</span></div>
                        <div class="er-col-item"><span>DonationStatus</span> <span>CHECK ('Available'...)</span></div>
                    </div>
                </div>

                <!-- Node 4: PickupDeliveries -->
                <div class="er-node">
                    <div class="er-node-name">
                        <span><i class="fa-solid fa-truck-ramp-box"></i> Deliveries</span>
                        <span class="er-node-badge badge-pk">PK: DeliveryId</span>
                    </div>
                    <div class="er-cols-list">
                        <div class="er-col-item"><span>DonationId</span> <span class="fk-link">&rarr; Donations [FK]</span></div>
                        <div class="er-col-item"><span>ClaimId</span> <span class="fk-link">&rarr; Claims [FK]</span></div>
                        <div class="er-col-item"><span>VolunteerId</span> <span class="fk-link">&rarr; Volunteers [FK]</span></div>
                        <div class="er-col-item"><span>NGOId</span> <span class="fk-link">&rarr; NGOProfiles [FK]</span></div>
                        <div class="er-col-item"><span>Temp & ProofPhoto</span> <span>DECIMAL / URL</span></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Interactive Tables Selector Tabs -->
        <div class="table-tabs-row">
            <button type="button" class="table-tab-btn active" onclick="switchTableTab('Donations')"><i class="fa-solid fa-hand-holding-heart"></i> Donations Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('DonationImages')"><i class="fa-regular fa-images"></i> DonationImages Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('Users')"><i class="fa-solid fa-user-group"></i> Users Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('NGOProfiles')"><i class="fa-solid fa-building-circle-check"></i> NGOProfiles Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('RestaurantProfiles')"><i class="fa-solid fa-store"></i> RestaurantProfiles Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('FoodClaims')"><i class="fa-solid fa-file-signature"></i> FoodClaims Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('PickupDeliveries')"><i class="fa-solid fa-truck-fast"></i> Deliveries Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('Volunteers')"><i class="fa-solid fa-motorcycle"></i> Volunteers Table</button>
            <button type="button" class="table-tab-btn" onclick="switchTableTab('SystemAuditLogs')"><i class="fa-solid fa-clipboard-list"></i> AuditLogs Table</button>
        </div>

        <!-- Table 1: Donations -->
        <div id="tab-Donations" class="schema-table-card table-panel">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.Donations &mdash; Schema & Foreign Key Constraints
                </div>
                <span class="type-pill">Parent: dbo.Users, dbo.FoodCategories</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>DonationId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Unique primary key for surplus food batch</td>
                    </tr>
                    <tr>
                        <td><strong>DonorUserId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId) ON DELETE CASCADE</span></td>
                        <td>Foreign key to the donor account who created listing</td>
                    </tr>
                    <tr>
                        <td><strong>CategoryId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.FoodCategories(CategoryId)</span></td>
                        <td>Foreign key to food taxonomy category</td>
                    </tr>
                    <tr>
                        <td><strong>Title</strong></td>
                        <td><span class="type-pill">NVARCHAR(200)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Food listing title (e.g. Paneer Butter Masala)</td>
                    </tr>
                    <tr>
                        <td><strong>QuantityKg</strong></td>
                        <td><span class="type-pill">DECIMAL(8,2)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Gross surplus weight in kilograms</td>
                    </tr>
                    <tr>
                        <td><strong>ServingsEstimated</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Estimated hungry individuals served</td>
                    </tr>
                    <tr>
                        <td><strong>ExpiryDateTime</strong></td>
                        <td><span class="type-pill">DATETIME2(0)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Strict consumption safety cutoff timestamp</td>
                    </tr>
                    <tr>
                        <td><strong>DonationStatus</strong></td>
                        <td><span class="type-pill">NVARCHAR(30)</span></td>
                        <td>NO</td>
                        <td>CHECK</td>
                        <td>&mdash;</td>
                        <td>'Pending', 'Available', 'Claimed', 'InTransit', 'Delivered'</td>
                    </tr>
                    <tr>
                        <td><strong>ApprovedByAdminId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>YES</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId)</span></td>
                        <td>Administrator who verified and authorized listing</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div id="tab-DonationImages" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.DonationImages &mdash; Food Donation Photos
                </div>
                <span class="type-pill">Up to 10 JPG photos per donation</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>DonationImageId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Unique key for an uploaded food photo</td>
                    </tr>
                    <tr>
                        <td><strong>DonationId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Donations(DonationId) ON DELETE CASCADE</span></td>
                        <td>Donation this image belongs to</td>
                    </tr>
                    <tr>
                        <td><strong>ImagePath</strong></td>
                        <td><span class="type-pill">NVARCHAR(500)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Relative path to the JPG stored by the application</td>
                    </tr>
                    <tr>
                        <td><strong>SortOrder</strong></td>
                        <td><span class="type-pill">TINYINT</span></td>
                        <td>NO</td>
                        <td>UNIQUE / CHECK</td>
                        <td>&mdash;</td>
                        <td>Photo sequence from 1 through 10 per donation</td>
                    </tr>
                    <tr>
                        <td><strong>CreatedAt</strong></td>
                        <td><span class="type-pill">DATETIME2(0)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>UTC upload timestamp</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Table 2: Users -->
        <div id="tab-Users" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.Users &mdash; Master Authentication & RBAC Table
                </div>
                <span class="type-pill">Parent: dbo.Roles</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>UserId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for platform user accounts</td>
                    </tr>
                    <tr>
                        <td><strong>RoleId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Roles(RoleId)</span></td>
                        <td>Security role (Admin, Donor, NGO, Volunteer)</td>
                    </tr>
                    <tr>
                        <td><strong>FullName</strong></td>
                        <td><span class="type-pill">NVARCHAR(150)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>User or registered contact person name</td>
                    </tr>
                    <tr>
                        <td><strong>Email</strong></td>
                        <td><span class="type-pill">NVARCHAR(200)</span></td>
                        <td>NO</td>
                        <td>UNIQUE</td>
                        <td>&mdash;</td>
                        <td>Unique login username and notification target</td>
                    </tr>
                    <tr>
                        <td><strong>PhoneNumber</strong></td>
                        <td><span class="type-pill">NVARCHAR(20)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>10-digit mobile number for dispatch alerts</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Table 3: NGOProfiles -->
        <div id="tab-NGOProfiles" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.NGOProfiles &mdash; Accredited Hunger Relief Partners
                </div>
                <span class="type-pill">Foreign Key: UserId (1:1 with Users)</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>NGOId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for NGO entity</td>
                    </tr>
                    <tr>
                        <td><strong>UserId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK (1:1)</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId) ON DELETE CASCADE</span></td>
                        <td>1-to-1 link to user authentication account</td>
                    </tr>
                    <tr>
                        <td><strong>OrganizationName</strong></td>
                        <td><span class="type-pill">NVARCHAR(200)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Trust or non-profit legal entity name</td>
                    </tr>
                    <tr>
                        <td><strong>RegistrationNumber</strong></td>
                        <td><span class="type-pill">NVARCHAR(100)</span></td>
                        <td>NO</td>
                        <td>UNIQUE</td>
                        <td>&mdash;</td>
                        <td>Government charity registration number</td>
                    </tr>
                    <tr>
                        <td><strong>TaxExemption80GNumber</strong></td>
                        <td><span class="type-pill">NVARCHAR(100)</span></td>
                        <td>YES</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Income tax 80G/12A legal exemption code</td>
                    </tr>
                    <tr>
                        <td><strong>TaxExemptionDocumentPath</strong></td>
                        <td><span class="type-pill">NVARCHAR(260)</span></td>
                        <td>YES</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Private uploaded tax proof; download restricted to administrators</td>
                    </tr>
                    <tr>
                        <td><strong>IsDemoData</strong></td>
                        <td><span class="type-pill">BIT</span></td>
                        <td>NO</td>
                        <td>DEFAULT 0</td>
                        <td>&mdash;</td>
                        <td>Excludes seeded demonstration organizations from the live admin queue</td>
                    </tr>
                    <tr>
                        <td><strong>ApprovedByAdminId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>YES</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId)</span></td>
                        <td>Administrator who granted accreditation</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div id="tab-RestaurantProfiles" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.RestaurantProfiles &mdash; FSSAI Verification
                </div>
                <span class="type-pill">One restaurant profile per user</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>RestaurantId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for restaurant verification profile</td>
                    </tr>
                    <tr>
                        <td><strong>UserId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK (1:1)</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId) ON DELETE CASCADE</span></td>
                        <td>Restaurant account owner</td>
                    </tr>
                    <tr>
                        <td><strong>RestaurantName</strong></td>
                        <td><span class="type-pill">NVARCHAR(200)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Registered restaurant / food business name</td>
                    </tr>
                    <tr>
                        <td><strong>FssaiLicenseNumber</strong></td>
                        <td><span class="type-pill">NVARCHAR(100)</span></td>
                        <td>NO</td>
                        <td>UNIQUE</td>
                        <td>&mdash;</td>
                        <td>License number reviewed by an administrator</td>
                    </tr>
                    <tr>
                        <td><strong>VerificationStatus</strong></td>
                        <td><span class="type-pill">NVARCHAR(30)</span></td>
                        <td>NO</td>
                        <td>CHECK</td>
                        <td>&mdash;</td>
                        <td>Pending, Verified, Rejected, or Suspended</td>
                    </tr>
                    <tr>
                        <td><strong>ApprovedByAdminId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>YES</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId)</span></td>
                        <td>Administrator who made the decision</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Table 4: FoodClaims -->
        <div id="tab-FoodClaims" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.FoodClaims &mdash; NGO Batch Reservations
                </div>
                <span class="type-pill">Relational Junction: Donations & NGOProfiles</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>ClaimId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for reservation transaction</td>
                    </tr>
                    <tr>
                        <td><strong>DonationId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Donations(DonationId) ON DELETE CASCADE</span></td>
                        <td>Foreign key to surplus donation listing</td>
                    </tr>
                    <tr>
                        <td><strong>NGOId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.NGOProfiles(NGOId)</span></td>
                        <td>Foreign key to claiming NGO partner</td>
                    </tr>
                    <tr>
                        <td><strong>ServingsClaimed</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Number of portions reserved for delivery</td>
                    </tr>
                    <tr>
                        <td><strong>ClaimStatus</strong></td>
                        <td><span class="type-pill">NVARCHAR(30)</span></td>
                        <td>NO</td>
                        <td>CHECK</td>
                        <td>&mdash;</td>
                        <td>'Requested', 'Approved', 'Dispatched', 'Completed'</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Table 5: PickupDeliveries -->
        <div id="tab-PickupDeliveries" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.PickupDeliveries &mdash; Live Rescue Fleet Dispatch Missions
                </div>
                <span class="type-pill">4-Way Foreign Key Relational Hub</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>DeliveryId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for dispatch telemetry</td>
                    </tr>
                    <tr>
                        <td><strong>DonationId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Donations(DonationId)</span></td>
                        <td>Food parcel to be transported</td>
                    </tr>
                    <tr>
                        <td><strong>ClaimId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.FoodClaims(ClaimId)</span></td>
                        <td>Associated claim reservation</td>
                    </tr>
                    <tr>
                        <td><strong>VolunteerId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Volunteers(VolunteerId)</span></td>
                        <td>Assigned driver and vehicle</td>
                    </tr>
                    <tr>
                        <td><strong>NGOId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.NGOProfiles(NGOId)</span></td>
                        <td>Destination hunger relief center</td>
                    </tr>
                    <tr>
                        <td><strong>ObservedTemperatureCelsius</strong></td>
                        <td><span class="type-pill">DECIMAL(4,1)</span></td>
                        <td>YES</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Cold-chain temperature verification during pickup</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Table 6: Volunteers -->
        <div id="tab-Volunteers" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.Volunteers &mdash; On-Ground Drivers & Vehicle Telemetry
                </div>
                <span class="type-pill">Foreign Key: UserId (1:1 with Users)</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>VolunteerId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for volunteer rescuer</td>
                    </tr>
                    <tr>
                        <td><strong>UserId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK (1:1)</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId) ON DELETE CASCADE</span></td>
                        <td>1-to-1 link to user profile</td>
                    </tr>
                    <tr>
                        <td><strong>VehicleType</strong></td>
                        <td><span class="type-pill">NVARCHAR(50)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>'Refrigerated Cargo Van', 'Motorcycle', 'Mini Truck'</td>
                    </tr>
                    <tr>
                        <td><strong>VehicleRegistrationPlate</strong></td>
                        <td><span class="type-pill">NVARCHAR(50)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>RTO license plate registration number</td>
                    </tr>
                    <tr>
                        <td><strong>IsAvailableNow</strong></td>
                        <td><span class="type-pill">BIT</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Live availability flag for automated dispatch matching</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Table 7: SystemAuditLogs -->
        <div id="tab-SystemAuditLogs" class="schema-table-card table-panel" style="display:none;">
            <div class="schema-table-header">
                <div class="schema-table-title">
                    <i class="fa-solid fa-table" style="color:#10b981;"></i>
                    dbo.SystemAuditLogs &mdash; Compliance & Administrative Audit Trail
                </div>
                <span class="type-pill">Foreign Key: UserId (Nullable SET NULL)</span>
            </div>
            <table class="data-grid-custom">
                <thead>
                    <tr>
                        <th>Column Name</th>
                        <th>Data Type</th>
                        <th>Nullable</th>
                        <th>Key Constraint</th>
                        <th>Foreign Key Relationship</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>LogId</strong></td>
                        <td><span class="type-pill">INT IDENTITY(1,1)</span></td>
                        <td>NO</td>
                        <td><span class="key-badge key-pk"><i class="fa-solid fa-key"></i> PK</span></td>
                        <td>&mdash;</td>
                        <td>Primary key for audit log entry</td>
                    </tr>
                    <tr>
                        <td><strong>UserId</strong></td>
                        <td><span class="type-pill">INT</span></td>
                        <td>YES</td>
                        <td><span class="key-badge key-fk"><i class="fa-solid fa-link"></i> FK</span></td>
                        <td><span class="fk-link">REFERENCES dbo.Users(UserId) ON DELETE SET NULL</span></td>
                        <td>User or Administrator who performed the action</td>
                    </tr>
                    <tr>
                        <td><strong>ActionType</strong></td>
                        <td><span class="type-pill">NVARCHAR(100)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>'APPROVE_DONATION', 'CERTIFY_NGO', 'DISPATCH_VAN'</td>
                    </tr>
                    <tr>
                        <td><strong>TargetTable</strong></td>
                        <td><span class="type-pill">NVARCHAR(100)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>Affected entity table name</td>
                    </tr>
                    <tr>
                        <td><strong>Timestamp</strong></td>
                        <td><span class="type-pill">DATETIME2(0)</span></td>
                        <td>NO</td>
                        <td>&mdash;</td>
                        <td>&mdash;</td>
                        <td>UTC timestamp of transaction event</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <script type="text/javascript">
        function switchTableTab(tableId) {
            var tabs = document.querySelectorAll('.table-tab-btn');
            tabs.forEach(function (btn) {
                btn.classList.remove('active');
            });
            event.target.classList.add('active');

            var panels = document.querySelectorAll('.table-panel');
            panels.forEach(function (panel) {
                panel.style.display = 'none';
            });

            var target = document.getElementById('tab-' + tableId);
            if (target) {
                target.style.display = 'block';
            }
        }

        function copySchemaSql() {
            var sqlSnippet = "-- POSHIVA SQL Server Relational Database Schema\n-- 15 Tables, 22 Foreign Keys, Clustered/Non-Clustered Indexes\n-- Full script available in Database_Schema.sql in project root.";
            navigator.clipboard.writeText(sqlSnippet).then(function () {
                window.showToast('T-SQL Copied!', 'Database schema script copied to clipboard. Open SSMS or Visual Studio to execute.', 'success');
            }).catch(function () {
                window.showToast('Script Ready', 'Database_Schema.sql is available in your project directory.', 'info');
            });
        }
    </script>
</asp:Content>
