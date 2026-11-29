using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class RestaurantOnboarding : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        int userId;
        if (!int.TryParse(Convert.ToString(Session["UserId"]), out userId) ||
            !string.Equals(Convert.ToString(Session["Role"]), "Donor", StringComparison.OrdinalIgnoreCase))
        {
            Response.Redirect("Login.aspx?returnUrl=RestaurantOnboarding.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        DataTable account = DbHelper.ExecuteQuery(@"
            SELECT u.City, u.State, u.Pincode, u.AddressLine, u.IsEmailVerified,
                   rp.VerificationStatus
            FROM dbo.Users u
            LEFT JOIN dbo.RestaurantProfiles rp ON rp.UserId = u.UserId
            WHERE u.UserId = @UserId",
            DbHelper.Parameter("@UserId", userId));

        if (account.Rows.Count != 1 || !Convert.ToBoolean(account.Rows[0]["IsEmailVerified"]))
        {
            Response.Redirect("Login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (account.Rows[0]["VerificationStatus"] != DBNull.Value)
        {
            Response.Redirect("DonateFood.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            txtState.Text = Convert.ToString(account.Rows[0]["State"]);
            txtPincode.Text = Convert.ToString(account.Rows[0]["Pincode"]);
            txtAddress.Text = Convert.ToString(account.Rows[0]["AddressLine"]);
        }
    }

    protected void BtnSubmitRestaurant_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int userId = Convert.ToInt32(Session["UserId"]);
        string restaurantName = txtRestaurantName.Text.Trim();
        string licenseNumber = txtFssaiLicense.Text.Trim();

        using (SqlConnection connection = DbHelper.GetOpenConnection())
        using (SqlTransaction transaction = connection.BeginTransaction())
        {
            using (SqlCommand duplicateCommand = new SqlCommand(
                "SELECT COUNT(1) FROM dbo.RestaurantProfiles WHERE FssaiLicenseNumber = @LicenseNumber",
                connection, transaction))
            {
                duplicateCommand.Parameters.AddWithValue("@LicenseNumber", licenseNumber);
                if (Convert.ToInt32(duplicateCommand.ExecuteScalar()) > 0)
                {
                    transaction.Rollback();
                    lblOnboardingError.Text = "That FSSAI license number is already associated with another account.";
                    lblOnboardingError.Visible = true;
                    return;
                }
            }

            using (SqlCommand updateUser = new SqlCommand(@"
                UPDATE dbo.Users
                SET State = @State, Pincode = @Pincode, AddressLine = @Address
                WHERE UserId = @UserId AND IsEmailVerified = 1",
                connection, transaction))
            {
                updateUser.Parameters.AddWithValue("@State", txtState.Text.Trim());
                updateUser.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());
                updateUser.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                updateUser.Parameters.AddWithValue("@UserId", userId);
                if (updateUser.ExecuteNonQuery() != 1)
                {
                    transaction.Rollback();
                    lblOnboardingError.Text = "Your restaurant profile could not be updated. Please sign in again and retry.";
                    lblOnboardingError.Visible = true;
                    return;
                }
            }

            using (SqlCommand insertProfile = new SqlCommand(@"
                INSERT INTO dbo.RestaurantProfiles (UserId, RestaurantName, FssaiLicenseNumber, VerificationStatus)
                VALUES (@UserId, @RestaurantName, @LicenseNumber, 'Pending')",
                connection, transaction))
            {
                insertProfile.Parameters.AddWithValue("@UserId", userId);
                insertProfile.Parameters.AddWithValue("@RestaurantName", restaurantName);
                insertProfile.Parameters.AddWithValue("@LicenseNumber", licenseNumber);
                insertProfile.ExecuteNonQuery();
            }

            transaction.Commit();
        }

        PoshivaService.CreateNotification(userId, "FSSAI Application Submitted",
            "Your restaurant details and FSSAI number are pending administrator review. Food listing will unlock after approval.",
            "System", "DonateFood.aspx");
        PoshivaService.LogAudit(userId, "RESTAURANT_APPLICATION", "RestaurantProfiles", null,
            string.Format("Restaurant account #{0} submitted business details and FSSAI information for review.", userId));

        Response.Redirect("DonateFood.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }
}
