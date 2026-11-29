using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Explore : Page
{
    private bool canClaimFood;

    protected bool CanClaimFood
    {
        get { return canClaimFood; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        int userId;
        if (string.Equals(Convert.ToString(Session["Role"]), "NGO", StringComparison.OrdinalIgnoreCase) &&
            int.TryParse(Convert.ToString(Session["UserId"]), out userId))
        {
            canClaimFood = PoshivaService.GetVerifiedNgoId(userId) > 0;
        }

        if (!IsPostBack)
        {
            BindDonations();
        }
    }

    private void BindDonations()
    {
        string search = txtSearch.Text.Trim();
        string city = txtLocation.Text.Trim();
        string dietary = ddlDietaryFilter.SelectedValue;

        DataTable dt = PoshivaService.GetDonations(search, city, "all", dietary, "Available", null);
        rptDonations.DataSource = dt;
        rptDonations.DataBind();

        pnlEmptyExplore.Visible = dt.Rows.Count == 0;

        string filterSummary = string.Format("Showing {0} {1} food rescue listing{2}",
            dt.Rows.Count,
            "available",
            dt.Rows.Count == 1 ? "" : "s");
        if (!string.IsNullOrWhiteSpace(city))
        {
            filterSummary += " near " + Server.HtmlEncode(city);
        }
        lblResultsCount.Text = filterSummary;
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        BindDonations();
    }

    protected void btnApplyFilter_Click(object sender, EventArgs e)
    {
        BindDonations();
    }

    protected void btnResetFilter_Click(object sender, EventArgs e)
    {
        txtSearch.Text = string.Empty;
        txtLocation.Text = string.Empty;
        ddlDietaryFilter.SelectedValue = "All";
        BindDonations();
    }

    protected void rptDonations_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ClaimDonation")
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx?returnUrl=Explore.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            int donationId;
            int userId;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out donationId) ||
                !int.TryParse(Convert.ToString(Session["UserId"]), out userId))
            {
                return;
            }

            string msg;
            bool ok = PoshivaService.ClaimDonation(donationId, userId, "Community Shelter Distribution", "Claimed from Explore Feed", out msg);
            BindDonations();

            string safeMsg = msg.Replace("'", "\\'");
            string toastType = ok ? "success" : "warning";
            string toastTitle = ok ? "Donation Claimed!" : "Unable to Claim";
            ClientScript.RegisterStartupScript(GetType(), "claimToast",
                string.Format("window.showToast('{0}', '{1}', '{2}');", toastTitle, safeMsg, toastType), true);
        }
    }

    protected void btnSubmitNeed_Click(object sender, EventArgs e)
    {
        string org = txtNeedOrg.Text.Trim();
        string count = txtNeedCount.Text.Trim();
        string addr = txtNeedAddr.Text.Trim();
        string dateReq = txtNeedDate.Text.Trim();

        if (string.IsNullOrWhiteSpace(org) || string.IsNullOrWhiteSpace(count) || string.IsNullOrWhiteSpace(addr))
        {
            ClientScript.RegisterStartupScript(GetType(), "needWarn",
                "window.showToast('Incomplete Alert', 'Please fill organization name, meals needed, and delivery address.', 'warning');", true);
            return;
        }

        string email = Convert.ToString(Session["UserEmail"]);
        if (string.IsNullOrWhiteSpace(email)) email = "ngo-alert@poshiva.org";

        DbHelper.ExecuteNonQuery(
            "INSERT INTO dbo.ContactInquiries (FullName, Email, Phone, InquiryCategory, Subject, Message) " +
            "VALUES (@Name, @Email, @Phone, 'FoodNeedAlert', @Subject, @Message)",
            DbHelper.Parameter("@Name", org),
            DbHelper.Parameter("@Email", email),
            DbHelper.Parameter("@Phone", "Platform Alert"),
            DbHelper.Parameter("@Subject", "Urgent Food Need: " + count + " meals"),
            DbHelper.Parameter("@Message", "Required: " + dateReq + " | Address: " + addr));

        txtNeedOrg.Text = string.Empty;
        txtNeedCount.Text = string.Empty;
        txtNeedAddr.Text = string.Empty;

        ClientScript.RegisterStartupScript(GetType(), "needOk",
            "window.showToast('Need Broadcasted!', 'Your request for " + count.Replace("'", "") + " meals has been saved and alerted to nearby donors.', 'success');", true);
    }

    protected string FormatTimeRemaining(object minutesObj)
    {
        if (minutesObj == null || minutesObj == DBNull.Value) return "Check expiry";
        int mins = Convert.ToInt32(minutesObj);
        if (mins <= 0) return "Expired";
        if (mins < 60) return mins + "m left";
        int hrs = mins / 60;
        if (hrs < 24) return hrs + "h " + (mins % 60) + "m left";
        return (hrs / 24) + "d " + (hrs % 24) + "h left";
    }

    protected string GetStatusBadgeCss(string status)
    {
        switch ((status ?? "").ToLowerInvariant())
        {
            case "available": return "background:#d1fae5; color:#065f46;";
            case "claimed": return "background:#dbeafe; color:#1e40af;";
            case "intransit": return "background:#fef3c7; color:#92400e;";
            case "delivered": return "background:#f1f5f9; color:#334155;";
            default: return "background:#fee2e2; color:#991b1b;";
        }
    }
}
