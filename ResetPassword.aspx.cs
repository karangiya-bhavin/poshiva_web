using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class ResetPassword : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Convert.ToBoolean(Session["OtpVerified"] ?? false) ||
            !string.Equals(Convert.ToString(Session["OtpPurpose"]), "reset", StringComparison.Ordinal) ||
            string.IsNullOrWhiteSpace(Convert.ToString(Session["ResetEmail"])))
        {
            Response.Redirect("ForgotPassword.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }

    protected void BtnUpdatePassword_Click(object sender, EventArgs e)
    {
        if (Page.IsValid && Convert.ToBoolean(Session["OtpVerified"] ?? false) && Convert.ToString(Session["OtpPurpose"]) == "reset")
        {
            string email = Convert.ToString(Session["ResetEmail"]);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand("UPDATE dbo.Users SET PasswordHash = @PasswordHash WHERE Email = @Email AND IsActive = 1", con))
                {
                    cmd.Parameters.AddWithValue("@PasswordHash", DbHelper.HashPassword(txtNewPassword.Text));
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.ExecuteNonQuery();
                }
            }

            Session.Remove("OtpHash");
            Session.Remove("OtpVerified");
            Session.Remove("ResetEmail");
            Response.Redirect("PasswordSuccess.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
