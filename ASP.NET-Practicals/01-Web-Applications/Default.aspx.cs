using System;
using System.Web.UI;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string name = txtName.Text.Trim();

        if (!string.IsNullOrEmpty(name))
        {
            lblResult.Text = "Hello, " + name +
                "! Welcome to ASP.NET Web Forms.";
        }
        else
        {
            lblResult.Text = "Please Enter Your Name.";
        }
    }
}
