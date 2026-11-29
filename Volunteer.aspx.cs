using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Volunteer : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DataRow stats = PoshivaService.GetPlatformImpactStats();
            if (stats != null)
            {
                litTotalVolunteers.Text = Convert.ToString(stats["TotalVolunteers"]);
            }
        }
    }

    protected void btnJoinVolunteer_Click(object sender, EventArgs e)
    {
        Response.Redirect("Register.aspx");
    }

    protected void BtnSubmitVolunteer_Click(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=Volunteer.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!Page.IsValid) return;

        int userId = Convert.ToInt32(Session["UserId"]);
        int hours;
        if (!int.TryParse(txtWeeklyHours.Text, out hours) || hours <= 0) hours = 5;

        int appId = 0;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            string insertSql = @"INSERT INTO dbo.VolunteerApplications (UserId, PreferredRole, WeeklyAvailabilityHours, HasOwnVehicle, VehicleType, DrivingLicenseNumber, EmergencyContactName, EmergencyContactPhone, ApplicationStatus)
                                 OUTPUT INSERTED.ApplicationId
                                 VALUES (@UserId, @Role, @Hours, @HasVehicle, @VehicleType, @License, @EmergName, @EmergPhone, 'Pending')";
            using (SqlCommand cmd = new SqlCommand(insertSql, con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@Role", ddlPreferredRole.SelectedValue);
                cmd.Parameters.AddWithValue("@Hours", hours);
                cmd.Parameters.AddWithValue("@HasVehicle", chkHasVehicle.Checked);
                cmd.Parameters.AddWithValue("@VehicleType", txtVehicleType.Text.Trim());
                cmd.Parameters.AddWithValue("@License", txtLicenseNumber.Text.Trim());
                cmd.Parameters.AddWithValue("@EmergName", txtEmergencyName.Text.Trim());
                cmd.Parameters.AddWithValue("@EmergPhone", txtEmergencyPhone.Text.Trim());

                object appIdObj = cmd.ExecuteScalar();
                if (appIdObj != null && appIdObj != DBNull.Value)
                {
                    appId = Convert.ToInt32(appIdObj);
                }
            }
        }

        PoshivaService.CreateNotification(
            userId,
            "Volunteer Application Received",
            string.Format("Thank you for applying as a '{0}'. Our fleet coordinator will review your application.", ddlPreferredRole.SelectedValue),
            "System",
            "Volunteer.aspx");

        PoshivaService.LogAudit(
            userId,
            "VOLUNTEER_APPLICATION",
            "VolunteerApplications",
            appId > 0 ? (int?)appId : null,
            string.Format("User #{0} applied for volunteer role '{1}'.", userId, ddlPreferredRole.SelectedValue));

        pnlVolunteerSuccess.Visible = true;
        txtVehicleType.Text = string.Empty;
        txtLicenseNumber.Text = string.Empty;
        txtEmergencyName.Text = string.Empty;
        txtEmergencyPhone.Text = string.Empty;

        ClientScript.RegisterStartupScript(GetType(), "volSubOk",
            "window.showToast('Application Submitted!', 'Your volunteer onboarding request has been saved.', 'success');", true);
    }
}
