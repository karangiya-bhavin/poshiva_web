using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;

public partial class DonateFood : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx?returnUrl=DonateFood.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (!string.Equals(Convert.ToString(Session["Role"]), "Donor", StringComparison.OrdinalIgnoreCase))
        {
            Response.Redirect("Dashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        if (Page.Form != null)
        {
            Page.Form.Enctype = "multipart/form-data";
        }

        int userId = Convert.ToInt32(Session["UserId"]);
        DataTable profile = new DataTable();
        using (SqlConnection con = new SqlConnection(connStr))
        using (SqlCommand cmd = new SqlCommand(
            "SELECT RestaurantName, FssaiLicenseNumber, VerificationStatus FROM dbo.RestaurantProfiles WHERE UserId = @UserId", con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                da.Fill(profile);
            }
        }

        if (profile.Rows.Count == 0)
        {
            Response.Redirect("RestaurantOnboarding.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        bool profileVerified = profile.Rows.Count == 1 &&
                               string.Equals(Convert.ToString(profile.Rows[0]["VerificationStatus"]), "Verified", StringComparison.OrdinalIgnoreCase);
        bool verified = profileVerified && PoshivaService.IsVerifiedRestaurant(userId);
        pnlDonationForm.Visible = verified;
        pnlRestaurantStatus.Visible = !verified;
        if (!verified)
        {
            string status = profile.Rows.Count == 1
                ? Convert.ToString(profile.Rows[0]["VerificationStatus"])
                : "Not Submitted";
            if (profileVerified && !verified)
            {
                status = "Verified - Email verification required";
            }
            litFssaiStatus.Text = Server.HtmlEncode(status);
            pnlFssaiApplicationForm.Visible = string.Equals(status, "Rejected", StringComparison.OrdinalIgnoreCase);
            if (pnlFssaiApplicationForm.Visible && profile.Rows.Count == 1)
            {
                txtFssaiRestaurantName.Text = Convert.ToString(profile.Rows[0]["RestaurantName"]);
                txtFssaiLicenseNumber.Text = Convert.ToString(profile.Rows[0]["FssaiLicenseNumber"]);
            }
            return;
        }

        if (!IsPostBack)
        {
            txtPrepTime.Text = DateTime.Now.AddHours(-1).ToString("yyyy-MM-ddTHH:mm");
            txtExpiryTime.Text = DateTime.Now.AddHours(6).ToString("yyyy-MM-ddTHH:mm");

            DataTable user = new DataTable();
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT AddressLine, City, PhoneNumber FROM dbo.Users WHERE UserId = @UserId", con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(user);
                }
            }

            if (user.Rows.Count == 1)
            {
                DataRow u = user.Rows[0];
                if (u["AddressLine"] != DBNull.Value) txtAddress.Text = Convert.ToString(u["AddressLine"]);
                if (u["City"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(u["City"])))
                    txtCity.Text = Convert.ToString(u["City"]);
                if (u["PhoneNumber"] != DBNull.Value) txtPhone.Text = Convert.ToString(u["PhoneNumber"]);
            }
        }
    }

    protected void BtnSubmitFssai_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        string restaurantName = txtFssaiRestaurantName.Text.Trim();
        string licenseNumber = txtFssaiLicenseNumber.Text.Trim();
        if (string.IsNullOrWhiteSpace(restaurantName) || string.IsNullOrWhiteSpace(licenseNumber))
        {
            lblFssaiError.Text = "Restaurant name and FSSAI license number are required.";
            lblFssaiError.Visible = true;
            return;
        }

        object duplicate = DbHelper.ExecuteScalar(
            "SELECT COUNT(1) FROM dbo.RestaurantProfiles WHERE FssaiLicenseNumber = @LicenseNumber AND UserId <> @UserId",
            DbHelper.Parameter("@LicenseNumber", licenseNumber),
            DbHelper.Parameter("@UserId", userId));
        if (Convert.ToInt32(duplicate) > 0)
        {
            lblFssaiError.Text = "That FSSAI license number is already associated with another account.";
            lblFssaiError.Visible = true;
            return;
        }

        object changed = DbHelper.ExecuteScalar(@"
            DECLARE @Changed INT = 0;
            UPDATE dbo.RestaurantProfiles
            SET RestaurantName = @RestaurantName, FssaiLicenseNumber = @LicenseNumber,
                VerificationStatus = 'Pending', VerifiedAt = NULL, ApprovedByAdminId = NULL
            WHERE UserId = @UserId AND VerificationStatus = 'Rejected';
            SET @Changed = @@ROWCOUNT;

            IF @Changed = 0 AND NOT EXISTS (SELECT 1 FROM dbo.RestaurantProfiles WHERE UserId = @UserId)
            BEGIN
                INSERT INTO dbo.RestaurantProfiles (UserId, RestaurantName, FssaiLicenseNumber, VerificationStatus)
                VALUES (@UserId, @RestaurantName, @LicenseNumber, 'Pending');
                SET @Changed = @@ROWCOUNT;
            END;
            SELECT @Changed;",
            DbHelper.Parameter("@RestaurantName", restaurantName),
            DbHelper.Parameter("@LicenseNumber", licenseNumber),
            DbHelper.Parameter("@UserId", userId));

        if (changed == null || changed == DBNull.Value || Convert.ToInt32(changed) != 1)
        {
            lblFssaiError.Text = "Your application could not be updated. Refresh the page and check the current status.";
            lblFssaiError.Visible = true;
            return;
        }

        PoshivaService.CreateNotification(userId, "FSSAI Application Submitted",
            "Your restaurant FSSAI details are pending administrator review. Food listing will unlock after approval.",
            "System", "DonateFood.aspx");
        PoshivaService.LogAudit(userId, "RESTAURANT_APPLICATION", "RestaurantProfiles", null,
            string.Format("Restaurant account #{0} submitted FSSAI details for review.", userId));
        pnlFssaiApplicationForm.Visible = false;
        litFssaiStatus.Text = "Pending";
        ClientScript.RegisterStartupScript(GetType(), "fssaiSubmitted",
            "window.showToast('Application Submitted', 'Food listing will unlock after FSSAI approval.', 'success');", true);
    }

    protected void BtnSubmitDonation_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        decimal quantity;
        int servings;
        DateTime preparation;
        DateTime expiry;
        if (!decimal.TryParse(txtQuantityKg.Text, out quantity) || quantity <= 0 ||
            !int.TryParse(txtServings.Text, out servings) || servings <= 0 ||
            !DateTime.TryParse(txtPrepTime.Text, out preparation) ||
            !DateTime.TryParse(txtExpiryTime.Text, out expiry) || expiry <= preparation)
        {
            ClientScript.RegisterStartupScript(GetType(), "donateInvalid",
                "window.showToast('Invalid Input', 'Please verify quantity, servings, and ensure expiry time is after preparation time.', 'warning');", true);
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);
        if (!PoshivaService.IsVerifiedRestaurant(userId))
        {
            pnlDonationForm.Visible = false;
            pnlRestaurantStatus.Visible = true;
            ClientScript.RegisterStartupScript(GetType(), "fssaiRequired",
                "window.showToast('FSSAI Approval Required', 'Your restaurant must be verified before listing food.', 'warning');", true);
            return;
        }

        List<HttpPostedFile> foodPhotos;
        string photoValidationMessage;
        if (!TryGetFoodPhotos(out foodPhotos, out photoValidationMessage))
        {
            ClientScript.RegisterStartupScript(GetType(), "foodPhotoInvalid",
                string.Format("window.showToast('Invalid Food Photos', '{0}', 'warning');", photoValidationMessage), true);
            return;
        }

        int categoryId;
        if (!int.TryParse(ddlCategory.SelectedValue, out categoryId)) categoryId = 1;

        string address = txtAddress.Text.Trim();
        string city = txtCity.Text.Trim();
        string pincode = "380001";
        string phone = txtPhone.Text.Trim();
        string storageType = string.IsNullOrWhiteSpace(ddlStorage.SelectedValue) ? "RoomTemperature" : ddlStorage.SelectedValue;

        DataTable user = new DataTable();
        using (SqlConnection con = new SqlConnection(connStr))
        using (SqlCommand cmd = new SqlCommand("SELECT AddressLine, City, Pincode, PhoneNumber FROM dbo.Users WHERE UserId = @UserId", con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                da.Fill(user);
            }
        }

        if (user.Rows.Count == 1)
        {
            DataRow u = user.Rows[0];
            if (string.IsNullOrWhiteSpace(address) && u["AddressLine"] != DBNull.Value)
                address = Convert.ToString(u["AddressLine"]);
            if (string.IsNullOrWhiteSpace(city) && u["City"] != DBNull.Value)
                city = Convert.ToString(u["City"]);
            if (u["Pincode"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(u["Pincode"])))
                pincode = Convert.ToString(u["Pincode"]);
            if (string.IsNullOrWhiteSpace(phone) && u["PhoneNumber"] != DBNull.Value)
                phone = Convert.ToString(u["PhoneNumber"]);
        }

        if (string.IsNullOrWhiteSpace(address)) address = "Pickup address not provided";
        if (string.IsNullOrWhiteSpace(city)) city = "Ahmedabad";
        if (string.IsNullOrWhiteSpace(phone)) phone = "Not provided";

        DateTime prepUtc = DateTime.SpecifyKind(preparation, DateTimeKind.Local).ToUniversalTime();
        DateTime expiryUtc = DateTime.SpecifyKind(expiry, DateTimeKind.Local).ToUniversalTime();

        string imageUrl = GetImageForCategory(categoryId);
        string title = txtTitle.Text.Trim();

        int donationId = 0;
        var imagePaths = new List<string>();
        var savedPhotoPaths = new List<string>();
        try
        {
            if (foodPhotos.Count > 0)
            {
                string uploadDirectory = Server.MapPath("~/Uploads/FoodDonations");
                Directory.CreateDirectory(uploadDirectory);
                foreach (HttpPostedFile photo in foodPhotos)
                {
                    string fileName = Guid.NewGuid().ToString("N") + ".jpg";
                    string physicalPath = Path.Combine(uploadDirectory, fileName);
                    photo.SaveAs(physicalPath);
                    savedPhotoPaths.Add(physicalPath);
                    imagePaths.Add("Uploads/FoodDonations/" + fileName);
                }
                imageUrl = imagePaths[0];
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                using (SqlTransaction transaction = con.BeginTransaction())
                {
                    string insertSql = @"INSERT INTO dbo.Donations
                                         (DonorUserId, CategoryId, Title, Description, DietaryType, QuantityKg, ServingsEstimated, PreparationDateTime, ExpiryDateTime, StorageType, PickupAddress, City, Pincode, ContactPhone, FoodImageUrl, DonationStatus)
                                         OUTPUT INSERTED.DonationId
                                         SELECT @UserId, @CategoryId, @Title, @Description, @DietaryType, @QuantityKg, @Servings, @Preparation, @Expiry, @StorageType, @Address, @City, @Pincode, @Phone, @ImageUrl, 'Available'
                                         WHERE EXISTS (
                                             SELECT 1 FROM dbo.RestaurantProfiles rp
                                             INNER JOIN dbo.Users u ON rp.UserId = u.UserId
                                             INNER JOIN dbo.Roles r ON u.RoleId = r.RoleId
                                             WHERE rp.UserId = @UserId AND rp.VerificationStatus = 'Verified'
                                               AND u.IsActive = 1 AND u.IsEmailVerified = 1 AND r.RoleCode = 'Donor')";
                    using (SqlCommand cmd = new SqlCommand(insertSql, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.Parameters.AddWithValue("@CategoryId", categoryId);
                        cmd.Parameters.AddWithValue("@Title", title);
                        cmd.Parameters.AddWithValue("@Description", title + " - Hygienically packed surplus food ready for rescue.");
                        cmd.Parameters.AddWithValue("@DietaryType", ddlDietary.SelectedValue);
                        cmd.Parameters.AddWithValue("@QuantityKg", quantity);
                        cmd.Parameters.AddWithValue("@Servings", servings);
                        cmd.Parameters.AddWithValue("@Preparation", prepUtc);
                        cmd.Parameters.AddWithValue("@Expiry", expiryUtc);
                        cmd.Parameters.AddWithValue("@StorageType", storageType);
                        cmd.Parameters.AddWithValue("@Address", address);
                        cmd.Parameters.AddWithValue("@City", city);
                        cmd.Parameters.AddWithValue("@Pincode", pincode);
                        cmd.Parameters.AddWithValue("@Phone", phone);
                        cmd.Parameters.AddWithValue("@ImageUrl", imageUrl);

                        object insertedId = cmd.ExecuteScalar();
                        if (insertedId != null && insertedId != DBNull.Value)
                        {
                            donationId = Convert.ToInt32(insertedId);
                        }
                    }

                    if (donationId > 0)
                    {
                        for (int i = 0; i < imagePaths.Count; i++)
                        {
                            using (SqlCommand imageCommand = new SqlCommand(
                                "INSERT INTO dbo.DonationImages (DonationId, ImagePath, SortOrder) VALUES (@DonationId, @ImagePath, @SortOrder)",
                                con, transaction))
                            {
                                imageCommand.Parameters.AddWithValue("@DonationId", donationId);
                                imageCommand.Parameters.AddWithValue("@ImagePath", imagePaths[i]);
                                imageCommand.Parameters.AddWithValue("@SortOrder", i + 1);
                                imageCommand.ExecuteNonQuery();
                            }
                        }
                        transaction.Commit();
                    }
                    else
                    {
                        transaction.Rollback();
                    }
                }
            }
        }
        catch
        {
            DeleteSavedPhotos(savedPhotoPaths);
            throw;
        }

        if (donationId == 0)
        {
            DeleteSavedPhotos(savedPhotoPaths);
            pnlDonationForm.Visible = false;
            pnlRestaurantStatus.Visible = true;
            ClientScript.RegisterStartupScript(GetType(), "fssaiRace",
                "window.showToast('FSSAI Approval Required', 'Your restaurant must be verified before listing food.', 'warning');", true);
            return;
        }

        PoshivaService.CreateNotification(
            userId,
            "Donation Published",
            string.Format("Your donation '{0}' ({1} servings) is now available for verified organizations.", title, servings),
            "Donation",
            "Dashboard.aspx");

        PoshivaService.LogAudit(
            userId,
            "CREATE_DONATION",
            "Donations",
            donationId > 0 ? (int?)donationId : null,
            string.Format("Donor #{0} submitted '{1}' ({2} kg / {3} servings).", userId, title, quantity, servings));

        pnlDonationSuccess.Visible = true;
        litDonationTitle.Text = Server.HtmlEncode(title);

        txtTitle.Text = "";
        txtServings.Text = "";
        txtQuantityKg.Text = "";
        txtPrepTime.Text = "";
        txtExpiryTime.Text = "";

        ClientScript.RegisterStartupScript(GetType(), "donateOk",
            "window.showToast('Donation Submitted!', 'Your surplus food batch is now in the verification pipeline.', 'success');", true);
    }

    private static string GetImageForCategory(int categoryId)
    {
        switch (categoryId)
        {
            case 2:
            case 3:
                return "Images/food-grocery.jpg";
            case 4:
                return "Images/food-fruits.jpg";
            case 5:
                return "Images/food-vegetables.jpg";
            default:
                return "Images/food-meal.jpg";
        }
    }

    private bool TryGetFoodPhotos(out List<HttpPostedFile> photos, out string error)
    {
        photos = new List<HttpPostedFile>();
        error = null;
        foreach (HttpPostedFile photo in fuFoodPhotos.PostedFiles)
        {
            if (photo == null || photo.ContentLength == 0) continue;
            if (photos.Count == 10)
            {
                error = "Choose no more than 10 food photos.";
                return false;
            }
            if (!string.Equals(Path.GetExtension(photo.FileName), ".jpg", StringComparison.OrdinalIgnoreCase))
            {
                error = "Food photos must be JPG files.";
                return false;
            }
            if (photo.ContentLength > 5 * 1024 * 1024)
            {
                error = "Each food photo must be 5 MB or smaller.";
                return false;
            }

            byte[] signature = new byte[3];
            Stream input = photo.InputStream;
            input.Position = 0;
            int bytesRead = input.Read(signature, 0, signature.Length);
            input.Position = 0;
            if (bytesRead != 3 || signature[0] != 0xFF || signature[1] != 0xD8 || signature[2] != 0xFF)
            {
                error = "One or more selected files are not valid JPG images.";
                return false;
            }
            photos.Add(photo);
        }
        return true;
    }

    private static void DeleteSavedPhotos(IEnumerable<string> paths)
    {
        foreach (string path in paths)
        {
            if (File.Exists(path)) File.Delete(path);
        }
    }
}
