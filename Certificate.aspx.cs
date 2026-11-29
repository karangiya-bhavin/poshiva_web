using System;
using System.Data;
using System.Web.UI;

public partial class Certificate : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=Certificate.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            LoadCertificate();
        }
    }

    private void LoadCertificate()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        DataTable userDt = DbHelper.ExecuteQuery(
            "SELECT FullName, Email, City, State FROM dbo.Users WHERE UserId = @UserId",
            DbHelper.Parameter("@UserId", userId));

        string name = Convert.ToString(Session["UserName"]);
        string email = Convert.ToString(Session["UserEmail"]);
        string city = "India";

        if (userDt.Rows.Count == 1)
        {
            DataRow u = userDt.Rows[0];
            name = Convert.ToString(u["FullName"]);
            email = Convert.ToString(u["Email"]);
            city = string.Format("{0}, {1}", u["City"], u["State"]);
        }

        DataRow stats = PoshivaService.GetUserDashboardStats(userId);
        int batches = stats != null ? Convert.ToInt32(stats["TotalBatches"]) : 0;
        int servings = stats != null ? Convert.ToInt32(stats["TotalServings"]) : 0;
        decimal kg = stats != null ? Convert.ToDecimal(stats["TotalKg"]) : 0m;

        litCertNumber.Text = "#POSH-80G-" + (8800 + userId);
        litIssuedDate.Text = DateTime.Now.ToString("dd MMM yyyy");
        litDonorName.Text = Server.HtmlEncode(name);
        litDonorEmail.Text = Server.HtmlEncode(email);
        litDonorCity.Text = Server.HtmlEncode(city);
        litTotalMeals.Text = servings.ToString("N0");
        litTotalKg.Text = string.Format("{0:0.#} kg", kg);
        litCo2Saved.Text = string.Format("{0:0.#} kg", kg * 2.5m);
        litTotalBatches.Text = batches.ToString("N0");
        litEstimatedValue.Text = (servings * 45L).ToString("N0");
    }
}
