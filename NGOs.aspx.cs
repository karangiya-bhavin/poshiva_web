using System;
using System.Data;
using System.Web.UI;

public partial class NGOs : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindNgos();
        }
    }

    private void BindNgos()
    {
        DataTable dt = PoshivaService.GetNGOs(null, "Verified");
        rptNgos.DataSource = dt;
        rptNgos.DataBind();

        DataRow stats = PoshivaService.GetPlatformImpactStats();
        if (stats != null)
        {
            litVerifiedCount.Text = Convert.ToString(stats["VerifiedNgos"]);
            long totalMeals = Convert.ToInt64(stats["HistoricalNgoMeals"]) + Convert.ToInt64(stats["LiveServings"]);
            litNgoMeals.Text = totalMeals.ToString("N0");
        }
    }
}
