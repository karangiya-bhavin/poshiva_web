using System;
using System.Data;
using System.Web.UI;

public partial class FoodDetails : Page
{
    protected long RemainingSeconds { get; set; }
    protected int CurrentDonationId { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDonationDetails();
        }
    }

    private void LoadDonationDetails()
    {
        int donationId;
        DataRow row = null;
        if (int.TryParse(Request.QueryString["id"], out donationId) && donationId > 0)
        {
            row = PoshivaService.GetDonationById(donationId);
        }
        if (row == null)
        {
            row = PoshivaService.GetLatestAvailableDonation();
        }

        if (row == null)
        {
            pnlDetailsContent.Visible = false;
            pnlNotFound.Visible = true;
            return;
        }

        CurrentDonationId = Convert.ToInt32(row["DonationId"]);
        hfDonationId.Value = CurrentDonationId.ToString();

        imgFoodMain.ImageUrl = string.IsNullOrWhiteSpace(Convert.ToString(row["FoodImageUrl"]))
            ? "Images/food-meal.jpg"
            : Convert.ToString(row["FoodImageUrl"]);
        imgFoodMain.AlternateText = Convert.ToString(row["Title"]);

        litTitle.Text = Server.HtmlEncode(Convert.ToString(row["Title"]));
        litDescription.Text = Server.HtmlEncode(Convert.ToString(row["Description"]));
        litStatusChip.Text = Server.HtmlEncode(Convert.ToString(row["DonationStatus"]));
        litDietaryChip.Text = Server.HtmlEncode(Convert.ToString(row["DietaryType"]));
        litTempChip.Text = Server.HtmlEncode(Convert.ToString(row["StorageTemperatureRequirement"]));

        litServings.Text = Convert.ToString(row["ServingsEstimated"]);
        litQuantityKg.Text = string.Format("{0:0.##} kg", Convert.ToDecimal(row["QuantityKg"]));
        litCategoryName.Text = Server.HtmlEncode(Convert.ToString(row["CategoryName"]));
        litPrepTime.Text = Convert.ToDateTime(row["PreparationDateTime"]).ToString("dd MMM, hh:mm tt");

        DateTime expiry = Convert.ToDateTime(row["ExpiryDateTime"]);
        TimeSpan diff = expiry - DateTime.UtcNow;
        RemainingSeconds = diff.TotalSeconds > 0 ? (long)diff.TotalSeconds : 0;
        litExpirySub.Text = "Best before " + expiry.ToLocalTime().ToString("dd MMM yyyy, hh:mm tt");

        litDonorName.Text = Server.HtmlEncode(Convert.ToString(row["DonorName"]));
        litPickupAddress.Text = Server.HtmlEncode(string.Format("{0}, {1} - {2}",
            row["PickupAddress"], row["City"], row["Pincode"]));
        litContactPhone.Text = Server.HtmlEncode(Convert.ToString(row["ContactPhone"]));

        string instructions = Convert.ToString(row["SpecialInstructions"]);
        litSpecialInstructions.Text = string.IsNullOrWhiteSpace(instructions)
            ? "Standard FSSAI sealed packaging ready for pickup."
            : Server.HtmlEncode(instructions);

        string status = Convert.ToString(row["DonationStatus"]);
        bool canClaim = string.Equals(status, "Available", StringComparison.OrdinalIgnoreCase);
        btnClaimFood.Visible = canClaim;
        pnlAlreadyClaimed.Visible = !canClaim;
        litClaimedStatusText.Text = "Current status: " + Server.HtmlEncode(status);
    }

    protected void btnClaimFood_Click(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            string idVal = hfDonationId.Value;
            Response.Redirect("Login.aspx?returnUrl=" + Server.UrlEncode("FoodDetails.aspx?id=" + idVal), false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        int donationId;
        int userId;
        if (!int.TryParse(hfDonationId.Value, out donationId) ||
            !int.TryParse(Convert.ToString(Session["UserId"]), out userId))
        {
            return;
        }

        string msg;
        bool ok = PoshivaService.ClaimDonation(donationId, userId, txtBeneficiaryGroup.Text, txtClaimNotes.Text, out msg);
        LoadDonationDetails();

        string safeMsg = msg.Replace("'", "\\'");
        ClientScript.RegisterStartupScript(GetType(), "claimResult",
            string.Format("window.showToast('{0}', '{1}', '{2}');",
                ok ? "Reservation Confirmed!" : "Claim Notice", safeMsg, ok ? "success" : "warning"), true);
    }
}
