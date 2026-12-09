using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string name = txtName.Text;
        string gmail = txtGmail.Text;

        if (!gmail.EndsWith("@gmail.com",
            StringComparison.OrdinalIgnoreCase))
        {
            lblResult.Text = "Please Enter A Valid Gmail Address.";
            lblResult.ForeColor = System.Drawing.Color.Red;
        }
        else
        {
            lblResult.Text = string.Format(
                "Hello {0}, Your Gmail is {1}.",
                Server.HtmlEncode(name),
                Server.HtmlEncode(gmail));

            lblResult.ForeColor = System.Drawing.Color.Green;
        }
    }
}
