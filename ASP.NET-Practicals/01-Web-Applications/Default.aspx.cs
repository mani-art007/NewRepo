using System;
using System.Web.UI;

namespace Lab01
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();

            if (!string.IsNullOrEmpty(name))
            {
                lblResult.Text = "Hello, " + Server.HtmlEncode(name) +
                    "! Welcome to ASP.NET Web Forms.";
            }
            else
            {
                lblResult.Text = "Please Enter Your Name.";
            }
        }
    }
}
