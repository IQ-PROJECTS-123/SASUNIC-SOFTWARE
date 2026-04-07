using System;
using System.Data;
using System.Web;
using System.Web.UI;

namespace SASUNIC_SOFTWARE
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string slug = Convert.ToString(Page.RouteData.Values["slug"]);

                // 🔥 HOMEPAGE FIX (IMPORTANT)
                if (string.IsNullOrEmpty(slug) || slug.ToLower() == "default")
                {
                    slug = "Sasunic"; // DB me Title = Sasunic hona chahiye
                }

                // ✅ Normalize
                slug = slug.Trim().ToLower();

                // 🔥 DB CALL
                DataTable dt = Utility._GetDataTable24(
                    "SELECT * FROM SiteContent WHERE LOWER(REPLACE(Title,' ','-')) = '" + slug + "'"
                );

                if (dt != null && dt.Rows.Count > 0)
                {
                    string title = dt.Rows[0]["PageTitle"].ToString();
                    string content = dt.Rows[0]["PageContent"].ToString();

                    // 🔥 FIX: HTML decode (SharePoint issue)
                    content = HttpUtility.HtmlDecode(content);
                    content = HttpUtility.HtmlDecode(content);

                    // ✅ Bind content only
                    lblContent.Text = content;

                    // ✅ SEO Title (browser tab)
                    Page.Title = title;
                }
                else
                {
                    Show404();
                }
            }
        }

        // ✅ 404 handler
        private void Show404()
        {
            Response.StatusCode = 404;

            lblContent.Text = @"
                <div style='text-align:center;padding:60px'>
                    <h1>404 - Page Not Found</h1>
                    <p>The page you are looking for does not exist.</p>
                </div>";

            Page.Title = "404 - Page Not Found";
        }
    }
}