using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace Mobilepe
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["logout"] == "1")
                {
                    Session.Clear();
                    Session.Abandon();
                    
                    // Prevent caching so back button doesn't show sensitive data
                    Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));
                    Response.Cache.SetCacheability(HttpCacheability.NoCache);
                    Response.Cache.SetNoStore();
                }

                txtUsername.Text = "";
                txtPassword.Attributes.Add("value", "");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            // Validate input
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                ShowMessage("Please enter both username and password.", false);
                return;
            }

            bool isValid = false;
            string role = "";

            try
            {
                string connStr =ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT Role, AllowedPage FROM AppUsers WHERE Username = @User AND PasswordHash = @Pass AND IsActive = 1";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@User", username);
                        cmd.Parameters.AddWithValue("@Pass", password);
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                isValid = true;
                                role = reader["Role"].ToString();
                                Session["AllowedPage"] = reader["AllowedPage"] != DBNull.Value ? reader["AllowedPage"].ToString() : "";
                            }
                        }
                        
                        // Update LastLoginAt if valid
                        if (isValid)
                        {
                            string updateQuery = "UPDATE AppUsers SET LastLoginAt = GETDATE() WHERE Username = @User";
                            using (SqlCommand updateCmd = new SqlCommand(updateQuery, conn))
                            {
                                updateCmd.Parameters.AddWithValue("@User", username);
                                updateCmd.ExecuteNonQuery();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("DB Error: " + ex.Message, false);
                return;
            }

            if (isValid)
            {
                Session["user"] = username;
                Session["role"] = role;
                
                string allowedPage = Session["AllowedPage"] as string;
                if (role != "Admin" && !string.IsNullOrEmpty(allowedPage) && allowedPage != "All")
                {
                    string[] pages = allowedPage.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
                    Response.Redirect("~/" + pages[0].Trim());
                }
                else
                {
                    Response.Redirect("~/Home.aspx");
                }
            }
            else
            {
                ShowMessage("Invalid credentials. Please try again.", false);
            }
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;
            lblMessage.CssClass = isSuccess ? "alert" : "alert alert-error";
        }
    }
}
