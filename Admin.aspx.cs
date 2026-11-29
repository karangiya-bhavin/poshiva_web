using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!string.Equals(Convert.ToString(Session["Role"]), "Admin", StringComparison.OrdinalIgnoreCase))
        {
            Response.Redirect("Login.aspx?returnUrl=Admin.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            LoadApplications();
        }
    }

    private void LoadApplications()
    {
        DataTable restaurants = DbHelper.ExecuteQuery(@"
            SELECT rp.RestaurantId, rp.RestaurantName, rp.FssaiLicenseNumber, rp.VerificationStatus,
                   u.FullName, u.Email, u.City, u.State
            FROM dbo.RestaurantProfiles rp
            INNER JOIN dbo.Users u ON rp.UserId = u.UserId
            ORDER BY CASE WHEN rp.VerificationStatus = 'Pending' THEN 0 ELSE 1 END, rp.CreatedAt DESC");
        rptAdminRestaurants.DataSource = restaurants;
        rptAdminRestaurants.DataBind();
        pnlNoRestaurants.Visible = restaurants.Rows.Count == 0;
        litPendingRestaurants.Text = CountPending(restaurants, "VerificationStatus").ToString();

        DataTable organizations = DbHelper.ExecuteQuery(@"
            SELECT NGOId, OrganizationName, RegistrationNumber, OperatingCapacityDailyMeals,
                   OfficialEmail, City, State, VerificationStatus, TaxExemptionDocumentPath
            FROM dbo.NGOProfiles
            WHERE VerificationStatus = 'Pending' AND IsDemoData = 0
            ORDER BY CreatedAt ASC");
        rptAdminNgos.DataSource = organizations;
        rptAdminNgos.DataBind();
        pnlNoOrganizations.Visible = organizations.Rows.Count == 0;
        litPendingOrganizations.Text = organizations.Rows.Count.ToString();
    }

    protected void rptAdminRestaurants_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int restaurantId;
        if ((e.CommandName != "ApproveRestaurant" && e.CommandName != "RejectRestaurant") ||
            !int.TryParse(Convert.ToString(e.CommandArgument), out restaurantId))
        {
            return;
        }

        int adminId = Convert.ToInt32(Session["UserId"]);
        string status = e.CommandName == "ApproveRestaurant" ? "Verified" : "Rejected";
        int updated = DbHelper.ExecuteNonQuery(@"
            UPDATE dbo.RestaurantProfiles
            SET VerificationStatus = @Status,
                VerifiedAt = CASE WHEN @Status = 'Verified' THEN SYSUTCDATETIME() ELSE NULL END,
                ApprovedByAdminId = @AdminId
            WHERE RestaurantId = @RestaurantId AND VerificationStatus = 'Pending'",
            DbHelper.Parameter("@Status", status),
            DbHelper.Parameter("@AdminId", adminId),
            DbHelper.Parameter("@RestaurantId", restaurantId));

        if (updated != 1)
        {
            ShowToast("Application Unchanged", "This FSSAI application is no longer pending.", "warning");
            return;
        }

        int userId = Convert.ToInt32(DbHelper.ExecuteScalar(
            "SELECT UserId FROM dbo.RestaurantProfiles WHERE RestaurantId = @RestaurantId",
            DbHelper.Parameter("@RestaurantId", restaurantId)));
        PoshivaService.CreateNotification(userId, "FSSAI Application " + status,
            status == "Verified"
                ? "Your FSSAI details were approved. You can now submit food donations."
                : "Your FSSAI application was rejected. Please contact POSHIVA support for assistance.",
            "System", status == "Verified" ? "DonateFood.aspx" : "Contact.aspx");
        PoshivaService.LogAudit(adminId, "RESTAURANT_" + status.ToUpperInvariant(), "RestaurantProfiles", restaurantId,
            string.Format("Admin #{0} set restaurant application #{1} status to {2}.", adminId, restaurantId, status));

        LoadApplications();
        ShowToast("FSSAI Application Updated", "Restaurant application marked " + status.ToLowerInvariant() + ".", "success");
    }

    protected void rptAdminNgos_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int ngoId;
        if ((e.CommandName != "ApproveOrganization" && e.CommandName != "RejectOrganization") ||
            !int.TryParse(Convert.ToString(e.CommandArgument), out ngoId))
        {
            return;
        }

        int adminId = Convert.ToInt32(Session["UserId"]);
        string status = e.CommandName == "ApproveOrganization" ? "Verified" : "Rejected";
        int updated = DbHelper.ExecuteNonQuery(@"
            UPDATE dbo.NGOProfiles
            SET VerificationStatus = @Status,
                VerifiedAt = CASE WHEN @Status = 'Verified' THEN SYSUTCDATETIME() ELSE NULL END,
                ApprovedByAdminId = @AdminId
            WHERE NGOId = @NGOId AND VerificationStatus = 'Pending' AND IsDemoData = 0",
            DbHelper.Parameter("@Status", status),
            DbHelper.Parameter("@AdminId", adminId),
            DbHelper.Parameter("@NGOId", ngoId));

        if (updated != 1)
        {
            ShowToast("Application Unchanged", "This organization application is no longer pending.", "warning");
            LoadApplications();
            return;
        }

        int userId = Convert.ToInt32(DbHelper.ExecuteScalar(
            "SELECT UserId FROM dbo.NGOProfiles WHERE NGOId = @NGOId",
            DbHelper.Parameter("@NGOId", ngoId)));
        PoshivaService.CreateNotification(userId, "Organization Application " + status,
            status == "Verified"
                ? "Your organization has been approved. You can now explore and claim available food."
                : "Your organization application was rejected. Please contact POSHIVA support for assistance.",
            "System", status == "Verified" ? "Explore.aspx" : "Contact.aspx");
        PoshivaService.LogAudit(adminId, "NGO_" + status.ToUpperInvariant(), "NGOProfiles", ngoId,
            string.Format("Admin #{0} set organization application #{1} status to {2}.", adminId, ngoId, status));

        LoadApplications();
        ShowToast("Organization Application Updated", "Application marked " + status.ToLowerInvariant() + ".", "success");
    }

    private static int CountPending(DataTable rows, string statusColumn)
    {
        int count = 0;
        foreach (DataRow row in rows.Rows)
        {
            if (string.Equals(Convert.ToString(row[statusColumn]), "Pending", StringComparison.OrdinalIgnoreCase))
            {
                count++;
            }
        }
        return count;
    }

    private void ShowToast(string title, string message, string type)
    {
        ClientScript.RegisterStartupScript(GetType(), "approvalResult",
            string.Format("window.showToast('{0}', '{1}', '{2}');", title, message, type), true);
    }
}
