using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Contact : Page
{
    private readonly string connStr = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnSendMessage_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            string sql = "INSERT INTO dbo.ContactInquiries (FullName, Email, Phone, InquiryCategory, Subject, Message) VALUES (@Name, @Email, @Phone, @Category, @Subject, @Message)";
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", "Not provided");
                cmd.Parameters.AddWithValue("@Category", ddlSubject.SelectedValue);
                cmd.Parameters.AddWithValue("@Subject", ddlSubject.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());
                cmd.ExecuteNonQuery();
            }
        }

        var successPanel = FindControlRecursive(this, "pnlSuccess") as System.Web.UI.WebControls.Panel;
        if (successPanel != null)
        {
            successPanel.Visible = true;
        }
        txtName.Text = string.Empty;
        txtEmail.Text = string.Empty;
        ddlSubject.SelectedIndex = 0;
        txtMessage.Text = string.Empty;
    }

    private static Control FindControlRecursive(Control root, string id)
    {
        if (root == null) return null;
        if (root.ID == id) return root;

        foreach (Control child in root.Controls)
        {
            var match = FindControlRecursive(child, id);
            if (match != null) return match;
        }

        return null;
    }
}
