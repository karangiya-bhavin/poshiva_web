using System;
using System.Data;
using System.Web.UI;

public partial class Default : Page
{
    protected string HeroLiveKg { get; set; }
    protected string HeroLiveMeals { get; set; }
    protected string HeroLiveCo2 { get; set; }
    protected string TotalMealsFormatted { get; set; }
    protected string VerifiedNgosCount { get; set; }
    protected string ActiveVolunteersCount { get; set; }
    protected string AvailableListingsCount { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadHomeData();
        }
    }

    private void LoadHomeData()
    {
        HeroLiveKg = "0 kg";
        HeroLiveMeals = "0";
        HeroLiveCo2 = "0 kg";
        TotalMealsFormatted = "0";
        VerifiedNgosCount = "0";
        ActiveVolunteersCount = "0";
        AvailableListingsCount = "0";

        try
        {
            DataRow stats = PoshivaService.GetPlatformImpactStats();
            if (stats != null)
            {
                decimal liveKg = Convert.ToDecimal(stats["LiveKg"]);
                int liveServings = Convert.ToInt32(stats["LiveServings"]);
                int ngoMeals = Convert.ToInt32(stats["HistoricalNgoMeals"]);
                int verifiedNgos = Convert.ToInt32(stats["VerifiedNgos"]);
                int totalVolunteers = Convert.ToInt32(stats["TotalVolunteers"]);
                int availableListings = Convert.ToInt32(stats["AvailableListings"]);

                decimal co2 = liveKg * 2.5m;
                int totalMeals = ngoMeals + liveServings;

                HeroLiveKg = string.Format("{0:N0} kg", liveKg);
                HeroLiveMeals = totalMeals.ToString("N0") + "+";
                HeroLiveCo2 = string.Format("{0:N0} kg", co2);

                TotalMealsFormatted = totalMeals.ToString("N0") + "+";
                VerifiedNgosCount = verifiedNgos.ToString("N0");
                ActiveVolunteersCount = totalVolunteers.ToString("N0");
                AvailableListingsCount = availableListings.ToString("N0");
            }

            DataTable dt = PoshivaService.GetDonations("", "", "all", "All", "Available", 4);
            rptHomeDonations.DataSource = dt;
            rptHomeDonations.DataBind();
            pnlHomeEmpty.Visible = dt.Rows.Count == 0;
        }
        catch
        {
            pnlHomeEmpty.Visible = true;
        }
    }

    protected string GetCategoryFilterKey(object slugObj)
    {
        string slug = Convert.ToString(slugObj).ToLowerInvariant();
        if (slug.Contains("cooked") || slug.Contains("meal")) return "cooked";
        if (slug.Contains("fruit") || slug.Contains("veg") || slug.Contains("produce")) return "fruits";
        if (slug.Contains("groc") || slug.Contains("grain") || slug.Contains("pantry")) return "grocery";
        return "cooked";
    }

    protected string FormatTimeAgo(object createdObj)
    {
        if (createdObj == null || createdObj == DBNull.Value) return "Recently";
        DateTime created = Convert.ToDateTime(createdObj);
        TimeSpan diff = DateTime.UtcNow - created;
        if (diff.TotalMinutes < 60) return Math.Max(1, (int)diff.TotalMinutes) + "m ago";
        if (diff.TotalHours < 24) return (int)diff.TotalHours + "h ago";
        return (int)diff.TotalDays + "d ago";
    }

    protected void btnSubscribe_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            string email = txtSubEmail.Text.Trim().ToLowerInvariant();
            if (!string.IsNullOrWhiteSpace(email))
            {
                DbHelper.ExecuteNonQuery(
                    "INSERT INTO dbo.ContactInquiries (FullName, Email, Phone, InquiryCategory, Subject, Message) " +
                    "VALUES ('Newsletter Subscriber', @Email, 'N/A', 'Newsletter', 'Impact Newsletter Signup', 'Subscribed via Home Page')",
                    DbHelper.Parameter("@Email", email));
            }
            pnlSubSuccess.Visible = true;
            txtSubEmail.Text = string.Empty;
            ClientScript.RegisterStartupScript(GetType(), "subOk",
                "window.showToast('Subscribed!', 'You will receive monthly POSHIVA food rescue impact reports.', 'success');", true);
        }
    }
}
