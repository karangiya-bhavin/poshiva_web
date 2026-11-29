-- Apply once to an existing PoshivaDB before enabling NGO tax-proof uploads and admin review.
IF COL_LENGTH('dbo.NGOProfiles', 'TaxExemptionDocumentPath') IS NULL
    ALTER TABLE dbo.NGOProfiles ADD TaxExemptionDocumentPath NVARCHAR(260) NULL;
GO

IF COL_LENGTH('dbo.NGOProfiles', 'IsDemoData') IS NULL
    ALTER TABLE dbo.NGOProfiles
        ADD IsDemoData BIT NOT NULL CONSTRAINT DF_NGOProfiles_IsDemoData DEFAULT 0 WITH VALUES;
GO

UPDATE dbo.NGOProfiles
SET IsDemoData = 1
WHERE RegistrationNumber IN ('BLR-NGO-2018-994', 'MUM-NGO-2019-112', 'GJ-NGO-2021-552')
  AND IsDemoData = 0;
GO
