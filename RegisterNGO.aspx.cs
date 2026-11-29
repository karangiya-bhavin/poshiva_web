using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;

public partial class RegisterNGO : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.Form != null)
        {
            Page.Form.Enctype = "multipart/form-data";
        }

        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=RegisterNGO.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!string.Equals(Convert.ToString(Session["Role"]), "NGO", StringComparison.OrdinalIgnoreCase))
        {
            Response.Redirect("Dashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!IsPostBack)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            DataTable existing = new DataTable();
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT TOP 1 OrganizationName, RegistrationNumber, VerificationStatus FROM dbo.NGOProfiles WHERE UserId = @UserId", con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(existing);
                }
            }

            if (existing.Rows.Count > 0)
            {
                DataRow r = existing.Rows[0];
                pnlNgoForm.Visible = false;
                pnlAlreadyNgo.Visible = true;
                litExistingNgoName.Text = Server.HtmlEncode(Convert.ToString(r["OrganizationName"]));
                litExistingNgoReg.Text = Server.HtmlEncode(Convert.ToString(r["RegistrationNumber"]));
                litExistingNgoStatus.Text = Server.HtmlEncode(Convert.ToString(r["VerificationStatus"]));
            }
            else
            {
                txtOfficialEmail.Text = Convert.ToString(Session["UserEmail"]);
            }
        }
    }

    protected void BtnSubmitNgo_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int userId = Convert.ToInt32(Session["UserId"]);
        string regNo = txtRegNumber.Text.Trim();
        int capacity;
        if (!int.TryParse(txtDailyCapacity.Text, out capacity) || capacity <= 0) capacity = 200;

        HttpPostedFile taxDocument;
        string documentExtension;
        string validationError;
        if (!TryGetTaxDocument(out taxDocument, out documentExtension, out validationError))
        {
            lblNgoError.Text = Server.HtmlEncode(validationError);
            lblNgoError.Visible = true;
            return;
        }

        int ngoId = 0;
        string savedDocumentPath = null;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            using (SqlCommand dupCmd = new SqlCommand("SELECT COUNT(1) FROM dbo.NGOProfiles WHERE RegistrationNumber = @RegNo", con))
            {
                dupCmd.Parameters.AddWithValue("@RegNo", regNo);
                if (Convert.ToInt32(dupCmd.ExecuteScalar()) > 0)
                {
                    lblNgoError.Text = "An NGO with this registration number is already registered.";
                    lblNgoError.Visible = true;
                    return;
                }
            }

            try
            {
                string documentFileName = null;
                if (taxDocument != null)
                {
                    string documentDirectory = Server.MapPath("~/App_Data/NGODocuments");
                    Directory.CreateDirectory(documentDirectory);
                    documentFileName = Guid.NewGuid().ToString("N") + documentExtension;
                    savedDocumentPath = Path.Combine(documentDirectory, documentFileName);
                    taxDocument.SaveAs(savedDocumentPath);
                }

                string insertSql = @"INSERT INTO dbo.NGOProfiles (UserId, OrganizationName, RegistrationNumber, TaxExemption80GNumber, TaxExemptionDocumentPath, OperatingCapacityDailyMeals, OfficialEmail, OfficialPhone, HeadOfficeAddress, City, State, Pincode, VerificationStatus)
                                 OUTPUT INSERTED.NGOId
                                 VALUES (@UserId, @OrgName, @RegNo, @Tax80G, @TaxDocumentPath, @Capacity, @Email, @Phone, @Address, @City, @State, @Pincode, 'Pending')";
                using (SqlCommand cmd = new SqlCommand(insertSql, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@OrgName", txtOrgName.Text.Trim());
                    cmd.Parameters.AddWithValue("@RegNo", regNo);
                    cmd.Parameters.AddWithValue("@Tax80G", string.IsNullOrWhiteSpace(txtTax80G.Text) ? (object)DBNull.Value : txtTax80G.Text.Trim());
                    cmd.Parameters.AddWithValue("@TaxDocumentPath", string.IsNullOrWhiteSpace(documentFileName) ? (object)DBNull.Value : documentFileName);
                    cmd.Parameters.AddWithValue("@Capacity", capacity);
                    cmd.Parameters.AddWithValue("@Email", txtOfficialEmail.Text.Trim().ToLowerInvariant());
                    cmd.Parameters.AddWithValue("@Phone", txtOfficialPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtHeadAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
                    cmd.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());

                    object ngoIdObj = cmd.ExecuteScalar();
                    if (ngoIdObj != null && ngoIdObj != DBNull.Value)
                    {
                        ngoId = Convert.ToInt32(ngoIdObj);
                    }
                }

                if (ngoId <= 0)
                {
                    throw new InvalidOperationException("The NGO application was not saved.");
                }
            }
            catch
            {
                if (!string.IsNullOrEmpty(savedDocumentPath) && File.Exists(savedDocumentPath))
                {
                    File.Delete(savedDocumentPath);
                }
                throw;
            }
        }

        PoshivaService.CreateNotification(
            userId,
            "NGO Accreditation Submitted",
            string.Format("Your application for '{0}' has been submitted for Admin compliance verification.", txtOrgName.Text.Trim()),
            "System",
            "NGOs.aspx");

        PoshivaService.LogAudit(
            userId,
            "NGO_APPLICATION",
            "NGOProfiles",
            ngoId > 0 ? (int?)ngoId : null,
            string.Format("User #{0} submitted NGO accreditation for '{1}' ({2}).", userId, txtOrgName.Text.Trim(), regNo));

        pnlNgoForm.Visible = false;
        pnlAlreadyNgo.Visible = true;
        litExistingNgoName.Text = Server.HtmlEncode(txtOrgName.Text.Trim());
        litExistingNgoReg.Text = Server.HtmlEncode(regNo);
        litExistingNgoStatus.Text = "Pending";

        ClientScript.RegisterStartupScript(GetType(), "ngoSubOk",
            "window.showToast('Application Submitted!', 'Your NGO accreditation request is now in the Admin verification queue.', 'success');", true);
    }

    private bool TryGetTaxDocument(out HttpPostedFile document, out string extension, out string error)
    {
        document = fuTaxExemptionDocument.PostedFile;
        extension = null;
        error = null;
        if (!fuTaxExemptionDocument.HasFile || document == null || document.ContentLength == 0)
        {
            document = null;
            return true;
        }

        extension = Path.GetExtension(document.FileName).ToLowerInvariant();
        if (extension != ".pdf" && extension != ".jpg" && extension != ".jpeg" && extension != ".png")
        {
            error = "Tax proof must be a PDF, JPG, or PNG file.";
            return false;
        }
        if (document.ContentLength > 5 * 1024 * 1024)
        {
            error = "Tax proof must be 5 MB or smaller.";
            return false;
        }

        byte[] signature = new byte[8];
        Stream input = document.InputStream;
        input.Position = 0;
        int bytesRead = input.Read(signature, 0, signature.Length);
        input.Position = 0;
        bool validPdf = extension == ".pdf" && bytesRead >= 5 &&
            signature[0] == 0x25 && signature[1] == 0x50 && signature[2] == 0x44 &&
            signature[3] == 0x46 && signature[4] == 0x2D;
        bool validJpeg = (extension == ".jpg" || extension == ".jpeg") && bytesRead >= 3 &&
            signature[0] == 0xFF && signature[1] == 0xD8 && signature[2] == 0xFF;
        bool validPng = extension == ".png" && bytesRead == 8 &&
            signature[0] == 0x89 && signature[1] == 0x50 && signature[2] == 0x4E &&
            signature[3] == 0x47 && signature[4] == 0x0D && signature[5] == 0x0A &&
            signature[6] == 0x1A && signature[7] == 0x0A;
        if (!validPdf && !validJpeg && !validPng)
        {
            error = "The selected tax proof is not a valid PDF, JPG, or PNG file.";
            return false;
        }

        return true;
    }
}
