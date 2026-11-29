using System;
using System.Data;
using System.IO;
using System.Web;
using System.Web.UI;

public partial class NGOTaxDocument : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!string.Equals(Convert.ToString(Session["Role"]), "Admin", StringComparison.OrdinalIgnoreCase))
        {
            Response.StatusCode = 403;
            Response.TrySkipIisCustomErrors = true;
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        int ngoId;
        if (!int.TryParse(Request.QueryString["id"], out ngoId) || ngoId <= 0)
        {
            NotFound();
            return;
        }

        DataTable result = DbHelper.ExecuteQuery(
            "SELECT TaxExemptionDocumentPath FROM dbo.NGOProfiles WHERE NGOId = @NGOId AND IsDemoData = 0",
            DbHelper.Parameter("@NGOId", ngoId));
        if (result.Rows.Count != 1 || result.Rows[0]["TaxExemptionDocumentPath"] == DBNull.Value)
        {
            NotFound();
            return;
        }

        string fileName = Convert.ToString(result.Rows[0]["TaxExemptionDocumentPath"]);
        string extension = Path.GetExtension(fileName).ToLowerInvariant();
        if (!string.Equals(Path.GetFileName(fileName), fileName, StringComparison.Ordinal) ||
            (extension != ".pdf" && extension != ".jpg" && extension != ".jpeg" && extension != ".png"))
        {
            NotFound();
            return;
        }

        string documentDirectory = Path.GetFullPath(Server.MapPath("~/App_Data/NGODocuments"));
        string documentPath = Path.GetFullPath(Path.Combine(documentDirectory, fileName));
        string directoryPrefix = documentDirectory.TrimEnd(Path.DirectorySeparatorChar) + Path.DirectorySeparatorChar;
        if (!documentPath.StartsWith(directoryPrefix, StringComparison.OrdinalIgnoreCase) || !File.Exists(documentPath))
        {
            NotFound();
            return;
        }

        Response.Clear();
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.Cache.SetNoStore();
        Response.ContentType = extension == ".pdf" ? "application/pdf" :
            extension == ".png" ? "image/png" : "image/jpeg";
        Response.AddHeader("Content-Disposition", "attachment; filename=\"ngo-tax-proof" + extension + "\"");
        Response.TransmitFile(documentPath);
        Context.ApplicationInstance.CompleteRequest();
    }

    private void NotFound()
    {
        Response.StatusCode = 404;
        Response.TrySkipIisCustomErrors = true;
        Context.ApplicationInstance.CompleteRequest();
    }
}
