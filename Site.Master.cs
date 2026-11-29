using System;
using System.Web.UI;

public partial class SiteMaster : MasterPage
{
    public bool IsLoggedIn { get; set; }
    public string CurrentUserName { get; set; }
    public string CurrentUserRole { get; set; }
    public bool IsAdmin { get; set; }
    public bool IsRestaurant { get; set; }
    public bool IsOrganization { get; set; }
    public bool IsVolunteer { get; set; }
    public bool IsRestaurantVerified { get; set; }
    public int UnreadNotificationCount { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserName"] != null)
        {
            IsLoggedIn = true;
            CurrentUserName = Session["UserName"].ToString();
            CurrentUserRole = Session["Role"] != null ? Session["Role"].ToString() : "Donor";
            IsAdmin = string.Equals(CurrentUserRole, "Admin", StringComparison.OrdinalIgnoreCase);
            IsRestaurant = string.Equals(CurrentUserRole, "Donor", StringComparison.OrdinalIgnoreCase);
            IsOrganization = string.Equals(CurrentUserRole, "NGO", StringComparison.OrdinalIgnoreCase);
            IsVolunteer = string.Equals(CurrentUserRole, "Volunteer", StringComparison.OrdinalIgnoreCase);
            if (Session["UserId"] != null)
            {
                int userId;
                if (int.TryParse(Convert.ToString(Session["UserId"]), out userId))
                {
                    UnreadNotificationCount = PoshivaService.GetUnreadNotificationCount(userId);
                    IsRestaurantVerified = IsRestaurant && PoshivaService.IsVerifiedRestaurant(userId);
                }
            }
        }
        else
        {
            IsLoggedIn = false;
            CurrentUserName = string.Empty;
            CurrentUserRole = string.Empty;
            IsAdmin = false;
            IsRestaurant = false;
            IsOrganization = false;
            IsVolunteer = false;
            IsRestaurantVerified = false;
            UnreadNotificationCount = 0;
        }
    }
}
