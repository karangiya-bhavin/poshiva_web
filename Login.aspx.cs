using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Login : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void BtnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string email = txtEmail.Text.Trim().ToLowerInvariant();
        string password = txtPassword.Text;

        DataTable dt = new DataTable();
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"SELECT TOP 1 u.UserId, u.FullName, u.Email, u.PasswordHash, u.IsActive, r.RoleCode
                             FROM dbo.Users u
                             INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId
                             WHERE u.Email = @Email";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
        }

        if (dt.Rows.Count == 0)
        {
            lblLoginError.Text = "No account found with this email. Please register first.";
            lblLoginError.Visible = true;
            return;
        }

        DataRow row = dt.Rows[0];
        string storedPassword = Convert.ToString(row["PasswordHash"]);
        bool isActive = Convert.ToBoolean(row["IsActive"]);

        bool validPassword = DbHelper.VerifyPassword(password, storedPassword) ||
                             (storedPassword == password && !storedPassword.StartsWith("PBKDF2-SHA256:", StringComparison.Ordinal));

        if (!isActive || !validPassword)
        {
            lblLoginError.Text = "The email address or password is incorrect.";
            lblLoginError.Visible = true;
            return;
        }

        int userId = Convert.ToInt32(row["UserId"]);
        string role = Convert.ToString(row["RoleCode"]) ?? "Donor";

        Session.Clear();
        Session["UserId"] = userId;
        Session["UserEmail"] = Convert.ToString(row["Email"]);
        Session["UserName"] = Convert.ToString(row["FullName"]);
        Session["Role"] = role;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            if (!storedPassword.StartsWith("PBKDF2-SHA256:", StringComparison.Ordinal))
            {
                using (SqlCommand cmd = new SqlCommand("UPDATE dbo.Users SET PasswordHash = @PasswordHash WHERE UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@PasswordHash", DbHelper.HashPassword(password));
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }
            }

            using (SqlCommand cmd = new SqlCommand("UPDATE dbo.Users SET LastLoginAt = SYSUTCDATETIME() WHERE UserId = @UserId", con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.ExecuteNonQuery();
            }
        }

        string returnUrl = Request.QueryString["returnUrl"];
        string targetUrl = string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase)
            ? "Admin.aspx"
            : string.Equals(role, "NGO", StringComparison.OrdinalIgnoreCase)
                ? "Explore.aspx"
                : "Dashboard.aspx";

        if (!string.IsNullOrWhiteSpace(returnUrl) &&
            !returnUrl.StartsWith("//", StringComparison.Ordinal) &&
            !returnUrl.StartsWith("/", StringComparison.Ordinal) &&
            !returnUrl.StartsWith("\\", StringComparison.Ordinal) &&
            !returnUrl.Contains("://") &&
            returnUrl.IndexOf(".aspx", StringComparison.OrdinalIgnoreCase) >= 0)
        {
            targetUrl = returnUrl;
        }

        Response.Redirect(targetUrl, false);
        Context.ApplicationInstance.CompleteRequest();
    }
}
