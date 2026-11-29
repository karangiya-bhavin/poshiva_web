using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Register : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        bool organizationRegistration = ddlRole.SelectedValue == "Organization";
        rfvState.Enabled = organizationRegistration;
        rfvPincode.Enabled = organizationRegistration;
        rfvAddress.Enabled = organizationRegistration;
    }

    protected void BtnRegister_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string email = txtRegEmail.Text.Trim().ToLowerInvariant();
        string accountType = ddlRole.SelectedValue;
        if (accountType != "Restaurant" && accountType != "Organization")
        {
            lblRegisterError.Text = "Please select Restaurant / Food Business or Organization / NGO.";
            lblRegisterError.Visible = true;
            return;
        }

        string roleCode = accountType == "Organization" ? "NGO" : "Donor";
        int userId = 0;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            using (SqlTransaction transaction = con.BeginTransaction())
            {

                using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(1) FROM dbo.Users WHERE Email = @Email", con, transaction))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    int existing = Convert.ToInt32(checkCmd.ExecuteScalar());
                    if (existing > 0)
                    {
                        lblRegisterError.Text = "An account with this email already exists.";
                        lblRegisterError.Visible = true;
                        return;
                    }
                }

                int roleId;
                using (SqlCommand roleCmd = new SqlCommand("SELECT RoleId FROM dbo.Roles WHERE RoleCode = @RoleCode", con, transaction))
                {
                    roleCmd.Parameters.AddWithValue("@RoleCode", roleCode);
                    roleId = Convert.ToInt32(roleCmd.ExecuteScalar());
                }

                string insertSql = @"INSERT INTO dbo.Users (RoleId, FullName, Email, PasswordHash, PhoneNumber, AddressLine, City, State, Pincode, IsEmailVerified)
                                 OUTPUT INSERTED.UserId
                                 VALUES (@RoleId, @FullName, @Email, @PasswordHash, @Phone, @Address, @City, @State, @Pincode, 0)";
                using (SqlCommand cmd = new SqlCommand(insertSql, con, transaction))
                {
                    cmd.Parameters.AddWithValue("@RoleId", roleId);
                    cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@PasswordHash", DbHelper.HashPassword(txtRegPassword.Text));
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", accountType == "Organization" ? (object)txtAddress.Text.Trim() : DBNull.Value);
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@State", accountType == "Organization" ? (object)txtState.Text.Trim() : DBNull.Value);
                    cmd.Parameters.AddWithValue("@Pincode", accountType == "Organization" ? (object)txtPincode.Text.Trim() : DBNull.Value);
                    userId = Convert.ToInt32(cmd.ExecuteScalar());
                }

                transaction.Commit();
            }
        }

        PoshivaService.CreateNotification(
            userId,
            "Welcome to POSHIVA!",
            accountType == "Restaurant"
                ? "Your restaurant account is created. Verify your email and wait for FSSAI approval before listing food."
                : "Your organization account is created. Verify your email, then complete NGO accreditation.",
            "System",
            "Dashboard.aspx");

        PoshivaService.LogAudit(
            userId,
            "USER_REGISTER",
            "Users",
            userId,
            string.Format("New {0} account registered: {1}", roleCode, email));

        OtpHelper.Issue(Session, email, "register");

        Session.Remove("ResetEmail");
        Session["RegUserId"] = userId;
        Session["RegEmail"] = email;
        Session["RegName"] = txtFullName.Text.Trim();
        Response.Redirect("VerifyOTP.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }
}
