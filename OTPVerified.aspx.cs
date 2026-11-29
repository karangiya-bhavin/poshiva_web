using System;
using System.Web.UI;

public partial class OTPVerified : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string flow = Request.QueryString["flow"];
            if (flow == "reset")
            {
                lblMessage.Text = "Your email has been verified successfully. You can now change your password.";
                btnAction.Text = "Go Next →";
                btnAction.PostBackUrl = "ResetPassword.aspx";
            }
            else
            {
                if (Session["UserId"] != null)
                {
                    DbHelper.ExecuteNonQuery("UPDATE dbo.Users SET IsEmailVerified = 1 WHERE UserId = @UserId",
                        DbHelper.Parameter("@UserId", Session["UserId"]));
                }
                lblMessage.Text = "Your email has been verified successfully. You can now access your account.";
                btnAction.Text = "Go To Login →";
                btnAction.PostBackUrl = "Login.aspx";
            }
        }
    }
}
