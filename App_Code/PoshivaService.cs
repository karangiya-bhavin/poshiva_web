using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web;

/// <summary>
/// Centralized data & domain service for POSHIVA Food Rescue Platform.
/// All pages use this service for consistent, parameterized SQL Server operations.
/// </summary>
public static class PoshivaService
{
    public static void LogAudit(int? userId, string actionType, string targetTable, int? recordId, string summary)
    {
        try
        {
            string ip = "127.0.0.1";
            if (HttpContext.Current != null && HttpContext.Current.Request != null)
            {
                ip = HttpContext.Current.Request.UserHostAddress ?? "127.0.0.1";
            }

            DbHelper.ExecuteNonQuery(
                "INSERT INTO dbo.SystemAuditLogs (UserId, ActionType, TargetTable, RecordId, IpAddress, ActionSummary) " +
                "VALUES (@UserId, @ActionType, @TargetTable, @RecordId, @IpAddress, @ActionSummary)",
                DbHelper.Parameter("@UserId", userId.HasValue ? (object)userId.Value : DBNull.Value),
                DbHelper.Parameter("@ActionType", actionType),
                DbHelper.Parameter("@TargetTable", targetTable),
                DbHelper.Parameter("@RecordId", recordId.HasValue ? (object)recordId.Value : DBNull.Value),
                DbHelper.Parameter("@IpAddress", ip),
                DbHelper.Parameter("@ActionSummary", summary));
        }
        catch
        {
            // Audit logging should never crash user-facing workflows
        }
    }

    public static void CreateNotification(int userId, string title, string message, string category, string actionUrl)
    {
        try
        {
            DbHelper.ExecuteNonQuery(
                "INSERT INTO dbo.Notifications (UserId, Title, Message, Category, ActionUrl, IsRead) " +
                "VALUES (@UserId, @Title, @Message, @Category, @ActionUrl, 0)",
                DbHelper.Parameter("@UserId", userId),
                DbHelper.Parameter("@Title", title),
                DbHelper.Parameter("@Message", message),
                DbHelper.Parameter("@Category", string.IsNullOrWhiteSpace(category) ? "System" : category),
                DbHelper.Parameter("@ActionUrl", string.IsNullOrWhiteSpace(actionUrl) ? (object)DBNull.Value : actionUrl));
        }
        catch
        {
            // Non-critical notification failure should not block primary action
        }
    }

    public static int GetUnreadNotificationCount(int userId)
    {
        try
        {
            object result = DbHelper.ExecuteScalar(
                "SELECT COUNT(1) FROM dbo.Notifications WHERE UserId = @UserId AND IsRead = 0",
                DbHelper.Parameter("@UserId", userId));
            return result == null || result == DBNull.Value ? 0 : Convert.ToInt32(result);
        }
        catch
        {
            return 0;
        }
    }

    public static DataRow GetPlatformImpactStats()
    {
        string sql = @"
            SELECT
                ISNULL((SELECT SUM(ServingsEstimated) FROM dbo.Donations WHERE DonationStatus <> 'Cancelled'), 0) AS LiveServings,
                ISNULL((SELECT SUM(QuantityKg) FROM dbo.Donations WHERE DonationStatus <> 'Cancelled'), 0) AS LiveKg,
                ISNULL((SELECT SUM(TotalMealsDistributed) FROM dbo.NGOProfiles WHERE VerificationStatus = 'Verified'), 0) AS HistoricalNgoMeals,
                (SELECT COUNT(1) FROM dbo.Donations WHERE DonationStatus = 'Available' AND ExpiryDateTime > SYSUTCDATETIME()) AS AvailableListings,
                (SELECT COUNT(1) FROM dbo.Donations WHERE DonationStatus = 'Pending') AS PendingApprovals,
                (SELECT COUNT(1) FROM dbo.NGOProfiles WHERE VerificationStatus = 'Verified') AS VerifiedNgos,
                (SELECT COUNT(1) FROM dbo.Volunteers WHERE IsAvailableNow = 1) AS ActiveVolunteers,
                (SELECT COUNT(1) FROM dbo.Volunteers) AS TotalVolunteers,
                (SELECT COUNT(1) FROM dbo.ContactInquiries WHERE Status = 'Open') AS OpenInquiries";
        DataTable dt = DbHelper.ExecuteQuery(sql);
        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    public static DataTable GetDonations(string search, string city, string categorySlug, string dietary, string statusFilter, int? topCount = null)
    {
        var sb = new StringBuilder();
        sb.Append("SELECT ");
        if (topCount.HasValue && topCount.Value > 0)
        {
            sb.AppendFormat("TOP ({0}) ", topCount.Value);
        }
        sb.Append(@"
            d.DonationId, d.DonorUserId, d.CategoryId, d.Title, d.Description, d.DietaryType,
            d.QuantityKg, d.ServingsEstimated, d.PreparationDateTime, d.ExpiryDateTime,
            d.StorageType, d.PickupAddress, d.City, d.Pincode, d.ContactPhone,
            d.FoodImageUrl, d.DonationStatus, d.SpecialInstructions, d.CreatedAt,
            c.CategoryName, c.CategorySlug, c.StorageTemperatureRequirement, c.IconCssClass,
            u.FullName AS DonorName, u.IsEmailVerified AS DonorVerified,
            DATEDIFF(MINUTE, SYSUTCDATETIME(), d.ExpiryDateTime) AS MinutesRemaining
        FROM dbo.Donations d
        INNER JOIN dbo.FoodCategories c ON d.CategoryId = c.CategoryId
        INNER JOIN dbo.Users u ON d.DonorUserId = u.UserId
        INNER JOIN dbo.RestaurantProfiles rp ON rp.UserId = u.UserId AND rp.VerificationStatus = 'Verified'
        INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId AND r.RoleCode = 'Donor'
        WHERE d.DonationStatus = 'Available' AND d.ExpiryDateTime > SYSUTCDATETIME()
          AND u.IsActive = 1 AND u.IsEmailVerified = 1 ");

        var cmdParams = new System.Collections.Generic.List<SqlParameter>();

        if (!string.IsNullOrWhiteSpace(statusFilter) && !string.Equals(statusFilter, "All", StringComparison.OrdinalIgnoreCase))
        {
            sb.Append(" AND d.DonationStatus = @Status ");
            cmdParams.Add(DbHelper.Parameter("@Status", statusFilter));
            if (string.Equals(statusFilter, "Available", StringComparison.OrdinalIgnoreCase))
            {
                sb.Append(" AND d.ExpiryDateTime > SYSUTCDATETIME() ");
            }
        }

        if (!string.IsNullOrWhiteSpace(search))
        {
            sb.Append(" AND (d.Title LIKE @Search OR d.Description LIKE @Search OR u.FullName LIKE @Search OR d.PickupAddress LIKE @Search) ");
            cmdParams.Add(DbHelper.Parameter("@Search", "%" + search.Trim() + "%"));
        }

        if (!string.IsNullOrWhiteSpace(city) && !string.Equals(city, "All", StringComparison.OrdinalIgnoreCase))
        {
            sb.Append(" AND (d.City LIKE @City OR d.PickupAddress LIKE @City) ");
            cmdParams.Add(DbHelper.Parameter("@City", "%" + city.Trim() + "%"));
        }

        if (!string.IsNullOrWhiteSpace(categorySlug) && !string.Equals(categorySlug, "all", StringComparison.OrdinalIgnoreCase))
        {
            sb.Append(" AND c.CategorySlug = @CategorySlug ");
            cmdParams.Add(DbHelper.Parameter("@CategorySlug", categorySlug.Trim().ToLowerInvariant()));
        }

        if (!string.IsNullOrWhiteSpace(dietary) && !string.Equals(dietary, "All", StringComparison.OrdinalIgnoreCase))
        {
            sb.Append(" AND d.DietaryType = @Dietary ");
            cmdParams.Add(DbHelper.Parameter("@Dietary", dietary.Trim()));
        }

        sb.Append(" ORDER BY CASE WHEN d.DonationStatus = 'Available' THEN 0 WHEN d.DonationStatus = 'Pending' THEN 1 ELSE 2 END, d.CreatedAt DESC");

        return DbHelper.ExecuteQuery(sb.ToString(), cmdParams.ToArray());
    }

    public static DataRow GetDonationById(int donationId)
    {
        DataTable dt = DbHelper.ExecuteQuery(@"
            SELECT TOP 1
                d.*, c.CategoryName, c.CategorySlug, c.StorageTemperatureRequirement, c.IconCssClass,
                u.FullName AS DonorName, u.Email AS DonorEmail, u.IsEmailVerified AS DonorVerified, u.City AS DonorCity
            FROM dbo.Donations d
            INNER JOIN dbo.FoodCategories c ON d.CategoryId = c.CategoryId
            INNER JOIN dbo.Users u ON d.DonorUserId = u.UserId
            INNER JOIN dbo.RestaurantProfiles rp ON rp.UserId = u.UserId AND rp.VerificationStatus = 'Verified'
            INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId AND r.RoleCode = 'Donor'
            WHERE d.DonationId = @DonationId AND u.IsActive = 1 AND u.IsEmailVerified = 1",
            DbHelper.Parameter("@DonationId", donationId));

        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    public static DataRow GetLatestAvailableDonation()
    {
        DataTable dt = DbHelper.ExecuteQuery(@"
            SELECT TOP 1
                d.*, c.CategoryName, c.CategorySlug, c.StorageTemperatureRequirement, c.IconCssClass,
                u.FullName AS DonorName, u.Email AS DonorEmail, u.IsEmailVerified AS DonorVerified, u.City AS DonorCity
            FROM dbo.Donations d
            INNER JOIN dbo.FoodCategories c ON d.CategoryId = c.CategoryId
            INNER JOIN dbo.Users u ON d.DonorUserId = u.UserId
            INNER JOIN dbo.RestaurantProfiles rp ON rp.UserId = u.UserId AND rp.VerificationStatus = 'Verified'
            INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId AND r.RoleCode = 'Donor'
            WHERE d.DonationStatus = 'Available' AND d.ExpiryDateTime > SYSUTCDATETIME()
              AND u.IsActive = 1 AND u.IsEmailVerified = 1
            ORDER BY d.CreatedAt DESC");

        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    public static int GetVerifiedNgoId(int userId)
    {
        object result = DbHelper.ExecuteScalar(@"
            SELECT TOP 1 n.NGOId
            FROM dbo.NGOProfiles n
            INNER JOIN dbo.Users u ON n.UserId = u.UserId
            INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId
            WHERE n.UserId = @UserId AND n.VerificationStatus = 'Verified'
              AND u.IsActive = 1 AND u.IsEmailVerified = 1 AND r.RoleCode = 'NGO'",
            DbHelper.Parameter("@UserId", userId));
        return result == null || result == DBNull.Value ? 0 : Convert.ToInt32(result);
    }

    public static bool IsVerifiedRestaurant(int userId)
    {
        object result = DbHelper.ExecuteScalar(@"
            SELECT COUNT(1)
            FROM dbo.RestaurantProfiles rp
            INNER JOIN dbo.Users u ON rp.UserId = u.UserId
            INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId
            WHERE rp.UserId = @UserId AND rp.VerificationStatus = 'Verified'
              AND u.IsActive = 1 AND u.IsEmailVerified = 1 AND r.RoleCode = 'Donor'",
            DbHelper.Parameter("@UserId", userId));
        return result != null && result != DBNull.Value && Convert.ToInt32(result) > 0;
    }

    public static bool ClaimDonation(int donationId, int userId, string beneficiaryGroup, string notes, out string message)
    {
        int ngoId = GetVerifiedNgoId(userId);
        if (ngoId == 0)
        {
            message = "Only an active, verified NGO account can claim food listings.";
            return false;
        }

        int donorUserId = 0;
        int servings = 0;
        string title = string.Empty;
        string pickupAddress = string.Empty;

        using (var connection = DbHelper.GetOpenConnection())
        using (var transaction = connection.BeginTransaction(IsolationLevel.Serializable))
        {
            try
            {
                string validationMessage = null;
                using (var command = new SqlCommand(@"
                    SELECT d.DonorUserId, d.ServingsEstimated, d.Title, d.PickupAddress, d.DonationStatus, d.ExpiryDateTime
                    FROM dbo.Donations d WITH (UPDLOCK, HOLDLOCK)
                    INNER JOIN dbo.Users donor ON donor.UserId = d.DonorUserId
                        AND donor.IsActive = 1 AND donor.IsEmailVerified = 1
                    INNER JOIN dbo.Roles donorRole ON donorRole.RoleId = donor.RoleId
                        AND donorRole.RoleCode = 'Donor'
                    INNER JOIN dbo.RestaurantProfiles rp ON rp.UserId = d.DonorUserId AND rp.VerificationStatus = 'Verified'
                    WHERE d.DonationId = @DonationId", connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    using (var reader = command.ExecuteReader())
                    {
                        if (!reader.Read())
                        {
                            validationMessage = "Donation listing was not found.";
                        }
                        else
                        {
                            donorUserId = Convert.ToInt32(reader["DonorUserId"]);
                            servings = Convert.ToInt32(reader["ServingsEstimated"]);
                            title = Convert.ToString(reader["Title"]);
                            pickupAddress = Convert.ToString(reader["PickupAddress"]);
                            string status = Convert.ToString(reader["DonationStatus"]);
                            DateTime expiry = Convert.ToDateTime(reader["ExpiryDateTime"]);

                            if (donorUserId == userId)
                            {
                                validationMessage = "You cannot claim your own donation listing.";
                            }
                            else if (!string.Equals(status, "Available", StringComparison.OrdinalIgnoreCase))
                            {
                                validationMessage = "This food batch is currently '" + status + "' and cannot be claimed.";
                            }
                            else if (expiry <= DateTime.UtcNow)
                            {
                                validationMessage = "This food listing has expired and cannot be claimed.";
                            }
                        }
                    }
                }
                if (validationMessage != null)
                {
                    transaction.Rollback();
                    message = validationMessage;
                    return false;
                }

                using (var command = new SqlCommand(@"
                    UPDATE dbo.Donations SET DonationStatus = 'Claimed'
                    WHERE DonationId = @DonationId AND DonationStatus = 'Available'
                      AND ExpiryDateTime > SYSUTCDATETIME()", connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    if (command.ExecuteNonQuery() != 1)
                    {
                        transaction.Rollback();
                        message = "This food listing is no longer available to claim.";
                        return false;
                    }
                }

                using (var command = new SqlCommand(@"
                    INSERT INTO dbo.FoodClaims
                        (DonationId, NGOId, ServingsClaimed, ClaimStatus, RequestedAt, ConfirmedAt, BeneficiaryTargetGroup, Notes)
                    VALUES
                        (@DonationId, @NGOId, @Servings, 'Approved', SYSUTCDATETIME(), SYSUTCDATETIME(), @TargetGroup, @Notes)",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    command.Parameters.Add(DbHelper.Parameter("@NGOId", ngoId));
                    command.Parameters.Add(DbHelper.Parameter("@Servings", servings));
                    command.Parameters.Add(DbHelper.Parameter("@TargetGroup", string.IsNullOrWhiteSpace(beneficiaryGroup) ? "Community Shelter Meals" : beneficiaryGroup.Trim()));
                    command.Parameters.Add(DbHelper.Parameter("@Notes", string.IsNullOrWhiteSpace(notes) ? "Claimed via POSHIVA Web Portal" : notes.Trim()));
                    command.ExecuteNonQuery();
                }

                transaction.Commit();
            }
            catch
            {
                transaction.Rollback();
                throw;
            }
        }

        CreateNotification(
            donorUserId,
            "Your Donation Was Claimed!",
            string.Format("Your batch '{0}' ({1} servings) has been claimed for rescue pickup.", title, servings),
            "Pickup",
            "Dashboard.aspx");
        CreateNotification(
            userId,
            "Food Rescue Claim Confirmed",
            string.Format("You successfully claimed '{0}' ({1} servings). Please coordinate pickup at {2}.", title, servings, pickupAddress),
            "Donation",
            "FoodDetails.aspx?id=" + donationId);
        LogAudit(userId, "CLAIM_DONATION", "Donations", donationId,
            string.Format("User #{0} claimed donation #{1} ({2} servings) via NGO #{3}.", userId, donationId, servings, ngoId));

        message = "Food batch claimed! Pickup details and notifications have been sent.";
        return true;
    }

    public static bool DispatchDonation(int donationId, int adminId, out string message)
    {
        int donorUserId = 0;
        int ngoId = 0;
        int volunteerId = 0;
        int volunteerUserId = 0;
        int claimId = 0;

        using (var connection = DbHelper.GetOpenConnection())
        using (var transaction = connection.BeginTransaction(IsolationLevel.Serializable))
        {
            try
            {
                using (var command = new SqlCommand(@"
                    SELECT DonorUserId FROM dbo.Donations WITH (UPDLOCK, HOLDLOCK)
                    WHERE DonationId = @DonationId AND DonationStatus = 'Claimed'", connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    object result = command.ExecuteScalar();
                    if (result == null || result == DBNull.Value)
                    {
                        transaction.Rollback();
                        message = "Only a claimed donation can be dispatched.";
                        return false;
                    }
                    donorUserId = Convert.ToInt32(result);
                }

                using (var command = new SqlCommand(
                    "SELECT COUNT(1) FROM dbo.PickupDeliveries WITH (UPDLOCK, HOLDLOCK) WHERE DonationId = @DonationId",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    if (Convert.ToInt32(command.ExecuteScalar()) > 0)
                    {
                        transaction.Rollback();
                        message = "A delivery mission has already been created for this donation.";
                        return false;
                    }
                }

                bool hasApprovedClaim;
                using (var command = new SqlCommand(@"
                    SELECT TOP 1 ClaimId, NGOId FROM dbo.FoodClaims WITH (UPDLOCK, HOLDLOCK)
                    WHERE DonationId = @DonationId AND ClaimStatus = 'Approved'
                    ORDER BY ClaimId DESC", connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    using (var reader = command.ExecuteReader())
                    {
                        hasApprovedClaim = reader.Read();
                        if (hasApprovedClaim)
                        {
                            claimId = Convert.ToInt32(reader["ClaimId"]);
                            ngoId = Convert.ToInt32(reader["NGOId"]);
                        }
                    }
                }
                if (!hasApprovedClaim)
                {
                    transaction.Rollback();
                    message = "An approved NGO claim is required before dispatch.";
                    return false;
                }

                bool hasAvailableVolunteer;
                using (var command = new SqlCommand(@"
                    SELECT TOP 1 v.VolunteerId, v.UserId
                    FROM dbo.Volunteers v WITH (UPDLOCK, ROWLOCK)
                    INNER JOIN dbo.Users u ON v.UserId = u.UserId
                    WHERE v.IsAvailableNow = 1 AND u.IsActive = 1
                    ORDER BY v.TotalCompletedMissions ASC, v.VolunteerId ASC", connection, transaction))
                {
                    using (var reader = command.ExecuteReader())
                    {
                        hasAvailableVolunteer = reader.Read();
                        if (hasAvailableVolunteer)
                        {
                            volunteerId = Convert.ToInt32(reader["VolunteerId"]);
                            volunteerUserId = Convert.ToInt32(reader["UserId"]);
                        }
                    }
                }
                if (!hasAvailableVolunteer)
                {
                    transaction.Rollback();
                    message = "No active, available volunteer is ready for dispatch.";
                    return false;
                }

                using (var command = new SqlCommand(
                    "UPDATE dbo.Volunteers SET IsAvailableNow = 0 WHERE VolunteerId = @VolunteerId AND IsAvailableNow = 1",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@VolunteerId", volunteerId));
                    if (command.ExecuteNonQuery() != 1)
                    {
                        transaction.Rollback();
                        message = "The selected volunteer is no longer available. Please retry dispatch.";
                        return false;
                    }
                }

                using (var command = new SqlCommand(@"
                    INSERT INTO dbo.PickupDeliveries
                        (DonationId, ClaimId, VolunteerId, NGOId, ScheduledPickupTime, DeliveryStatus, DispatchNotes)
                    VALUES
                        (@DonationId, @ClaimId, @VolunteerId, @NGOId, DATEADD(MINUTE, 30, SYSUTCDATETIME()), 'Assigned', 'Dispatched via Admin Console');
                    UPDATE dbo.FoodClaims SET ClaimStatus = 'Dispatched' WHERE ClaimId = @ClaimId AND ClaimStatus = 'Approved';",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationId", donationId));
                    command.Parameters.Add(DbHelper.Parameter("@ClaimId", claimId));
                    command.Parameters.Add(DbHelper.Parameter("@VolunteerId", volunteerId));
                    command.Parameters.Add(DbHelper.Parameter("@NGOId", ngoId));
                    command.ExecuteNonQuery();
                }

                transaction.Commit();
            }
            catch
            {
                transaction.Rollback();
                throw;
            }
        }

        CreateNotification(volunteerUserId, "New Pickup Mission Assigned",
            "You have been assigned to rescue donation #" + donationId + ". Check Deliveries & Audits for pickup details.",
            "Pickup", "Deliveries.aspx");
        CreateNotification(donorUserId, "Pickup Mission Dispatched",
            "A volunteer has been assigned to your claimed donation #" + donationId + ".",
            "Pickup", "Deliveries.aspx");
        LogAudit(adminId, "DISPATCH_DELIVERY", "PickupDeliveries", donationId,
            string.Format("Admin #{0} dispatched donation #{1} via volunteer #{2}.", adminId, donationId, volunteerId));

        message = "Pickup mission assigned successfully.";
        return true;
    }

    public static DataRow GetUserDashboardStats(int userId)
    {
        DataTable dt = DbHelper.ExecuteQuery(@"
            SELECT
                COUNT(1) AS TotalBatches,
                ISNULL(SUM(ServingsEstimated), 0) AS TotalServings,
                ISNULL(SUM(QuantityKg), 0) AS TotalKg,
                ISNULL(SUM(CASE WHEN DonationStatus IN ('Available', 'Pending', 'Claimed', 'InTransit') THEN 1 ELSE 0 END), 0) AS ActiveBatches,
                ISNULL(SUM(CASE WHEN DonationStatus = 'Delivered' THEN 1 ELSE 0 END), 0) AS DeliveredBatches,
                (SELECT COUNT(1) FROM dbo.Notifications WHERE UserId = @UserId AND IsRead = 0) AS UnreadNotifications
            FROM dbo.Donations
            WHERE DonorUserId = @UserId AND DonationStatus <> 'Cancelled'",
            DbHelper.Parameter("@UserId", userId));

        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    public static DataTable GetUserDonations(int userId, string search = null)
    {
        var sb = new StringBuilder(@"
            SELECT
                d.DonationId, d.Title, d.QuantityKg, d.ServingsEstimated, d.DonationStatus,
                d.DietaryType, d.City, d.CreatedAt, d.ExpiryDateTime, c.CategoryName
            FROM dbo.Donations d
            INNER JOIN dbo.FoodCategories c ON d.CategoryId = c.CategoryId
            WHERE d.DonorUserId = @UserId ");

        if (!string.IsNullOrWhiteSpace(search))
        {
            sb.Append(" AND (d.Title LIKE @Search OR d.City LIKE @Search OR c.CategoryName LIKE @Search) ");
            sb.Append(" ORDER BY d.CreatedAt DESC");
            return DbHelper.ExecuteQuery(sb.ToString(),
                DbHelper.Parameter("@UserId", userId),
                DbHelper.Parameter("@Search", "%" + search.Trim() + "%"));
        }

        sb.Append(" ORDER BY d.CreatedAt DESC");
        return DbHelper.ExecuteQuery(sb.ToString(), DbHelper.Parameter("@UserId", userId));
    }

    public static DataTable GetUserNotifications(int userId, string category = null)
    {
        if (!string.IsNullOrWhiteSpace(category) && !string.Equals(category, "All", StringComparison.OrdinalIgnoreCase))
        {
            return DbHelper.ExecuteQuery(
                "SELECT NotificationId, Title, Message, Category, ActionUrl, IsRead, CreatedAt " +
                "FROM dbo.Notifications WHERE UserId = @UserId AND Category = @Category ORDER BY CreatedAt DESC",
                DbHelper.Parameter("@UserId", userId),
                DbHelper.Parameter("@Category", category));
        }

        return DbHelper.ExecuteQuery(
            "SELECT NotificationId, Title, Message, Category, ActionUrl, IsRead, CreatedAt " +
            "FROM dbo.Notifications WHERE UserId = @UserId ORDER BY CreatedAt DESC",
            DbHelper.Parameter("@UserId", userId));
    }

    public static void MarkNotificationRead(int notificationId, int userId)
    {
        DbHelper.ExecuteNonQuery(
            "UPDATE dbo.Notifications SET IsRead = 1 WHERE NotificationId = @NotificationId AND UserId = @UserId",
            DbHelper.Parameter("@NotificationId", notificationId),
            DbHelper.Parameter("@UserId", userId));
    }

    public static void MarkAllNotificationsRead(int userId)
    {
        DbHelper.ExecuteNonQuery(
            "UPDATE dbo.Notifications SET IsRead = 1 WHERE UserId = @UserId AND IsRead = 0",
            DbHelper.Parameter("@UserId", userId));
    }

    public static DataTable GetNGOs(string search = null, string status = "Verified")
    {
        var sb = new StringBuilder(@"
            SELECT n.NGOId, n.OrganizationName, n.RegistrationNumber, n.TaxExemption80GNumber,
                   n.OperatingCapacityDailyMeals, n.OfficialEmail, n.OfficialPhone,
                   n.HeadOfficeAddress, n.City, n.State, n.Pincode, n.VerificationStatus,
                   n.TotalMealsDistributed, n.CreatedAt, u.FullName AS ContactPerson
            FROM dbo.NGOProfiles n
            INNER JOIN dbo.Users u ON n.UserId = u.UserId
            WHERE 1 = 1 ");

        var list = new System.Collections.Generic.List<SqlParameter>();
        if (!string.IsNullOrWhiteSpace(status) && !string.Equals(status, "All", StringComparison.OrdinalIgnoreCase))
        {
            sb.Append(" AND n.VerificationStatus = @Status ");
            list.Add(DbHelper.Parameter("@Status", status));
        }
        if (!string.IsNullOrWhiteSpace(search))
        {
            sb.Append(" AND (n.OrganizationName LIKE @Search OR n.City LIKE @Search OR n.State LIKE @Search) ");
            list.Add(DbHelper.Parameter("@Search", "%" + search.Trim() + "%"));
        }
        sb.Append(" ORDER BY n.TotalMealsDistributed DESC, n.CreatedAt DESC");
        return DbHelper.ExecuteQuery(sb.ToString(), list.ToArray());
    }
}
