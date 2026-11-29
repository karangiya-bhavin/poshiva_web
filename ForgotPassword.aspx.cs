using System;
using System.Data;
using System.Web.UI;

public partial class ForgotPassword : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void BtnSendOTP_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            var email = txtForgotEmail.Text.Trim().ToLowerInvariant();
            var exists = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(1) FROM dbo.Users WHERE Email = @Email AND IsActive = 1", DbHelper.Parameter("@Email", email))) > 0;
            if (exists)
            {
                OtpHelper.Issue(Session, email, "reset");
            }
            Session["ResetEmail"] = email;
            Response.Redirect("VerifyOTP.aspx?flow=reset", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
