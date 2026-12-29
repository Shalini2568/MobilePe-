using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace Mobilepe
{
    public partial class View : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initial load
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string phone = txtPhone.Text.Trim();
            
            if (string.IsNullOrEmpty(phone))
            {
                lblMessage.Text = "Please enter a phone number.";
                lblMessage.Visible = true;
                return;
            }

            // Clean phone number
            string cleanPhone = System.Text.RegularExpressions.Regex.Replace(phone, "[^0-9]", "");
            if (cleanPhone.StartsWith("91") && cleanPhone.Length > 10)
            {
                cleanPhone = cleanPhone.Substring(2);
            }

            lblMessage.Visible = false;

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"
                        SELECT 
                            (SELECT TOP 1 CouponNo FROM WalletRegistrations WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)) AS [Registration No],
                            TransactionDate AS [Date], 
                            OutletName AS [Outlet], 
                            Amount 
                        FROM History 
                        WHERE PhoneNumber = @Phone OR PhoneNumber = CONCAT('91', @Phone)
                        ORDER BY TransactionDate DESC";

                    using (SqlDataAdapter sda = new SqlDataAdapter(sql, conn))
                    {
                        sda.SelectCommand.Parameters.AddWithValue("@Phone", cleanPhone);
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        
                        // gvTransactions.DataSource = dt;
                        // gvTransactions.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.Visible = true;
            }
        }
    }
}