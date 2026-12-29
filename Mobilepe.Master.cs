using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Mobilepe
{
    public partial class Mobilepe : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (navHome != null)
            {
                navHome.Visible = !Request.Url.AbsolutePath.EndsWith("Home.aspx", StringComparison.OrdinalIgnoreCase);
            }

            if (Session["role"] != null && Session["role"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                profileMenu.Visible = true;
                if (navLogout != null) navLogout.Visible = false;
            }
            else
            {
                profileMenu.Visible = false;
                if (navLogout != null) navLogout.Visible = true;
                
                // Enforce User Rights
                if (Session["AllowedPage"] != null)
                {
                    string allowedPage = Session["AllowedPage"].ToString();
                    if (!string.IsNullOrEmpty(allowedPage) && allowedPage != "All")
                    {
                        string currentPath = Request.Url.AbsolutePath;
                        bool hasAccess = false;
                        string[] pages = allowedPage.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
                        foreach (string page in pages)
                        {
                            if (currentPath.EndsWith(page.Trim(), StringComparison.OrdinalIgnoreCase))
                            {
                                hasAccess = true;
                                break;
                            }
                        }
                        if (!hasAccess && !currentPath.EndsWith("Login.aspx", StringComparison.OrdinalIgnoreCase))
                        {
                            Response.Redirect("~/" + pages[0].Trim());
                        }
                    }
                }
            }
        }
    }
}