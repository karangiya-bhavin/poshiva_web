    using System;
using System.Web.UI;

public partial class FindFood : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Response.Redirect("Explore.aspx");
    }
}
