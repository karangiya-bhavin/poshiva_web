-- Apply once to an existing PoshivaDB database before enabling JPG photo uploads.
IF OBJECT_ID('dbo.DonationImages', 'U') IS NULL
BEGIN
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

    CREATE NONCLUSTERED INDEX IX_DonationImages_DonationId
        ON dbo.DonationImages(DonationId);
END;

UPDATE dbo.FoodCategories
SET StorageTemperatureRequirement = CASE CategorySlug
    WHEN 'cooked' THEN 'Hot insulated above 60 C or refrigerated below 5 C'
    WHEN 'groceries' THEN 'Dry room temperature (18 to 24 C)'
    WHEN 'bakery' THEN 'Room temperature ambient (20 to 25 C)'
    WHEN 'produce' THEN 'Cool dry storage (10 to 15 C)'
    WHEN 'dairy' THEN 'Strict refrigeration (2 to 4 C)'
END
WHERE CategorySlug IN ('cooked', 'groceries', 'bakery', 'produce', 'dairy');
