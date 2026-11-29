using System;
using System.Data;
using System.Web.UI;

public partial class Dashboard : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null || Session["UserName"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=Dashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (string.Equals(Convert.ToString(Session["Role"]), "NGO", StringComparison.OrdinalIgnoreCase))
        {
            Response.Redirect("Explore.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            LoadDashboardData();
        }
    }

    private void LoadDashboardData()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        string fullName = Convert.ToString(Session["UserName"]);

        lblUserName.Text = Server.HtmlEncode(fullName);
        litCertName.Text = Server.HtmlEncode(fullName);

        DataRow stats = PoshivaService.GetUserDashboardStats(userId);
        int totalBatches = 0;
        int totalServings = 0;
        decimal totalKg = 0;
        int activeBatches = 0;
        int unreadNotif = 0;

        if (stats != null)
        {
            totalBatches = Convert.ToInt32(stats["TotalBatches"]);
            totalServings = Convert.ToInt32(stats["TotalServings"]);
            totalKg = Convert.ToDecimal(stats["TotalKg"]);
            activeBatches = Convert.ToInt32(stats["ActiveBatches"]);
            unreadNotif = Convert.ToInt32(stats["UnreadNotifications"]);
        }

        decimal co2Saved = totalKg * 2.5m;
        int familiesHelped = Math.Max(totalServings / 4, totalBatches);

        litBannerKg.Text = string.Format("{0:0.#}", totalKg);
        litBannerMeals.Text = totalServings.ToString("N0");
        litMealsShared.Text = totalServings.ToString("N0");
        litTotalBatches.Text = totalBatches + " total batches";
        litFamiliesHelped.Text = familiesHelped.ToString("N0");
        litActiveBatches.Text = activeBatches + " active rescues";
        litFoodRescuedKg.Text = string.Format("{0:0.#} kg", totalKg);
        litCo2Saved.Text = string.Format("{0:0.#} kg", co2Saved);
        litCertKg.Text = string.Format("{0:0.#} kg", totalKg);
        litCertCo2.Text = string.Format("{0:0.#} kg", co2Saved);
        litCertDate.Text = DateTime.Now.ToString("dd MMM yyyy");
        litCertId.Text = "#POSH-CERT-" + (8800 + userId);

        pnlNotifDot.Visible = unreadNotif > 0;

        BindUserDonations();
    }

    private void BindUserDonations()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        DataTable dt = PoshivaService.GetUserDonations(userId, txtDashSearch.Text.Trim());
        rptUserDonations.DataSource = dt;
        rptUserDonations.DataBind();
        pnlEmptyDash.Visible = dt.Rows.Count == 0;
    }

    protected void btnDashSearch_Click(object sender, EventArgs e)
    {
        BindUserDonations();
    }

    protected string GetStatusStyle(string status)
    {
        switch ((status ?? "").ToLowerInvariant())
        {
            case "available": return "background:#d1fae5; color:#065f46;";
            case "pending": return "background:#fef3c7; color:#92400e;";
            case "claimed": return "background:#dbeafe; color:#1e40af;";
            case "intransit": return "background:#e0e7ff; color:#3730a3;";
            case "delivered": return "background:#ecfdf5; color:#047857;";
            default: return "background:#f1f5f9; color:#475569;";
        }
    }
}
