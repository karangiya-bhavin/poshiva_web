using System;
using System.Data;
using System.Web.UI;

public partial class UserProfile : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=Profile.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            var profile = DbHelper.ExecuteQuery("SELECT FullName, Email, PhoneNumber, AddressLine FROM dbo.Users WHERE UserId = @UserId",
                DbHelper.Parameter("@UserId", Session["UserId"]));
            if (profile.Rows.Count == 1)
            {
                var row = profile.Rows[0];
                txtName.Text = Convert.ToString(row["FullName"]);
                txtEmail.Text = Convert.ToString(row["Email"]);
                txtPhone.Text = Convert.ToString(row["PhoneNumber"]);
                txtAddress.Text = Convert.ToString(row["AddressLine"]);
            }
        }
    }

    protected void BtnSaveProfile_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            var email = txtEmail.Text.Trim().ToLowerInvariant();
            var duplicate = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(1) FROM dbo.Users WHERE Email = @Email AND UserId <> @UserId",
                DbHelper.Parameter("@Email", email), DbHelper.Parameter("@UserId", Session["UserId"]))) > 0;
            if (duplicate)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "dupEmail",
                    "window.showToast('Email Already In Use', 'Another account is already registered with this email address.', 'warning');", true);
                return;
            }

            DbHelper.ExecuteNonQuery("UPDATE dbo.Users SET FullName = @Name, Email = @Email, PhoneNumber = @Phone, AddressLine = @Address WHERE UserId = @UserId",
                DbHelper.Parameter("@Name", txtName.Text.Trim()), DbHelper.Parameter("@Email", email),
                DbHelper.Parameter("@Phone", txtPhone.Text.Trim()), DbHelper.Parameter("@Address", txtAddress.Text.Trim()),
                DbHelper.Parameter("@UserId", Session["UserId"]));
            Session["UserName"] = txtName.Text.Trim();
            Session["UserEmail"] = email;

            ClientScript.RegisterStartupScript(this.GetType(), "profSaved",
                "window.showToast('Profile Updated', 'Your contact details and pickup address have been saved.', 'success');", true);
        }
    }

    protected void BtnUpdatePass_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            var current = Convert.ToString(DbHelper.ExecuteScalar("SELECT PasswordHash FROM dbo.Users WHERE UserId = @UserId", DbHelper.Parameter("@UserId", Session["UserId"])));
            if (!DbHelper.VerifyPassword(txtCurrentPass.Text, current))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "badCurrPass",
                    "window.showToast('Incorrect Password', 'Your current password did not match.', 'error');", true);
                return;
            }

            DbHelper.ExecuteNonQuery("UPDATE dbo.Users SET PasswordHash = @PasswordHash WHERE UserId = @UserId",
                DbHelper.Parameter("@PasswordHash", DbHelper.HashPassword(txtNewPass.Text)), DbHelper.Parameter("@UserId", Session["UserId"]));
            txtCurrentPass.Text = "";
            txtNewPass.Text = "";
            txtConfirmPass.Text = "";
            ClientScript.RegisterStartupScript(this.GetType(), "passUpdated", "window.showToast('Password Changed', 'Your security password has been updated successfully.', 'success');", true);
        }
    }
}
