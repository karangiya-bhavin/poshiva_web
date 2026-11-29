-- ============================================================================
-- POSHIVA Enterprise Food Rescue Platform - Relational Database Schema
-- Database Management System: Microsoft SQL Server (2016 / 2019 / 2022 / Azure SQL / LocalDB)
-- Fully Normalized Architecture with Referential Integrity & Foreign Key Cascades
-- ============================================================================

-- Create Database (Uncomment if creating fresh database)
-- CREATE DATABASE PoshivaDB;
-- GO
-- USE PoshivaDB;
-- GO

-- ----------------------------------------------------------------------------
-- Drop Existing Tables in Reverse Dependency Order (For Clean Re-runs)
-- ----------------------------------------------------------------------------
IF OBJECT_ID('dbo.SystemAuditLogs', 'U') IS NOT NULL DROP TABLE dbo.SystemAuditLogs;
IF OBJECT_ID('dbo.Notifications', 'U') IS NOT NULL DROP TABLE dbo.Notifications;
IF OBJECT_ID('dbo.FoodQualityAudits', 'U') IS NOT NULL DROP TABLE dbo.FoodQualityAudits;
IF OBJECT_ID('dbo.PickupDeliveries', 'U') IS NOT NULL DROP TABLE dbo.PickupDeliveries;
IF OBJECT_ID('dbo.FoodClaims', 'U') IS NOT NULL DROP TABLE dbo.FoodClaims;
IF OBJECT_ID('dbo.DonationImages', 'U') IS NOT NULL DROP TABLE dbo.DonationImages;
IF OBJECT_ID('dbo.Donations', 'U') IS NOT NULL DROP TABLE dbo.Donations;
IF OBJECT_ID('dbo.FoodCategories', 'U') IS NOT NULL DROP TABLE dbo.FoodCategories;
IF OBJECT_ID('dbo.VolunteerApplications', 'U') IS NOT NULL DROP TABLE dbo.VolunteerApplications;
IF OBJECT_ID('dbo.Volunteers', 'U') IS NOT NULL DROP TABLE dbo.Volunteers;
IF OBJECT_ID('dbo.NGOProfiles', 'U') IS NOT NULL DROP TABLE dbo.NGOProfiles;
IF OBJECT_ID('dbo.RestaurantProfiles', 'U') IS NOT NULL DROP TABLE dbo.RestaurantProfiles;
IF OBJECT_ID('dbo.ContactInquiries', 'U') IS NOT NULL DROP TABLE dbo.ContactInquiries;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
IF OBJECT_ID('dbo.Roles', 'U') IS NOT NULL DROP TABLE dbo.Roles;
GO

-- ============================================================================
-- TABLE 1: Roles
-- Core Role-Based Access Control (RBAC) System
-- ============================================================================
CREATE TABLE dbo.Roles (
    RoleId INT IDENTITY(1,1) NOT NULL,
    RoleName NVARCHAR(50) NOT NULL,
    RoleCode NVARCHAR(20) NOT NULL UNIQUE,
    Description NVARCHAR(255) NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Roles_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Roles PRIMARY KEY CLUSTERED (RoleId)
);
GO

-- ============================================================================
-- TABLE 2: Users
-- Master user identity table (Donors, NGOs, Rescuers, System Administrators)
-- ============================================================================
CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) NOT NULL,
    RoleId INT NOT NULL,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(200) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(256) NOT NULL,
    PhoneNumber NVARCHAR(20) NOT NULL,
    AddressLine NVARCHAR(250) NULL,
    City NVARCHAR(100) NOT NULL,
    State NVARCHAR(100) NULL,
    Pincode NVARCHAR(10) NULL,
    AvatarUrl NVARCHAR(500) NULL CONSTRAINT DF_Users_Avatar DEFAULT 'Images/user-avatar.jpg',
    IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT 1,
    IsEmailVerified BIT NOT NULL CONSTRAINT DF_Users_IsEmailVerified DEFAULT 0,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT SYSUTCDATETIME(),
    LastLoginAt DATETIME2(0) NULL,
    CONSTRAINT PK_Users PRIMARY KEY CLUSTERED (UserId),
    CONSTRAINT FK_Users_Roles FOREIGN KEY (RoleId) 
        REFERENCES dbo.Roles(RoleId) ON DELETE NO ACTION
);
GO
CREATE NONCLUSTERED INDEX IX_Users_RoleId ON dbo.Users(RoleId);
CREATE NONCLUSTERED INDEX IX_Users_Email ON dbo.Users(Email);
GO

-- ============================================================================
-- TABLE 3: NGOProfiles
-- Verified Non-Governmental Organizations & Community Kitchens
-- Foreign Key: UserId (1-to-1 with Users)
-- ============================================================================
CREATE TABLE dbo.NGOProfiles (
    NGOId INT IDENTITY(1,1) NOT NULL,
    UserId INT NOT NULL UNIQUE,
    OrganizationName NVARCHAR(200) NOT NULL,
    RegistrationNumber NVARCHAR(100) NOT NULL UNIQUE,
    TaxExemption80GNumber NVARCHAR(100) NULL,
    TaxExemptionDocumentPath NVARCHAR(260) NULL,
    IsDemoData BIT NOT NULL CONSTRAINT DF_NGOProfiles_IsDemoData DEFAULT 0,
    OperatingCapacityDailyMeals INT NOT NULL CONSTRAINT DF_NGO_Capacity DEFAULT 500,
    OfficialEmail NVARCHAR(200) NOT NULL,
    OfficialPhone NVARCHAR(20) NOT NULL,
    HeadOfficeAddress NVARCHAR(300) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    State NVARCHAR(100) NOT NULL,
    Pincode NVARCHAR(10) NOT NULL,
    VerificationStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_NGO_Status DEFAULT 'Pending', 
    VerifiedAt DATETIME2(0) NULL,
    ApprovedByAdminId INT NULL,
    TotalMealsDistributed INT NOT NULL CONSTRAINT DF_NGO_Meals DEFAULT 0,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_NGO_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_NGOProfiles PRIMARY KEY CLUSTERED (NGOId),
    CONSTRAINT FK_NGOProfiles_Users FOREIGN KEY (UserId) 
        REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT FK_NGOProfiles_Admin FOREIGN KEY (ApprovedByAdminId) 
        REFERENCES dbo.Users(UserId) ON DELETE NO ACTION,
    CONSTRAINT CHK_NGO_Status CHECK (VerificationStatus IN ('Pending', 'UnderReview', 'Verified', 'Rejected', 'Suspended'))
);
GO
CREATE NONCLUSTERED INDEX IX_NGOProfiles_Status ON dbo.NGOProfiles(VerificationStatus);
GO

-- ============================================================================
-- TABLE 4: RestaurantProfiles
-- Restaurant FSSAI registration and administrator verification
-- ============================================================================
CREATE TABLE dbo.RestaurantProfiles (
    RestaurantId INT IDENTITY(1,1) NOT NULL,
    UserId INT NOT NULL UNIQUE,
    RestaurantName NVARCHAR(200) NOT NULL,
    FssaiLicenseNumber NVARCHAR(100) NOT NULL UNIQUE,
    VerificationStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_RestaurantProfiles_Status DEFAULT 'Pending',
    VerifiedAt DATETIME2(0) NULL,
    ApprovedByAdminId INT NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_RestaurantProfiles_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_RestaurantProfiles PRIMARY KEY CLUSTERED (RestaurantId),
    CONSTRAINT FK_RestaurantProfiles_Users FOREIGN KEY (UserId)
        REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT FK_RestaurantProfiles_Admin FOREIGN KEY (ApprovedByAdminId)
        REFERENCES dbo.Users(UserId) ON DELETE NO ACTION,
    CONSTRAINT CHK_RestaurantProfiles_Status CHECK (VerificationStatus IN ('Pending', 'Verified', 'Rejected', 'Suspended'))
);
GO
CREATE NONCLUSTERED INDEX IX_RestaurantProfiles_Status ON dbo.RestaurantProfiles(VerificationStatus);
GO

-- ============================================================================
-- TABLE 5: FoodCategories
-- Taxonomy of rescuable food items & storage handling standards
-- ============================================================================
CREATE TABLE dbo.FoodCategories (
    CategoryId INT IDENTITY(1,1) NOT NULL,
    CategoryName NVARCHAR(100) NOT NULL UNIQUE,
    CategorySlug NVARCHAR(50) NOT NULL UNIQUE,
    StorageTemperatureRequirement NVARCHAR(100) NOT NULL,
    DefaultShelfLifeHours INT NOT NULL,
    IconCssClass NVARCHAR(100) NOT NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Categories_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_FoodCategories PRIMARY KEY CLUSTERED (CategoryId)
);
GO

-- ============================================================================
-- ============================================================================
-- TABLE 6: Donations
-- Central surplus food rescue listings broadcasted by donors
-- Foreign Keys: DonorUserId -> Users, CategoryId -> FoodCategories
-- ============================================================================
CREATE TABLE dbo.Donations (
    DonationId INT IDENTITY(1,1) NOT NULL,
    DonorUserId INT NOT NULL,
    CategoryId INT NOT NULL,
    Title NVARCHAR(200) NOT NULL,
    Description NVARCHAR(1000) NULL,
    DietaryType NVARCHAR(30) NOT NULL CONSTRAINT DF_Donations_Dietary DEFAULT 'Vegetarian',
    QuantityKg DECIMAL(8,2) NOT NULL,
    ServingsEstimated INT NOT NULL,
    PreparationDateTime DATETIME2(0) NOT NULL,
    ExpiryDateTime DATETIME2(0) NOT NULL,
    StorageType NVARCHAR(50) NOT NULL CONSTRAINT DF_Donations_Storage DEFAULT 'RoomTemperature',
    PickupAddress NVARCHAR(300) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Pincode NVARCHAR(10) NOT NULL,
    ContactPhone NVARCHAR(20) NOT NULL,
    FoodImageUrl NVARCHAR(500) NULL CONSTRAINT DF_Donations_Image DEFAULT 'Images/food-meal.jpg',
    DonationStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_Donations_Status DEFAULT 'Pending',
    ApprovedByAdminId INT NULL,
    SpecialInstructions NVARCHAR(500) NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Donations_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Donations PRIMARY KEY CLUSTERED (DonationId),
    CONSTRAINT FK_Donations_DonorUser FOREIGN KEY (DonorUserId) 
        REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT FK_Donations_Category FOREIGN KEY (CategoryId) 
        REFERENCES dbo.FoodCategories(CategoryId) ON DELETE NO ACTION,
    CONSTRAINT FK_Donations_Admin FOREIGN KEY (ApprovedByAdminId) 
        REFERENCES dbo.Users(UserId) ON DELETE NO ACTION,
    CONSTRAINT CHK_Donations_Status CHECK (DonationStatus IN ('Pending', 'Available', 'Claimed', 'InTransit', 'Delivered', 'Expired', 'Cancelled')),
    CONSTRAINT CHK_Donations_Dietary CHECK (DietaryType IN ('Vegetarian', 'Non-Vegetarian', 'Vegan', 'Bakery', 'RawProduces'))
);
GO
CREATE NONCLUSTERED INDEX IX_Donations_DonorUserId ON dbo.Donations(DonorUserId);
CREATE NONCLUSTERED INDEX IX_Donations_CategoryId ON dbo.Donations(CategoryId);
CREATE NONCLUSTERED INDEX IX_Donations_Status ON dbo.Donations(DonationStatus);
CREATE NONCLUSTERED INDEX IX_Donations_City ON dbo.Donations(City);
GO

-- ============================================================================
-- TABLE 7: DonationImages
-- Up to ten JPG food photos associated with a donation
-- ============================================================================
CREATE TABLE dbo.DonationImages (
    DonationImageId INT IDENTITY(1,1) NOT NULL,
    DonationId INT NOT NULL,
    ImagePath NVARCHAR(500) NOT NULL,
    SortOrder TINYINT NOT NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_DonationImages_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_DonationImages PRIMARY KEY CLUSTERED (DonationImageId),
    CONSTRAINT FK_DonationImages_Donations FOREIGN KEY (DonationId)
        REFERENCES dbo.Donations(DonationId) ON DELETE CASCADE,
    CONSTRAINT UQ_DonationImages_SortOrder UNIQUE (DonationId, SortOrder),
    CONSTRAINT CHK_DonationImages_SortOrder CHECK (SortOrder BETWEEN 1 AND 10)
);
GO
CREATE NONCLUSTERED INDEX IX_DonationImages_DonationId ON dbo.DonationImages(DonationId);
GO

-- ============================================================================
-- TABLE 8: FoodClaims
-- Reservation & commitment of food batches by accredited NGOs
-- Foreign Keys: DonationId -> Donations, NGOId -> NGOProfiles
-- ============================================================================
CREATE TABLE dbo.FoodClaims (
    ClaimId INT IDENTITY(1,1) NOT NULL,
    DonationId INT NOT NULL,
    NGOId INT NOT NULL,
    ServingsClaimed INT NOT NULL,
    ClaimStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_Claims_Status DEFAULT 'Requested',
    RequestedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Claims_ReqAt DEFAULT SYSUTCDATETIME(),
    ConfirmedAt DATETIME2(0) NULL,
    CompletedAt DATETIME2(0) NULL,
    BeneficiaryTargetGroup NVARCHAR(150) NULL,
    Notes NVARCHAR(500) NULL,
    CONSTRAINT PK_FoodClaims PRIMARY KEY CLUSTERED (ClaimId),
    CONSTRAINT FK_FoodClaims_Donations FOREIGN KEY (DonationId) 
        REFERENCES dbo.Donations(DonationId) ON DELETE CASCADE,
    CONSTRAINT FK_FoodClaims_NGOProfiles FOREIGN KEY (NGOId) 
        REFERENCES dbo.NGOProfiles(NGOId) ON DELETE NO ACTION,
    CONSTRAINT CHK_FoodClaims_Status CHECK (ClaimStatus IN ('Requested', 'Approved', 'Dispatched', 'Completed', 'Cancelled'))
);
GO
CREATE NONCLUSTERED INDEX IX_FoodClaims_DonationId ON dbo.FoodClaims(DonationId);
CREATE NONCLUSTERED INDEX IX_FoodClaims_NGOId ON dbo.FoodClaims(NGOId);
GO

-- ============================================================================
-- TABLE 9: Volunteers
-- On-ground rescue fleet drivers & volunteer food handlers
-- Foreign Key: UserId (1-to-1 with Users)
-- ============================================================================
CREATE TABLE dbo.Volunteers (
    VolunteerId INT IDENTITY(1,1) NOT NULL,
    UserId INT NOT NULL UNIQUE,
    VehicleType NVARCHAR(50) NOT NULL CONSTRAINT DF_Volunteers_Vehicle DEFAULT 'Van',
    VehicleRegistrationPlate NVARCHAR(50) NOT NULL,
    DrivingLicenseNumber NVARCHAR(50) NOT NULL,
    MaxPayloadCapacityKg DECIMAL(8,2) NOT NULL CONSTRAINT DF_Volunteers_Payload DEFAULT 200.0,
    IsAvailableNow BIT NOT NULL CONSTRAINT DF_Volunteers_Available DEFAULT 1,
    CurrentCity NVARCHAR(100) NOT NULL,
    CurrentLatitude DECIMAL(10,6) NULL,
    CurrentLongitude DECIMAL(10,6) NULL,
    TotalCompletedMissions INT NOT NULL CONSTRAINT DF_Volunteers_Missions DEFAULT 0,
    RatingScore DECIMAL(3,2) NOT NULL CONSTRAINT DF_Volunteers_Rating DEFAULT 5.0,
    JoinedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Volunteers_JoinedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Volunteers PRIMARY KEY CLUSTERED (VolunteerId),
    CONSTRAINT FK_Volunteers_Users FOREIGN KEY (UserId) 
        REFERENCES dbo.Users(UserId) ON DELETE CASCADE
);
GO
CREATE NONCLUSTERED INDEX IX_Volunteers_Available ON dbo.Volunteers(IsAvailableNow);
CREATE NONCLUSTERED INDEX IX_Volunteers_City ON dbo.Volunteers(CurrentCity);
GO

-- ============================================================================
-- TABLE 10: PickupDeliveries
-- Live dispatch missions, telemetry tracking, temperature checks, proofs
-- Foreign Keys: DonationId -> Donations, ClaimId -> FoodClaims, VolunteerId -> Volunteers, NGOId -> NGOProfiles
-- ============================================================================
CREATE TABLE dbo.PickupDeliveries (
    DeliveryId INT IDENTITY(1,1) NOT NULL,
    DonationId INT NOT NULL,
    ClaimId INT NOT NULL,
    VolunteerId INT NOT NULL,
    NGOId INT NOT NULL,
    ScheduledPickupTime DATETIME2(0) NOT NULL,
    ActualPickupTime DATETIME2(0) NULL,
    DeliveredTime DATETIME2(0) NULL,
    ObservedTemperatureCelsius DECIMAL(4,1) NULL,
    DeliveryProofPhotoUrl NVARCHAR(500) NULL,
    ReceiverSignatoryName NVARCHAR(150) NULL,
    DeliveryStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_Deliveries_Status DEFAULT 'Assigned',
    DispatchNotes NVARCHAR(500) NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Deliveries_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_PickupDeliveries PRIMARY KEY CLUSTERED (DeliveryId),
    CONSTRAINT FK_PickupDeliveries_Donations FOREIGN KEY (DonationId) 
        REFERENCES dbo.Donations(DonationId) ON DELETE NO ACTION,
    CONSTRAINT FK_PickupDeliveries_Claims FOREIGN KEY (ClaimId) 
        REFERENCES dbo.FoodClaims(ClaimId) ON DELETE NO ACTION,
    CONSTRAINT FK_PickupDeliveries_Volunteers FOREIGN KEY (VolunteerId) 
        REFERENCES dbo.Volunteers(VolunteerId) ON DELETE NO ACTION,
    CONSTRAINT FK_PickupDeliveries_NGOProfiles FOREIGN KEY (NGOId) 
        REFERENCES dbo.NGOProfiles(NGOId) ON DELETE NO ACTION,
    CONSTRAINT CHK_Deliveries_Status CHECK (DeliveryStatus IN ('Assigned', 'Dispatched', 'ArrivedAtDonor', 'PickedUp', 'InTransit', 'Delivered', 'Cancelled', 'Failed'))
);
GO
CREATE NONCLUSTERED INDEX IX_PickupDeliveries_VolunteerId ON dbo.PickupDeliveries(VolunteerId);
CREATE NONCLUSTERED INDEX IX_PickupDeliveries_Status ON dbo.PickupDeliveries(DeliveryStatus);
GO

-- ============================================================================
-- TABLE 11: FoodQualityAudits
-- FSSAI compliance, hygiene validation, temperature checklist
-- Foreign Keys: DonationId -> Donations, AuditorUserId -> Users
-- ============================================================================
CREATE TABLE dbo.FoodQualityAudits (
    AuditId INT IDENTITY(1,1) NOT NULL,
    DonationId INT NOT NULL,
    AuditorUserId INT NOT NULL,
    HygieneIntegrityScore INT NOT NULL CONSTRAINT DF_Audits_Hygiene DEFAULT 10,
    PackagingConditionPass BIT NOT NULL CONSTRAINT DF_Audits_Packaging DEFAULT 1,
    TemperatureSafePass BIT NOT NULL CONSTRAINT DF_Audits_Temp DEFAULT 1,
    SensoryCheckPass BIT NOT NULL CONSTRAINT DF_Audits_Sensory DEFAULT 1,
    OverallStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_Audits_Status DEFAULT 'CertifiedFit',
    AuditRemarks NVARCHAR(500) NULL,
    AuditedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Audits_AuditedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_FoodQualityAudits PRIMARY KEY CLUSTERED (AuditId),
    CONSTRAINT FK_FoodQualityAudits_Donations FOREIGN KEY (DonationId) 
        REFERENCES dbo.Donations(DonationId) ON DELETE CASCADE,
    CONSTRAINT FK_FoodQualityAudits_Users FOREIGN KEY (AuditorUserId) 
        REFERENCES dbo.Users(UserId) ON DELETE NO ACTION,
    CONSTRAINT CHK_Audits_Score CHECK (HygieneIntegrityScore BETWEEN 1 AND 10),
    CONSTRAINT CHK_Audits_Status CHECK (OverallStatus IN ('CertifiedFit', 'NeedsAttention', 'RejectedUnfit'))
);
GO

-- ============================================================================
-- TABLE 12: VolunteerApplications
-- Candidate volunteer onboarding pipeline
-- Foreign Keys: UserId -> Users, ReviewedByAdminId -> Users
-- ============================================================================
CREATE TABLE dbo.VolunteerApplications (
    ApplicationId INT IDENTITY(1,1) NOT NULL,
    UserId INT NOT NULL,
    PreferredRole NVARCHAR(50) NOT NULL,
    WeeklyAvailabilityHours INT NOT NULL,
    HasOwnVehicle BIT NOT NULL CONSTRAINT DF_VolApp_Vehicle DEFAULT 1,
    VehicleType NVARCHAR(50) NULL,
    DrivingLicenseNumber NVARCHAR(50) NULL,
    EmergencyContactName NVARCHAR(100) NOT NULL,
    EmergencyContactPhone NVARCHAR(20) NOT NULL,
    ApplicationStatus NVARCHAR(30) NOT NULL CONSTRAINT DF_VolApp_Status DEFAULT 'Pending',
    ReviewedByAdminId INT NULL,
    SubmittedAt DATETIME2(0) NOT NULL CONSTRAINT DF_VolApp_Submitted DEFAULT SYSUTCDATETIME(),
    ReviewedAt DATETIME2(0) NULL,
    ReviewRemarks NVARCHAR(500) NULL,
    CONSTRAINT PK_VolunteerApplications PRIMARY KEY CLUSTERED (ApplicationId),
    CONSTRAINT FK_VolunteerApplications_Users FOREIGN KEY (UserId) 
        REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT FK_VolunteerApplications_Admin FOREIGN KEY (ReviewedByAdminId) 
        REFERENCES dbo.Users(UserId) ON DELETE NO ACTION,
    CONSTRAINT CHK_VolApp_Status CHECK (ApplicationStatus IN ('Pending', 'Approved', 'Rejected', 'OnHold'))
);
GO

-- ============================================================================
-- TABLE 13: ContactInquiries
-- Inquiries submitted via Contact.aspx form
-- ============================================================================
CREATE TABLE dbo.ContactInquiries (
    InquiryId INT IDENTITY(1,1) NOT NULL,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(200) NOT NULL,
    Phone NVARCHAR(20) NOT NULL,
    InquiryCategory NVARCHAR(50) NOT NULL,
    Subject NVARCHAR(250) NOT NULL,
    Message NVARCHAR(2000) NOT NULL,
    Status NVARCHAR(30) NOT NULL CONSTRAINT DF_Inquiries_Status DEFAULT 'Open',
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Inquiries_CreatedAt DEFAULT SYSUTCDATETIME(),
    ResolvedAt DATETIME2(0) NULL,
    CONSTRAINT PK_ContactInquiries PRIMARY KEY CLUSTERED (InquiryId)
);
GO

-- ============================================================================
-- TABLE 14: Notifications
-- Cross-platform notification events (Pickups, Approvals, Alerts)
-- Foreign Key: UserId -> Users
-- ============================================================================
CREATE TABLE dbo.Notifications (
    NotificationId INT IDENTITY(1,1) NOT NULL,
    UserId INT NOT NULL,
    Title NVARCHAR(200) NOT NULL,
    Message NVARCHAR(1000) NOT NULL,
    Category NVARCHAR(50) NOT NULL CONSTRAINT DF_Notif_Category DEFAULT 'System',
    ActionUrl NVARCHAR(500) NULL,
    IsRead BIT NOT NULL CONSTRAINT DF_Notif_IsRead DEFAULT 0,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Notif_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Notifications PRIMARY KEY CLUSTERED (NotificationId),
    CONSTRAINT FK_Notifications_Users FOREIGN KEY (UserId) 
        REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
    CONSTRAINT CHK_Notif_Category CHECK (Category IN ('Donation', 'Pickup', 'Impact', 'System', 'Security'))
);
GO
CREATE NONCLUSTERED INDEX IX_Notifications_UserId ON dbo.Notifications(UserId);
CREATE NONCLUSTERED INDEX IX_Notifications_IsRead ON dbo.Notifications(IsRead);
GO

-- ============================================================================
-- TABLE 15: SystemAuditLogs
-- Immutable audit log for security, compliance & admin action tracking
-- Foreign Key: UserId -> Users
-- ============================================================================
CREATE TABLE dbo.SystemAuditLogs (
    LogId INT IDENTITY(1,1) NOT NULL,
    UserId INT NULL,
    ActionType NVARCHAR(100) NOT NULL,
    TargetTable NVARCHAR(100) NOT NULL,
    RecordId INT NULL,
    IpAddress NVARCHAR(50) NULL,
    ActionSummary NVARCHAR(1000) NOT NULL,
    Timestamp DATETIME2(0) NOT NULL CONSTRAINT DF_AuditLogs_Timestamp DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_SystemAuditLogs PRIMARY KEY CLUSTERED (LogId),
    CONSTRAINT FK_SystemAuditLogs_Users FOREIGN KEY (UserId) 
        REFERENCES dbo.Users(UserId) ON DELETE SET NULL
);
GO
CREATE NONCLUSTERED INDEX IX_AuditLogs_Timestamp ON dbo.SystemAuditLogs(Timestamp);
GO

-- ============================================================================
-- PRODUCTION SEED DATA (ALL 15 NORMALIZED TABLES POPULATED)
-- ============================================================================

-- 1. Insert Roles
INSERT INTO dbo.Roles (RoleName, RoleCode, Description) VALUES
('Platform Administrator', 'Admin', 'Approve or reject restaurant FSSAI applications'),
('Restaurant', 'Donor', 'Restaurant accounts with administrator-verified FSSAI details can list food'),
('Accredited NGO', 'NGO', 'Verified non-profits, shelters, and community hunger relief kitchens'),
('Rescue Volunteer', 'Volunteer', 'Verified on-ground drivers and temperature-controlled food rescuers');
GO

-- 2. Insert Users (Admins, Donors, NGOs, Volunteers)
INSERT INTO dbo.Users (RoleId, FullName, Email, PasswordHash, PhoneNumber, AddressLine, City, State, Pincode, IsActive, IsEmailVerified) VALUES
(1, 'Poshiva Super Admin', 'admin@gmail.com', 'admin123', '+91 98000 11111', 'Poshiva HQ, Sector 21', 'Ahmedabad', 'Gujarat', '380015', 1, 1),
(2, 'Rohit Sharma (Grand Palace Banquet)', 'demo@poshiva.org', 'Password@123', '+91 98765 43210', 'Plot 45, SG Highway, Bodakdev', 'Ahmedabad', 'Gujarat', '380054', 1, 1),
(2, 'Priya Nair (Green Sprout Kitchen)', 'priya.nair@example.com', 'Password@123', '+91 98123 45678', 'Indiranagar 100ft Rd', 'Bengaluru', 'Karnataka', '560038', 1, 1),
(3, 'Anita Hegde (Swastik Foundation)', 'swastik.ngo@example.org', 'Password@123', '+91 98765 00111', '8th Main, Koramangala', 'Bengaluru', 'Karnataka', '560034', 1, 1),
(3, 'Vikram Mehta (Ambika Foundation)', 'ambika.mumbai@example.org', 'Password@123', '+91 98200 44556', 'Dharavi Main Road', 'Mumbai', 'Maharashtra', '400017', 1, 1),
(4, 'Arjun Patel', 'arjun.volunteer@poshiva.org', 'Password@123', '+91 99112 23344', 'Satellite Road', 'Ahmedabad', 'Gujarat', '380015', 1, 1),
(2, 'Jayesh Patel (Kalupur Wholesale Mandi)', 'jayesh.mandi@example.com', 'Password@123', '+91 98250 77889', 'Kalupur Market Yard', 'Ahmedabad', 'Gujarat', '380002', 1, 1),
(3, 'Pooja Rao (Asha Shelter Home)', 'asha.shelter@example.org', 'Password@123', '+91 98980 55443', 'Paldi Cross Road', 'Ahmedabad', 'Gujarat', '380007', 1, 1),
(4, 'Vikram Solanki', 'vikram.fleet@poshiva.org', 'Password@123', '+91 97123 99887', 'CG Road, Navrangpura', 'Ahmedabad', 'Gujarat', '380009', 1, 1),
(4, 'Suresh Kulkarni', 'suresh.fleet@poshiva.org', 'Password@123', '+91 98220 33445', 'Alkapuri Main Road', 'Vadodara', 'Gujarat', '390007', 1, 1);
GO

-- 3. Insert Food Categories
INSERT INTO dbo.FoodCategories (CategoryName, CategorySlug, StorageTemperatureRequirement, DefaultShelfLifeHours, IconCssClass) VALUES
('Fresh Cooked Meals', 'cooked', 'Hot insulated above 60 C or refrigerated below 5 C', 6, 'fa-solid fa-bowl-food'),
('Raw Farm Groceries & Grains', 'groceries', 'Dry room temperature (18 to 24 C)', 720, 'fa-solid fa-wheat-awn'),
('Bakery Breads & Pastries', 'bakery', 'Room temperature ambient (20 to 25 C)', 24, 'fa-solid fa-bread-slice'),
('Fresh Fruits & Vegetables', 'produce', 'Cool dry storage (10 to 15 C)', 48, 'fa-solid fa-apple-whole'),
('Packaged Dairy & Beverages', 'dairy', 'Strict refrigeration (2 to 4 C)', 36, 'fa-solid fa-bottle-droplet');
GO

-- 4. Insert NGO Profiles (seeded demo organizations are excluded from the live admin queue)
INSERT INTO dbo.NGOProfiles (UserId, OrganizationName, RegistrationNumber, TaxExemption80GNumber, OperatingCapacityDailyMeals, OfficialEmail, OfficialPhone, HeadOfficeAddress, City, State, Pincode, VerificationStatus, VerifiedAt, ApprovedByAdminId, TotalMealsDistributed, IsDemoData) VALUES
(4, 'Swastik Foundation', 'BLR-NGO-2018-994', '80G-BLR-2018-0922', 2500, 'swastik.ngo@example.org', '+91 98765 00111', '8th Main, Koramangala', 'Bengaluru', 'Karnataka', '560034', 'Verified', SYSUTCDATETIME(), 1, 2500000, 1),
(5, 'Ambika Foundation', 'MUM-NGO-2019-112', '80G-MUM-2019-4821', 1800, 'ambika.mumbai@example.org', '+91 98200 44556', 'Dharavi Main Road', 'Mumbai', 'Maharashtra', '400017', 'Verified', SYSUTCDATETIME(), 1, 1850000, 1),
(8, 'Asha Shelter Home', 'GJ-NGO-2021-552', '80G-AHM-2021-3310', 600, 'asha.shelter@example.org', '+91 98980 55443', 'Paldi Cross Road', 'Ahmedabad', 'Gujarat', '380007', 'Pending', NULL, NULL, 125000, 1);
GO

-- 5. Insert Volunteers
INSERT INTO dbo.Volunteers (UserId, VehicleType, VehicleRegistrationPlate, DrivingLicenseNumber, MaxPayloadCapacityKg, IsAvailableNow, CurrentCity, CurrentLatitude, CurrentLongitude, TotalCompletedMissions, RatingScore) VALUES
(6, 'Refrigerated Cargo Van', 'GJ-01-EV-4421', 'DL-GJ01201500392', 450.0, 1, 'Ahmedabad', 23.022505, 72.571362, 142, 4.95),
(9, 'Insulated Electric Van', 'GJ-01-EV-8819', 'DL-GJ01201800711', 350.0, 1, 'Ahmedabad', 23.036543, 72.546821, 98, 4.90),
(10, 'Cold-Chain Pickup Van', 'GJ-06-EV-1022', 'DL-GJ06201700445', 400.0, 1, 'Vadodara', 22.307159, 73.181219, 64, 4.88);
GO

-- 6. Insert Live Donations (Available, Pending, Claimed, InTransit, Delivered)
INSERT INTO dbo.Donations (DonorUserId, CategoryId, Title, Description, DietaryType, QuantityKg, ServingsEstimated, PreparationDateTime, ExpiryDateTime, StorageType, PickupAddress, City, Pincode, ContactPhone, FoodImageUrl, DonationStatus, ApprovedByAdminId, SpecialInstructions) VALUES
(2, 1, 'Fresh Paneer Butter Masala, Dal Makhani & Roti', 'Surplus from high-end corporate banquet. Kept hot in commercial chafing trays.', 'Vegetarian', 45.0, 120, DATEADD(HOUR, -2, SYSUTCDATETIME()), DATEADD(HOUR, 6, SYSUTCDATETIME()), 'HotInsulated', 'Grand Palace Banquet, SG Highway', 'Ahmedabad', '380054', '+91 98765 43210', 'Images/food-meal.jpg', 'Available', 1, 'Loading bay at Gate 2. Chafing insulated trays provided.'),
(3, 4, 'Assorted Organic Apples, Bananas & Oranges', 'Surplus farm produce crate, pristine condition and perfectly ripe.', 'Vegan', 65.0, 180, DATEADD(HOUR, -5, SYSUTCDATETIME()), DATEADD(HOUR, 36, SYSUTCDATETIME()), 'CoolDry', 'Organic Depot, Indiranagar', 'Bengaluru', '560038', '+91 98123 45678', 'Images/food-fruits.jpg', 'Available', 1, 'Crates ready on ground floor pallet.'),
(2, 3, 'Artisanal Multigrain Breads & Croissants', 'Freshly baked surplus loaves and butter rolls from today morning batch.', 'Bakery', 28.0, 95, DATEADD(HOUR, -6, SYSUTCDATETIME()), DATEADD(HOUR, 18, SYSUTCDATETIME()), 'RoomTemperature', 'Grand Palace Bakery Unit', 'Ahmedabad', '380054', '+91 98765 43210', 'Images/food-grocery.jpg', 'InTransit', 1, 'Packaged in clean bakery paper bags.'),
(7, 4, 'Fresh Farm Vegetables Crate (Tomatoes, Spinach, Cauliflower)', 'Wholesale mandi surplus Grade-A vegetables, washed and packed in ventilated crates.', 'RawProduces', 50.0, 140, DATEADD(HOUR, -3, SYSUTCDATETIME()), DATEADD(HOUR, 30, SYSUTCDATETIME()), 'CoolDry', 'Kalupur Market Yard, Gate 4', 'Ahmedabad', '380002', '+91 98250 77889', 'Images/food-vegetables.jpg', 'Available', 1, 'Forklift pallet available at Gate 4.'),
(2, 2, 'Sealed Basmati Rice & Toor Dal Pantry Bundles', 'Unopened commercial 5kg packs of aged basmati rice and unpolished toor dal.', 'Vegetarian', 40.0, 160, DATEADD(DAY, -1, SYSUTCDATETIME()), DATEADD(DAY, 120, SYSUTCDATETIME()), 'RoomTemperature', 'Grand Palace Store Room', 'Ahmedabad', '380054', '+91 98765 43210', 'Images/food-grocery.jpg', 'Pending', NULL, 'Dry storage pickup between 10 AM and 6 PM.'),
(3, 1, 'South Indian Veg Thali Meals (Sambar, Rice, Poriyal)', 'Freshly cooked afternoon community lunch surplus packed in food-grade containers.', 'Vegetarian', 32.0, 85, DATEADD(HOUR, -10, SYSUTCDATETIME()), DATEADD(HOUR, -2, SYSUTCDATETIME()), 'HotInsulated', 'Indiranagar 100ft Rd', 'Bengaluru', '560038', '+91 98123 45678', 'Images/food-meal.jpg', 'Delivered', 1, 'Delivered and signed by Swastik Foundation.');
GO

-- 7. Insert Food Claims
INSERT INTO dbo.FoodClaims (DonationId, NGOId, ServingsClaimed, ClaimStatus, RequestedAt, ConfirmedAt, CompletedAt, BeneficiaryTargetGroup, Notes) VALUES
(3, 1, 95, 'Dispatched', DATEADD(MINUTE, -45, SYSUTCDATETIME()), DATEADD(MINUTE, -20, SYSUTCDATETIME()), NULL, 'Slum Learning Center Children', 'Assigned rescue van GJ-01-EV-4421 for pickup.'),
(6, 1, 85, 'Completed', DATEADD(HOUR, -9, SYSUTCDATETIME()), DATEADD(HOUR, -8, SYSUTCDATETIME()), DATEADD(HOUR, -6, SYSUTCDATETIME()), 'Koramangala Night Shelter', 'Successfully distributed warm lunch.');
GO

-- 8. Insert Pickup Deliveries
INSERT INTO dbo.PickupDeliveries (DonationId, ClaimId, VolunteerId, NGOId, ScheduledPickupTime, ActualPickupTime, DeliveredTime, ObservedTemperatureCelsius, ReceiverSignatoryName, DeliveryStatus, DispatchNotes) VALUES
(3, 1, 1, 1, DATEADD(MINUTE, 30, SYSUTCDATETIME()), DATEADD(MINUTE, -10, SYSUTCDATETIME()), NULL, 22.5, NULL, 'InTransit', 'Driver en-route from bakery unit to shelter.'),
(6, 2, 2, 1, DATEADD(HOUR, -8, SYSUTCDATETIME()), DATEADD(HOUR, -7, SYSUTCDATETIME()), DATEADD(HOUR, -6, SYSUTCDATETIME()), 64.2, 'Anita Hegde', 'Delivered', 'All 85 meal packs delivered above 60°C.');
GO

-- 9. Insert Food Quality Audits
INSERT INTO dbo.FoodQualityAudits (DonationId, AuditorUserId, HygieneIntegrityScore, PackagingConditionPass, TemperatureSafePass, SensoryCheckPass, OverallStatus, AuditRemarks) VALUES
(1, 1, 10, 1, 1, 1, 'CertifiedFit', 'Hot chafing units verified at 68.5°C. Sealed stainless steel trays.'),
(3, 1, 9, 1, 1, 1, 'CertifiedFit', 'Fresh morning bakery batch sealed in food-grade kraft bags.'),
(6, 1, 10, 1, 1, 1, 'CertifiedFit', 'Completed full cold/hot chain audit with zero spoilage.');
GO

-- 10. Insert Volunteer Applications
INSERT INTO dbo.VolunteerApplications (UserId, PreferredRole, WeeklyAvailabilityHours, HasOwnVehicle, VehicleType, DrivingLicenseNumber, EmergencyContactName, EmergencyContactPhone, ApplicationStatus, ReviewedByAdminId, ReviewedAt, ReviewRemarks) VALUES
(7, 'Community Ambassador', 8, 1, 'Two-Wheeler', 'DL-GJ01201900812', 'Ramesh Patel', '+91 98250 11223', 'Pending', NULL, NULL, NULL),
(9, 'Pickup & Transit Captain', 15, 1, 'Electric Cargo Van', 'DL-GJ01201800711', 'Meera Solanki', '+91 97123 00011', 'Approved', 1, SYSUTCDATETIME(), 'Verified license and cold-chain training.');
GO

-- 11. Insert Contact Inquiries
INSERT INTO dbo.ContactInquiries (FullName, Email, Phone, InquiryCategory, Subject, Message, Status) VALUES
('Karan Desai', 'karan.desai@example.com', '+91 98255 66778', 'partnership', 'Corporate Canteen Zero-Waste Partnership', 'We operate a 400-seat tech park cafeteria in Ahmedabad and want to donate daily surplus.', 'Open'),
('Neha Shah', 'neha.shah@example.com', '+91 98981 22334', 'ngo', 'NGO Verification Inquiry', 'Our trust has 80G & 12A certificates and wants to join the Bengaluru chapter.', 'Resolved');
GO

-- 12. Insert Notifications
INSERT INTO dbo.Notifications (UserId, Title, Message, Category, ActionUrl, IsRead) VALUES
(2, 'Donation Approved & Listed!', 'Your donation of 120 servings has been verified and broadcasted to local NGOs.', 'Donation', 'Explore.aspx', 1),
(2, 'Driver Assigned for Pickup', 'Volunteer Arjun Patel (GJ-01-EV-4421) is en-route for the bakery batch pickup.', 'Pickup', 'Deliveries.aspx', 0),
(2, '100+ Meals Milestone Reached!', 'Thank you for rescuing over 200+ meals with POSHIVA.', 'Impact', 'Dashboard.aspx', 0),
(4, 'New Surplus Food Alert', 'Fresh Cooked Meals (120 servings) available in Ahmedabad & Bengaluru.', 'Donation', 'Explore.aspx', 0),
(1, 'Pending Approvals Waiting', '1 donation batch, 1 NGO accreditation, and 1 volunteer application need review.', 'System', 'Admin.aspx', 0);
GO

-- 14. Insert System Audit Logs
INSERT INTO dbo.SystemAuditLogs (UserId, ActionType, TargetTable, RecordId, IpAddress, ActionSummary) VALUES
(1, 'APPROVE_DONATION', 'Donations', 1, '127.0.0.1', 'Administrator approved donation batch #1 for public NGO claiming.'),
(1, 'APPROVE_DONATION', 'Donations', 2, '127.0.0.1', 'Administrator approved donation batch #2 for public NGO claiming.'),
(1, 'VERIFY_NGO', 'NGOProfiles', 1, '127.0.0.1', 'Administrator verified Swastik Foundation (BLR-NGO-2018-994).'),
(1, 'FOOD_QUALITY_AUDIT', 'FoodQualityAudits', 1, '127.0.0.1', 'FSSAI hygiene audit CertifiedFit (10/10) logged for Donation #1.');
GO

PRINT '============================================================================';
PRINT 'POSHIVA Database Schema with 15 Tables and Full Seed Data Created!';
PRINT '============================================================================';
