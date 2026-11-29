<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Particular CSS for Register Page itself -->
    <style type="text/css">
        .reg-container {
            max-width: 1100px;
            margin: 40px auto 70px;
            padding: 0 20px;
        }

        .reg-grid {
            display: grid;
            grid-template-columns: 1fr 1.25fr;
            gap: 40px;
            align-items: flex-start;
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.04);
        }

        /* Left Side */
        .reg-intro h2 {
            font-size: 30px;
            color: #14532d;
            margin-bottom: 8px;
            font-weight: 800;
        }

        .reg-intro p.sub {
            color: #4b5563;
            font-size: 14.5px;
            margin-bottom: 24px;
            line-height: 1.5;
        }

        .reg-points-list {
            margin-bottom: 24px;
        }

        .reg-point-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: 16px;
        }

        .reg-point-icon {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #ecfdf5;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

        .reg-point-item h4 {
            font-size: 14px;
            color: #1f2937;
            margin-bottom: 2px;
        }

        .reg-point-item p {
            font-size: 12.5px;
            color: #6b7280;
        }

        .reg-side-img {
            width: 100%;
            height: 240px;
            object-fit: cover;
            border-radius: 16px;
            display: block;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
        }

        /* Right Side Form */
        .reg-form-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 20px;
            padding: 36px 32px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.03);
        }

        .reg-header-center {
            text-align: center;
            margin-bottom: 24px;
        }

        .reg-header-center img {
            height: 44px;
            margin-bottom: 12px;
        }

        .reg-header-center h3 {
            font-size: 24px;
            color: #14532d;
            margin-bottom: 4px;
            font-weight: 800;
        }

        .reg-header-center p {
            font-size: 13.5px;
            color: #6b7280;
        }

        .reg-form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .reg-field-group {
            margin-bottom: 16px;
        }

        .reg-field-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        .reg-input-icon {
            position: relative;
        }

        .reg-input-icon i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 14px;
        }

        .reg-input-icon input,
        .reg-input-icon textarea {
            width: 100%;
            padding: 11px 14px 11px 38px;
            font-size: 13.5px;
            border: 1.5px solid #d1d5db;
            border-radius: 10px;
            outline: none;
            transition: all 0.2s;
            font-family: inherit;
        }

        .reg-input-icon textarea {
            padding-left: 38px;
            resize: vertical;
            min-height: 70px;
        }

        .reg-input-icon input:focus,
        .reg-input-icon textarea:focus {
            border-color: #16a34a;
            box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.15);
        }

        .btn-reg-submit {
            width: 100%;
            background-color: #16a34a;
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 13px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(22, 163, 74, 0.25);
            transition: all 0.2s;
            margin-top: 10px;
        }

        .btn-reg-submit:hover {
            background-color: #15803d;
            box-shadow: 0 6px 14px rgba(22, 163, 74, 0.35);
        }

        .reg-switch-text {
            text-align: center;
            font-size: 13px;
            color: #6b7280;
            margin-top: 20px;
        }

        .reg-switch-text a {
            color: #16a34a;
            font-weight: 700;
        }

        @media (max-width: 992px) {
            .reg-grid { grid-template-columns: 1fr; }
            .reg-form-row { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="reg-container">
        <div class="reg-grid">
            <!-- Left Info Panel -->
            <div class="reg-intro">
                <h2>Join Poshiva,<br /><span style="color:#16a34a;">Create Meaningful Impact</span></h2>
                <p class="sub">Create your account and become a part of a community that shares more, wastes less, and helps everyone.</p>

                <div class="reg-points-list">
                    <div class="reg-point-item">
                        <div class="reg-point-icon"><i class="fa-solid fa-hand-holding-heart"></i></div>
                        <div>
                            <h4>Share More</h4>
                            <p>Donate surplus food and resources to those in need.</p>
                        </div>
                    </div>

                    <div class="reg-point-item">
                        <div class="reg-point-icon"><i class="fa-solid fa-leaf"></i></div>
                        <div>
                            <h4>Reduce Waste</h4>
                            <p>Together, we can reduce food waste and protect our planet.</p>
                        </div>
                    </div>

                    <div class="reg-point-item">
                        <div class="reg-point-icon"><i class="fa-solid fa-people-roof"></i></div>
                        <div>
                            <h4>Build Community</h4>
                            <p>Connect with NGOs, volunteers, and kind-hearted people.</p>
                        </div>
                    </div>
                </div>

                <img src="Images/hero-about.jpg" alt="Join Poshiva Community" class="reg-side-img" />
            </div>

            <!-- Right Registration Form with .NET Validators -->
            <div class="reg-form-card">
                <div class="reg-header-center">
                    <img src="Images/logo.svg" alt="Poshiva Logo" />
                    <h3>Create Your Account</h3>
                    <p>Fill your details to get started with Poshiva.</p>
                </div>

                <!-- Full Name -->
                <div class="reg-field-group">
                    <label for="<%= txtFullName.ClientID %>">Full Name *</label>
                    <div class="reg-input-icon">
                        <i class="fa-regular fa-user"></i>
                        <asp:TextBox ID="txtFullName" runat="server" placeholder="Enter your full name"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                        ControlToValidate="txtFullName" 
                        ErrorMessage="Full Name is required" 
                        CssClass="text-danger" 
                        Display="Dynamic" 
                        ValidationGroup="vgReg">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- Email & Phone Row -->
                <div class="reg-form-row">
                    <div class="reg-field-group">
                        <label for="<%= txtRegEmail.ClientID %>">Email Address *</label>
                        <div class="reg-input-icon">
                            <i class="fa-regular fa-envelope"></i>
                            <asp:TextBox ID="txtRegEmail" runat="server" placeholder="bhavin@example.com"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvRegEmail" runat="server" 
                            ControlToValidate="txtRegEmail" 
                            ErrorMessage="Email Address is required" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revRegEmail" runat="server" 
                            ControlToValidate="txtRegEmail" 
                            ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" 
                            ErrorMessage="Valid email format required" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:RegularExpressionValidator>
                    </div>

                    <div class="reg-field-group">
                        <label for="<%= txtPhone.ClientID %>">Phone Number *</label>
                        <div class="reg-input-icon">
                            <i class="fa-solid fa-phone"></i>
                            <asp:TextBox ID="txtPhone" runat="server" placeholder="10-digit number"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                            ControlToValidate="txtPhone" 
                            ErrorMessage="Phone Number is required" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                            ControlToValidate="txtPhone" 
                            ValidationExpression="^[0-9]{10}$" 
                            ErrorMessage="Enter 10 numeric digits" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:RegularExpressionValidator>
                    </div>
                </div>

                <!-- Password & Confirm Password Row -->
                <div class="reg-form-row">
                    <div class="reg-field-group">
                        <label for="<%= txtRegPassword.ClientID %>">Password *</label>
                        <div class="reg-input-icon">
                            <i class="fa-solid fa-lock"></i>
                            <asp:TextBox ID="txtRegPassword" runat="server" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvRegPassword" runat="server" 
                            ControlToValidate="txtRegPassword" 
                            ErrorMessage="Password is required" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="reg-field-group">
                        <label for="<%= txtConfirmPassword.ClientID %>">Confirm Password *</label>
                        <div class="reg-input-icon">
                            <i class="fa-solid fa-lock"></i>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Confirm password"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                            ControlToValidate="txtConfirmPassword" 
                            ErrorMessage="Please confirm password" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:RequiredFieldValidator>
                        <!-- .NET CompareValidator checking passwords match -->
                        <asp:CompareValidator ID="cvPassword" runat="server" 
                            ControlToValidate="txtConfirmPassword" 
                            ControlToCompare="txtRegPassword" 
                            ErrorMessage="Passwords do not match" 
                            CssClass="text-danger" 
                            Display="Dynamic" 
                            ValidationGroup="vgReg">
                        </asp:CompareValidator>
                    </div>
                </div>

                <!-- Account Type & City Row -->
                <div class="reg-form-row">
                    <div class="reg-field-group">
                    <label for="<%= ddlRole.ClientID %>">I am registering as *</label>
                        <div class="reg-input-icon">
                        <i class="fa-solid fa-building"></i>
                        <asp:DropDownList ID="ddlRole" runat="server" onchange="toggleRegistrationType()" style="width:100%; padding:11px 14px 11px 38px; border:1.5px solid #cbd5e1; border-radius:10px; font-size:14px; background:#fff; outline:none;">
                            <asp:ListItem Value="Restaurant" Selected="True">Restaurant / Food Business</asp:ListItem>
                            <asp:ListItem Value="Organization">Organization / NGO</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="reg-field-group">
                        <label for="<%= txtCity.ClientID %>">City *</label>
                        <div class="reg-input-icon">
                            <i class="fa-solid fa-city"></i>
                            <asp:TextBox ID="txtCity" runat="server" placeholder="e.g. Ahmedabad"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgReg" />
                    </div>
                </div>

                <!-- State & Pincode Row -->
                <div id="organizationAddressFields">
                <div class="reg-form-row">
                    <div class="reg-field-group">
                        <label for="<%= txtState.ClientID %>">State *</label>
                        <div class="reg-input-icon">
                            <i class="fa-solid fa-map"></i>
                            <asp:TextBox ID="txtState" runat="server" placeholder="e.g. Gujarat"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" ErrorMessage="State is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgReg" />
                    </div>
                    <div class="reg-field-group">
                        <label for="<%= txtPincode.ClientID %>">Pincode *</label>
                        <div class="reg-input-icon">
                            <i class="fa-solid fa-map-pin"></i>
                            <asp:TextBox ID="txtPincode" runat="server" placeholder="e.g. 380001"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPincode" runat="server" ControlToValidate="txtPincode" ErrorMessage="Pincode is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="vgReg" />
                    </div>
                </div>

                <!-- Address with .NET RequiredFieldValidator -->
                <div class="reg-field-group">
                    <label for="<%= txtAddress.ClientID %>">Street Address *</label>
                    <div class="reg-input-icon">
                        <i class="fa-solid fa-location-dot" style="top:22px;"></i>
                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2" placeholder="Enter your full street address"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                        ControlToValidate="txtAddress" 
                        ErrorMessage="Address is required" 
                        CssClass="text-danger" 
                        Display="Dynamic" 
                        ValidationGroup="vgReg">
                    </asp:RequiredFieldValidator>
                </div>
                </div>

                <asp:Label ID="lblRegisterError" runat="server" CssClass="text-danger" Visible="false" />
                <!-- ASP.NET Server Button -->
                <asp:Button ID="btnRegister" runat="server" 
                    Text="Create Account" 
                    CssClass="btn-reg-submit" 
                    ValidationGroup="vgReg" 
                    OnClick="BtnRegister_Click" />

                <div class="reg-switch-text">
                    Already have an account? <a href="Login.aspx">Login here</a>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">
        function toggleRegistrationType() {
            var role = document.getElementById('<%= ddlRole.ClientID %>');
            var fields = document.getElementById('organizationAddressFields');
            if (role && fields) fields.style.display = role.value === 'Organization' ? 'block' : 'none';
        }
        toggleRegistrationType();
    </script>
</asp:Content>
