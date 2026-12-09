using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab04
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string name = Server.HtmlEncode(txtName.Text);
                string email = Server.HtmlEncode(txtEmail.Text);
                string age = Server.HtmlEncode(txtAge.Text);
                string gender = rblGender.SelectedValue;
                string country = ddlCountry.SelectedValue;
                string hobbies = "";

                foreach (ListItem item in chkHobbies.Items)
                {
                    if (item.Selected)
                        hobbies += item.Text + " ";
                }

                if (string.IsNullOrEmpty(hobbies))
                    hobbies = "None";

                lblResult.Text = "<b>Registration Successful!</b><br/>" +
                    "Name: " + name + "<br/>" +
                    "Email: " + email + "<br/>" +
                    "Age: " + age + "<br/>" +
                    "Gender: " + gender + "<br/>" +
                    "Country: " + country + "<br/>" +
                    "Hobbies: " + hobbies;
            }
            else
            {
                lblResult.Text = "";
            }
        }
    }
}
