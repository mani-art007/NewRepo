using System;
using System.Web.UI;

namespace Lab06
{
    public partial class _Default : Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string name = Server.HtmlEncode(txtName.Text);
                string email = Server.HtmlEncode(txtEmail.Text);
                string gender = rblGender.SelectedValue;

                lblResult.Text = "Registration Successful!<br/>" +
                    "Name: " + name + "<br/>Email: " + email +
                    "<br/>Gender: " + gender;
            }
            else
            {
                lblResult.Text = "";
            }
        }
    }
}
