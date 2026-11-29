-- Apply once to an existing PoshivaDB database before deploying this version.
IF EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.Users') AND name = 'State' AND is_nullable = 0
)
    ALTER TABLE dbo.Users ALTER COLUMN State NVARCHAR(100) NULL;

IF EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.Users') AND name = 'Pincode' AND is_nullable = 0
)
    ALTER TABLE dbo.Users ALTER COLUMN Pincode NVARCHAR(10) NULL;

IF OBJECT_ID('dbo.RestaurantProfiles', 'U') IS NULL
BEGIN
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

    CREATE NONCLUSTERED INDEX IX_RestaurantProfiles_Status
        ON dbo.RestaurantProfiles(VerificationStatus);
END;
