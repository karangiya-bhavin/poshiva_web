using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Deliveries : Page
{
    protected bool CanManageFleet
    {
        get
        {
            string role = Convert.ToString(Session["Role"]);
            return string.Equals(role, "Volunteer", StringComparison.OrdinalIgnoreCase);
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=Deliveries.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }
        if (!CanManageFleet)
        {
            Response.Redirect("Dashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            BindAll();
        }
    }

    private void BindAll()
    {
        DataTable deliveries = DbHelper.ExecuteQuery(@"
            SELECT pd.DeliveryId, pd.DonationId, pd.DeliveryStatus, pd.ScheduledPickupTime,
                   pd.ActualPickupTime, pd.DeliveredTime, pd.ObservedTemperatureCelsius, pd.DispatchNotes,
                   d.Title AS FoodTitle, d.City, d.ServingsEstimated,
                   n.OrganizationName AS NgoName,
                   vu.FullName AS DriverName, v.VehicleRegistrationPlate
            FROM dbo.PickupDeliveries pd
            INNER JOIN dbo.Donations d ON pd.DonationId = d.DonationId
            INNER JOIN dbo.NGOProfiles n ON pd.NGOId = n.NGOId
            INNER JOIN dbo.Volunteers v ON pd.VolunteerId = v.VolunteerId
            INNER JOIN dbo.Users vu ON v.UserId = vu.UserId
            WHERE (@IsAdmin = 1 OR v.UserId = @UserId)
            ORDER BY CASE WHEN pd.DeliveryStatus = 'Delivered' THEN 1 ELSE 0 END, pd.CreatedAt DESC",
            DbHelper.Parameter("@IsAdmin", string.Equals(Convert.ToString(Session["Role"]), "Admin", StringComparison.OrdinalIgnoreCase)),
            DbHelper.Parameter("@UserId", Session["UserId"]));
        rptDeliveries.DataSource = deliveries;
        rptDeliveries.DataBind();
        pnlEmptyDeliveries.Visible = deliveries.Rows.Count == 0;

        DataTable audits = DbHelper.ExecuteQuery(@"
            SELECT TOP 20 a.AuditId, a.DonationId, d.Title AS FoodTitle, u.FullName AS AuditorName,
                   a.HygieneIntegrityScore, a.PackagingConditionPass, a.TemperatureSafePass,
                   a.SensoryCheckPass, a.OverallStatus, a.AuditRemarks, a.AuditedAt
            FROM dbo.FoodQualityAudits a
            INNER JOIN dbo.Donations d ON a.DonationId = d.DonationId
            INNER JOIN dbo.Users u ON a.AuditorUserId = u.UserId
            ORDER BY a.AuditedAt DESC");
        rptAudits.DataSource = audits;
        rptAudits.DataBind();
        pnlEmptyAudits.Visible = audits.Rows.Count == 0;

        pnlAuditForm.Visible = CanManageFleet;
        if (CanManageFleet)
        {
            DataTable dons = DbHelper.ExecuteQuery(
                "SELECT DonationId, CONCAT('#DON-', DonationId, ' - ', Title) AS Label FROM dbo.Donations WHERE DonationStatus <> 'Cancelled' ORDER BY DonationId DESC");
            ddlAuditDonation.DataSource = dons;
            ddlAuditDonation.DataTextField = "Label";
            ddlAuditDonation.DataValueField = "DonationId";
            ddlAuditDonation.DataBind();
        }
    }

    protected void rptDeliveries_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (!CanManageFleet) return;

        int deliveryId;
        if (!int.TryParse(Convert.ToString(e.CommandArgument), out deliveryId)) return;

        string newStatus = null;
        if (e.CommandName == "MarkPickedUp") newStatus = "PickedUp";
        else if (e.CommandName == "MarkDelivered") newStatus = "Delivered";
        if (newStatus == null) return;

        int userId = Convert.ToInt32(Session["UserId"]);
        bool isAdmin = string.Equals(Convert.ToString(Session["Role"]), "Admin", StringComparison.OrdinalIgnoreCase);
        int donorUserId;
        int ngoUserId;
        bool updated = UpdateDeliveryStatus(deliveryId, userId, isAdmin, newStatus, out donorUserId, out ngoUserId);

        if (updated)
        {
            string notification = newStatus == "PickedUp"
                ? "Your food rescue pickup has been completed and is now in transit."
                : "Your food rescue delivery has been completed.";
            PoshivaService.CreateNotification(donorUserId, "Delivery " + newStatus, notification, "Pickup", "Dashboard.aspx");
            PoshivaService.CreateNotification(ngoUserId, "Delivery " + newStatus, notification, "Pickup", "Deliveries.aspx");
            PoshivaService.LogAudit(userId, "DELIVERY_" + newStatus.ToUpperInvariant(), "PickupDeliveries", deliveryId,
                string.Format("User #{0} updated delivery #{1} to {2}.", userId, deliveryId, newStatus));
        }

        BindAll();
        ClientScript.RegisterStartupScript(GetType(), "delivUpd",
            updated
                ? "window.showToast('Delivery Updated', 'The mission status was saved.', 'success');"
                : "window.showToast('Action Unavailable', 'This mission is not assigned to you or cannot transition from its current status.', 'warning');", true);
    }

    private static bool UpdateDeliveryStatus(int deliveryId, int userId, bool isAdmin, string newStatus, out int donorUserId, out int ngoUserId)
    {
        donorUserId = 0;
        ngoUserId = 0;
        string expectedDeliveryStatus = newStatus == "PickedUp" ? "Assigned" : "PickedUp";
        string expectedDonationStatus = newStatus == "PickedUp" ? "Claimed" : "InTransit";
        string deliveryUpdate = newStatus == "PickedUp"
            ? "UPDATE dbo.PickupDeliveries SET DeliveryStatus = 'PickedUp', ActualPickupTime = SYSUTCDATETIME()"
            : "UPDATE dbo.PickupDeliveries SET DeliveryStatus = 'Delivered', DeliveredTime = SYSUTCDATETIME()";
        string donationStatus = newStatus == "PickedUp" ? "InTransit" : "Delivered";

        using (var connection = DbHelper.GetOpenConnection())
        using (var transaction = connection.BeginTransaction())
        {
            try
            {
                using (var command = new SqlCommand(deliveryUpdate + @"
                    FROM dbo.PickupDeliveries pd
                    INNER JOIN dbo.Donations d ON pd.DonationId = d.DonationId
                    WHERE pd.DeliveryId = @DeliveryId AND pd.DeliveryStatus = @ExpectedDeliveryStatus
                      AND d.DonationStatus = @ExpectedDonationStatus
                      AND (@IsAdmin = 1 OR EXISTS (
                          SELECT 1 FROM dbo.Volunteers v
                          WHERE v.VolunteerId = pd.VolunteerId AND v.UserId = @UserId))",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DeliveryId", deliveryId));
                    command.Parameters.Add(DbHelper.Parameter("@ExpectedDeliveryStatus", expectedDeliveryStatus));
                    command.Parameters.Add(DbHelper.Parameter("@ExpectedDonationStatus", expectedDonationStatus));
                    command.Parameters.Add(DbHelper.Parameter("@IsAdmin", isAdmin));
                    command.Parameters.Add(DbHelper.Parameter("@UserId", userId));
                    if (command.ExecuteNonQuery() != 1)
                    {
                        transaction.Rollback();
                        return false;
                    }
                }

                using (var command = new SqlCommand(@"
                    UPDATE d SET DonationStatus = @DonationStatus
                    FROM dbo.Donations d
                    INNER JOIN dbo.PickupDeliveries pd ON d.DonationId = pd.DonationId
                    WHERE pd.DeliveryId = @DeliveryId AND d.DonationStatus = @ExpectedDonationStatus",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DonationStatus", donationStatus));
                    command.Parameters.Add(DbHelper.Parameter("@DeliveryId", deliveryId));
                    command.Parameters.Add(DbHelper.Parameter("@ExpectedDonationStatus", expectedDonationStatus));
                    if (command.ExecuteNonQuery() != 1)
                    {
                        transaction.Rollback();
                        return false;
                    }
                }

                if (newStatus == "Delivered")
                {
                    using (var command = new SqlCommand(@"
                        UPDATE fc SET ClaimStatus = 'Completed', CompletedAt = SYSUTCDATETIME()
                        FROM dbo.FoodClaims fc
                        INNER JOIN dbo.PickupDeliveries pd ON fc.ClaimId = pd.ClaimId
                        WHERE pd.DeliveryId = @DeliveryId AND fc.ClaimStatus = 'Dispatched';
                        UPDATE v SET IsAvailableNow = 1, TotalCompletedMissions = TotalCompletedMissions + 1
                        FROM dbo.Volunteers v
                        INNER JOIN dbo.PickupDeliveries pd ON v.VolunteerId = pd.VolunteerId
                        WHERE pd.DeliveryId = @DeliveryId;",
                        connection, transaction))
                    {
                        command.Parameters.Add(DbHelper.Parameter("@DeliveryId", deliveryId));
                        command.ExecuteNonQuery();
                    }
                }

                using (var command = new SqlCommand(@"
                    SELECT d.DonorUserId, n.UserId AS NgoUserId
                    FROM dbo.PickupDeliveries pd
                    INNER JOIN dbo.Donations d ON pd.DonationId = d.DonationId
                    INNER JOIN dbo.NGOProfiles n ON pd.NGOId = n.NGOId
                    WHERE pd.DeliveryId = @DeliveryId",
                    connection, transaction))
                {
                    command.Parameters.Add(DbHelper.Parameter("@DeliveryId", deliveryId));
                    using (var reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            donorUserId = Convert.ToInt32(reader["DonorUserId"]);
                            ngoUserId = Convert.ToInt32(reader["NgoUserId"]);
                        }
                    }
                }

                transaction.Commit();
                return true;
            }
            catch
            {
                transaction.Rollback();
                throw;
            }
        }
    }

    protected void BtnSubmitAudit_Click(object sender, EventArgs e)
    {
        if (!CanManageFleet || ddlAuditDonation.SelectedValue == "") return;

        int donationId = Convert.ToInt32(ddlAuditDonation.SelectedValue);
        int userId = Convert.ToInt32(Session["UserId"]);
        int score;
        if (!int.TryParse(ddlHygieneScore.SelectedValue, out score)) score = 10;

        DbHelper.ExecuteNonQuery(
            "INSERT INTO dbo.FoodQualityAudits (DonationId, AuditorUserId, HygieneIntegrityScore, PackagingConditionPass, TemperatureSafePass, SensoryCheckPass, OverallStatus, AuditRemarks) " +
            "VALUES (@DonationId, @AuditorId, @Score, @Pack, @Temp, @Sensory, @Status, @Remarks)",
            DbHelper.Parameter("@DonationId", donationId),
            DbHelper.Parameter("@AuditorId", userId),
            DbHelper.Parameter("@Score", score),
            DbHelper.Parameter("@Pack", chkPackPass.Checked),
            DbHelper.Parameter("@Temp", chkTempPass.Checked),
            DbHelper.Parameter("@Sensory", chkSensoryPass.Checked),
            DbHelper.Parameter("@Status", ddlAuditStatus.SelectedValue),
            DbHelper.Parameter("@Remarks", txtAuditRemarks.Text.Trim()));

        PoshivaService.LogAudit(userId, "FOOD_QUALITY_AUDIT", "FoodQualityAudits", donationId,
            string.Format("Auditor #{0} logged FSSAI quality audit ({1}, {2}/10) for Donation #{3}.", userId, ddlAuditStatus.SelectedValue, score, donationId));

        txtAuditRemarks.Text = string.Empty;
        BindAll();
        ClientScript.RegisterStartupScript(GetType(), "auditOk",
            "window.showToast('Audit Recorded', 'FSSAI hygiene audit saved to FoodQualityAudits.', 'success');", true);
    }
}
