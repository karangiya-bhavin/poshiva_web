<%@ Page Title="Donate Surplus Food" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="DonateFood.aspx.cs" Inherits="DonateFood" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .donate-page-wrap {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 24px 80px;
        }

        .donate-header-card {
            background: linear-gradient(135deg, #064e3b 0%, #047857 100%);
            border-radius: 20px;
            padding: 40px;
            color: #ffffff;
            margin-bottom: 36px;
            position: relative;
            overflow: hidden;
            box-shadow: 0 12px 30px rgba(6, 78, 59, 0.2);
        }

        .donate-header-card h1 {
            color: #ffffff;
            font-size: 32px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .donate-header-card p {
            color: #d1fae5;
            font-size: 16px;
            max-width: 650px;
            line-height: 1.6;
        }

        .donate-layout-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 32px;
        }

        /* Form Card */
        .form-card-pro {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 36px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
        }

        .form-step-section {
            margin-bottom: 32px;
            padding-bottom: 28px;
            border-bottom: 1px solid #f1f5f9;
        }

        .step-heading {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .step-num-badge {
            width: 28px;
            height: 28px;
            background: #ecfdf5;
            color: #047857;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 800;
        }

        .f-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-field-group {
            margin-bottom: 20px;
        }

        .field-label {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
        }

        .form-input-ctrl {
            width: 100%;
            padding: 12px 16px;
            border: 1.5px solid #cbd5e1;
            border-radius: 10px;
            font-size: 14.5px;
            color: #1e293b;
            background: #ffffff;
            transition: all 0.2s;
            box-sizing: border-box;
        }

        .form-input-ctrl:focus {
            outline: none;
            border-color: #10b981;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.12);
        }

        .food-photo-input {
            display: block;
            width: 100%;
            box-sizing: border-box;
            padding: 12px;
            border: 1.5px dashed #94a3b8;
            border-radius: 10px;
            background: #f8fafc;
        }

        /* Impact Sidebar */
        .impact-preview-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 28px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.04);
            position: sticky;
            top: 96px;
        }

        .preview-title {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .calc-metric-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 16px;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .calc-val {
            font-size: 20px;
            font-weight: 800;
            color: #064e3b;
            line-height: 1.2;
        }

        .calc-lbl {
            font-size: 12px;
            color: #64748b;
        }

        .btn-submit-donation {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            font-size: 16px;
            font-weight: 700;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.2s;
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-submit-donation:hover {
            background: linear-gradient(135deg, #34d399 0%, #047857 100%);
            transform: translateY(-2px);
        }

        .success-box-alert {
            background: #ecfdf5;
            border: 1.5px solid #a7f3d0;
            border-radius: 14px;
            padding: 24px;
            margin-bottom: 24px;
            display: flex;
            align-items: flex-start;
            gap: 16px;
        }

        @media (max-width: 992px) {
            .donate-layout-grid { grid-template-columns: 1fr; }
            .f-grid-2 { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="donate-page-wrap">
        <!-- Hero Header -->
        <div class="donate-header-card">
            <h1>Turn Surplus Food Into Dignity</h1>
            <p>
                List your excess food from banquets, corporate cafeterias, bakeries, or events. Our cold-chain delivery fleet and verified NGO partners pick up within 45 minutes.
            </p>
        </div>

        <!-- Success Banner -->
        <asp:Panel ID="pnlDonationSuccess" runat="server" Visible="false" CssClass="success-box-alert">
            <i class="fa-solid fa-circle-check" style="font-size:28px; color:#059669; margin-top:2px;"></i>
            <div>
                <h3 style="color:#064e3b; margin-bottom:4px; font-size:18px;">Food Donation Successfully Broadcasted!</h3>
                <p style="color:#047857; margin-bottom:12px; font-size:14px;">
                    Thank you! Your donation <strong><asp:Literal ID="litDonationTitle" runat="server" /></strong> has been recorded in the database. Nearby accredited NGOs and active volunteer vans have been alerted.
                </p>
                <a href="Explore.aspx" style="color:#047857; font-weight:700; text-decoration:underline;">View in Live Food Feed &rarr;</a>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlRestaurantStatus" runat="server" Visible="false" CssClass="form-card-pro" style="margin-bottom:24px;">
            <h2 style="color:#064e3b; margin-bottom:8px;"><i class="fa-solid fa-shield-halved"></i> Restaurant verification</h2>
            <p style="color:#475569; margin-bottom:14px;">
                FSSAI status: <strong><asp:Literal ID="litFssaiStatus" runat="server"></asp:Literal></strong>.
                Food listing is available only after POSHIVA admin approval.
            </p>
            <asp:Panel ID="pnlFssaiApplicationForm" runat="server" Visible="false">
                <asp:Label ID="lblFssaiError" runat="server" CssClass="text-danger" Visible="false"></asp:Label>
                <div class="form-field-group">
                    <label class="field-label">Restaurant / Food Business Name *</label>
                    <asp:TextBox ID="txtFssaiRestaurantName" runat="server" CssClass="form-input-ctrl" MaxLength="200"></asp:TextBox>
                </div>
                <div class="form-field-group">
                    <label class="field-label">FSSAI License / Registration Number *</label>
                    <asp:TextBox ID="txtFssaiLicenseNumber" runat="server" CssClass="form-input-ctrl" MaxLength="100"></asp:TextBox>
                </div>
                <asp:Button ID="btnSubmitFssai" runat="server" Text="Submit FSSAI Details for Review" CssClass="btn-submit-donation" CausesValidation="false" OnClick="BtnSubmitFssai_Click" />
            </asp:Panel>
        </asp:Panel>

        <asp:Panel ID="pnlDonationForm" runat="server" Visible="false">
        <div class="donate-layout-grid">
            <!-- Form Area -->
            <div class="form-card-pro">
                <!-- Step 1: Food Details -->
                <div class="form-step-section">
                    <div class="step-heading">
                        <span class="step-num-badge">1</span>
                        <span>Food Item & Quantity</span>
                    </div>

                    <div class="form-field-group">
                        <label class="field-label">Donation Title / Food Description *</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-input-ctrl" placeholder="e.g. Fresh Paneer Makhani, Veg Pulao & Parathas (Unconsumed Banquet Surplus)"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Food title is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-field-group">
                        <label class="field-label" for="<%= fuFoodPhotos.ClientID %>">Food Photos (optional)</label>
                        <asp:FileUpload ID="fuFoodPhotos" runat="server" AllowMultiple="true" accept=".jpg,image/jpeg" CssClass="food-photo-input" />
                        <small style="display:block; margin-top:6px; color:#64748b;">Choose up to 10 JPG photos. Maximum 5 MB per photo.</small>
                    </div>

                    <div class="f-grid-2">
                        <div class="form-field-group">
                            <label class="field-label">Food Category *</label>
                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-input-ctrl">
                                <asp:ListItem Text="Fresh Cooked Meals (Hot)" Value="1" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Raw Farm Groceries & Grains" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Bakery Breads & Pastries" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Fresh Fruits & Vegetables" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Packaged Dairy & Juices" Value="5"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-field-group">
                            <label class="field-label">Dietary Type *</label>
                            <asp:DropDownList ID="ddlDietary" runat="server" CssClass="form-input-ctrl">
                                <asp:ListItem Text="100% Pure Vegetarian" Value="Vegetarian" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Vegan (No Dairy)" Value="Vegan"></asp:ListItem>
                                <asp:ListItem Text="Non-Vegetarian" Value="Non-Vegetarian"></asp:ListItem>
                                <asp:ListItem Text="Bakery / Dry Goods" Value="Bakery"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="f-grid-2">
                        <div class="form-field-group">
                            <label class="field-label">Estimated Servings (Persons) *</label>
                            <asp:TextBox ID="txtServings" runat="server" CssClass="form-input-ctrl" TextMode="Number" placeholder="e.g. 100" onkeyup="updateLiveImpact()"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvServings" runat="server" ControlToValidate="txtServings" ErrorMessage="Estimated servings required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-field-group">
                            <label class="field-label">Estimated Weight (in Kg) *</label>
                            <asp:TextBox ID="txtQuantityKg" runat="server" CssClass="form-input-ctrl" placeholder="e.g. 40" onkeyup="updateLiveImpact()"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvQty" runat="server" ControlToValidate="txtQuantityKg" ErrorMessage="Weight in Kg is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                </div>

                <!-- Step 2: Quality & Timings -->
                <div class="form-step-section">
                    <div class="step-heading">
                        <span class="step-num-badge">2</span>
                        <span>Safety, Preparation & Expiry</span>
                    </div>

                    <div class="f-grid-2">
                        <div class="form-field-group">
                            <label class="field-label">Time Food was Prepared *</label>
                            <asp:TextBox ID="txtPrepTime" runat="server" CssClass="form-input-ctrl" TextMode="DateTimeLocal"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPrep" runat="server" ControlToValidate="txtPrepTime" ErrorMessage="Preparation time required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-field-group">
                            <label class="field-label">Must be Consumed Before *</label>
                            <asp:TextBox ID="txtExpiryTime" runat="server" CssClass="form-input-ctrl" TextMode="DateTimeLocal"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvExp" runat="server" ControlToValidate="txtExpiryTime" ErrorMessage="Expiry time required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>

                    <div class="form-field-group">
                        <label class="field-label">Packaging & Hygiene Condition</label>
                        <asp:DropDownList ID="ddlStorage" runat="server" CssClass="form-input-ctrl">
                            <asp:ListItem Text="Hot insulated (above 60 C)" Value="HotInsulated"></asp:ListItem>
                            <asp:ListItem Text="Cold refrigerated (below 5 C)" Value="Refrigerated"></asp:ListItem>
                            <asp:ListItem Text="Sealed Stainless Steel Containers" Value="SealedContainers"></asp:ListItem>
                            <asp:ListItem Text="Commercial Dry Packaging / Bakery Bags" Value="DryPackaging"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Step 3: Location -->
                <div class="form-step-section" style="border-bottom:none; margin-bottom:10px;">
                    <div class="step-heading">
                        <span class="step-num-badge">3</span>
                        <span>Pickup Location & Contact</span>
                    </div>

                    <div class="form-field-group">
                        <label class="field-label">Full Street Address *</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-input-ctrl" TextMode="MultiLine" Rows="2" placeholder="e.g. Grand Palace Banquet Hall, Gate 2 Loading Dock, SG Highway"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Address is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="f-grid-2">
                        <div class="form-field-group">
                            <label class="field-label">City *</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-input-ctrl" Text="Ahmedabad"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-field-group">
                            <label class="field-label">Mobile Number for Driver *</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input-ctrl" placeholder="10-digit mobile number"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ValidationExpression="^[0-9+ ]{10,15}$" ErrorMessage="Enter valid mobile number" CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                    </div>
                </div>

                <asp:Button ID="btnSubmitDonation" runat="server" Text="Broadcast Food Rescue Request" CssClass="btn-submit-donation" OnClick="BtnSubmitDonation_Click" />
            </div>

            <!-- Impact Calculation Sidebar -->
            <div>
                <div class="impact-preview-card">
                    <div class="preview-title">
                        <i class="fa-solid fa-seedling" style="color:#10b981;"></i>
                        Your Real-Time Impact
                    </div>

                    <div class="calc-metric-box">
                        <i class="fa-solid fa-bowl-food" style="font-size:24px; color:#10b981;"></i>
                        <div>
                            <div class="calc-val" id="dispServings">100</div>
                            <div class="calc-lbl">Hungry People Nourished</div>
                        </div>
                    </div>

                    <div class="calc-metric-box">
                        <i class="fa-solid fa-cloud-arrow-down" style="font-size:24px; color:#0284c7;"></i>
                        <div>
                            <div class="calc-val" id="dispCO2">100 kg</div>
                            <div class="calc-lbl">CO2 Emissions Prevented</div>
                        </div>
                    </div>

                    <div class="calc-metric-box">
                        <i class="fa-solid fa-faucet-droplet" style="font-size:24px; color:#059669;"></i>
                        <div>
                            <div class="calc-val" id="dispWater">42,000 L</div>
                            <div class="calc-lbl">Fresh Water Conserved</div>
                        </div>
                    </div>

                    <div style="background:#ecfdf5; border-radius:10px; padding:14px; font-size:12.5px; color:#064e3b; margin-top:16px;">
                        <i class="fa-solid fa-shield-halved" style="color:#10b981;"></i>
                        <strong>FSSAI Compliant:</strong> Every rescued food consignment is tested for temperature and sealed before distribution.
                    </div>
                </div>
            </div>
        </div>
        </asp:Panel>
    </div>

    <script type="text/javascript">
        function updateLiveImpact() {
            var servingsInput = document.getElementById('<%= txtServings.ClientID %>');
            var quantityInput = document.getElementById('<%= txtQuantityKg.ClientID %>');
            var servings = parseInt(servingsInput ? Reflect.get(servingsInput, 'value') : '0', 10) || 0;
            var qty = parseFloat(quantityInput ? Reflect.get(quantityInput, 'value') : '0') || (servings * 0.4);
            var servingsDisplay = document.getElementById('dispServings');
            var co2Display = document.getElementById('dispCO2');
            var waterDisplay = document.getElementById('dispWater');

            if (servingsDisplay) servingsDisplay.textContent = String(servings > 0 ? servings : 0);
            if (co2Display) co2Display.textContent = Math.round(qty * 2.5) + ' kg';
            if (waterDisplay) waterDisplay.textContent = Math.round(qty * 1050).toLocaleString() + ' L';
        }
    </script>
</asp:Content>
