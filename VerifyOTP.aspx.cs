using System;
using System.Web.UI;

public partial class VerifyOTP : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string email = Session["ResetEmail"] as string ?? Session["RegEmail"] as string;
            lblUserEmail.Text = email;

            if (string.IsNullOrWhiteSpace(email) || Session["OtpHash"] == null)
            {
                Response.Redirect("Register.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            var displayCode = Convert.ToString(Session["OtpDisplayCode"]);
            if (!string.IsNullOrWhiteSpace(displayCode))
            {
                lblDisplayOtp.Text = displayCode;
                pnlOtpDisplay.Visible = true;
            }
        }
    }

    protected void BtnVerify_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            string flow = Request.QueryString["flow"] == "reset" ? "reset" : "register";
            string code = txtOtpCode.Text;
            if (!OtpHelper.Verify(Session, code, flow))
            {
                lblOtpError.Text = "The code is invalid or expired. Please request a new code.";
                lblOtpError.Visible = true;
                var displayCode = Convert.ToString(Session["OtpDisplayCode"]);
                if (!string.IsNullOrWhiteSpace(displayCode))
                {
                    lblDisplayOtp.Text = displayCode;
                    pnlOtpDisplay.Visible = true;
                }
                return;
            }
            Session.Remove("OtpDisplayCode");
            if (flow == "reset")
            {
                Response.Redirect("OTPVerified.aspx?flow=reset");
            }
            else
            {
                Response.Redirect("OTPVerified.aspx");
            }
        }
    }

    protected void BtnResend_Click(object sender, EventArgs e)
    {
        var email = Session["ResetEmail"] as string ?? Session["RegEmail"] as string;
        var purpose = Request.QueryString["flow"] == "reset" ? "reset" : "register";
        if (!string.IsNullOrWhiteSpace(email))
        {
            OtpHelper.Issue(Session, email, purpose);
            Response.Redirect("VerifyOTP.aspx" + (purpose == "reset" ? "?flow=reset" : ""), false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
