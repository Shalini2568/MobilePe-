using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Mobilepe
{
    public partial class UserRights : System.Web.UI.Page
    {
        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["constr"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Only Admin can access this page
                if (Session["role"] == null || !Session["role"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("~/Home.aspx");
                }

                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT Username FROM AppUsers WHERE IsActive = 1 ORDER BY Username";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlUsers.DataSource = reader;
                            ddlUsers.DataTextField = "Username";
                            ddlUsers.DataValueField = "Username";
                            ddlUsers.DataBind();
                        }
                    }
                }
                ddlUsers.Items.Insert(0, new ListItem("-- Select a User --", ""));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading users: " + ex.Message, false);
            }
        }

        protected void ddlUsers_SelectedIndexChanged(object sender, EventArgs e)
        {
            cblRights.ClearSelection();
            if (string.IsNullOrEmpty(ddlUsers.SelectedValue)) return;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT AllowedPage, Role FROM AppUsers WHERE Username = @Username";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", ddlUsers.SelectedValue);
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string role = reader["Role"].ToString();
                                string allowedPage = reader["AllowedPage"] != DBNull.Value ? reader["AllowedPage"].ToString() : "";

                                if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                                {
                                    ListItem item = cblRights.Items.FindByValue("All");
                                    if (item != null) item.Selected = true;
                                }
                                else if (!string.IsNullOrEmpty(allowedPage))
                                {
                                    string[] pages = allowedPage.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
                                    foreach (string page in pages)
                                    {
                                        ListItem item = cblRights.Items.FindByValue(page.Trim());
                                        if (item != null) item.Selected = true;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading user details: " + ex.Message, false);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlUsers.SelectedValue))
            {
                ShowMessage("Please select a user.", false);
                return;
            }

            List<string> selectedPages = new List<string>();
            foreach (ListItem item in cblRights.Items)
            {
                if (item.Selected)
                {
                    selectedPages.Add(item.Value);
                }
            }

            if (selectedPages.Count == 0)
            {
                ShowMessage("Please select at least one right to assign.", false);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string allowedPage = string.Join(",", selectedPages);
                    string query = "UPDATE AppUsers SET AllowedPage = @AllowedPage WHERE Username = @Username";
                    
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@AllowedPage", allowedPage);
                        cmd.Parameters.AddWithValue("@Username", ddlUsers.SelectedValue);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                
                ShowMessage("Rights updated successfully for user: " + ddlUsers.SelectedValue, true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error saving rights: " + ex.Message, false);
            }
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;
            lblMessage.ForeColor = isSuccess ? System.Drawing.Color.Green : System.Drawing.Color.Red;
        }
    }
}