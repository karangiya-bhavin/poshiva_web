using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Notifications : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=Notifications.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            BindNotifications();
        }
    }

    private void BindNotifications()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        DataTable dt = PoshivaService.GetUserNotifications(userId, "All");

        rptNotifications.DataSource = dt;
        rptNotifications.DataBind();
        pnlEmptyNotif.Visible = dt.Rows.Count == 0;

        int total = dt.Rows.Count;
        int unread = 0;
        int donation = 0;
        int pickup = 0;
        int impact = 0;
        int system = 0;

        foreach (DataRow r in dt.Rows)
        {
            if (!Convert.ToBoolean(r["IsRead"])) unread++;
            string cat = Convert.ToString(r["Category"]).ToLowerInvariant();
            if (cat == "donation") donation++;
            else if (cat == "pickup") pickup++;
            else if (cat == "impact") impact++;
            else system++;
        }

        litCntAll.Text = total.ToString();
        litCntUnread.Text = unread.ToString();
        litCntDonation.Text = donation.ToString();
        litCntPickup.Text = pickup.ToString();
        litCntImpact.Text = impact.ToString();
        litCntSystem.Text = system.ToString();
    }

    protected void btnMarkAllRead_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        PoshivaService.MarkAllNotificationsRead(userId);
        BindNotifications();
        ClientScript.RegisterStartupScript(GetType(), "allRead",
            "window.showToast('All Caught Up', 'All notifications have been marked as read.', 'success');", true);
    }

    protected void rptNotifications_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "MarkRead")
        {
            int notifId;
            if (int.TryParse(Convert.ToString(e.CommandArgument), out notifId))
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                PoshivaService.MarkNotificationRead(notifId, userId);
                BindNotifications();
            }
        }
    }

    protected string GetCategoryIcon(string category)
    {
        switch ((category ?? "").ToLowerInvariant())
        {
            case "donation": return "fa-solid fa-gift";
            case "pickup": return "fa-solid fa-truck-pickup";
            case "impact": return "fa-solid fa-trophy";
            default: return "fa-solid fa-bell";
        }
    }
}
