using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Web_application_using_web_controls
{
    public partial class _Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Nothing needed on page load
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string name = txtName.Text;
                string email = txtEmail.Text;
                string age = txtAge.Text;
                string gender = rblGender.SelectedItem?.Text ?? "";
                string country = ddlCountry.SelectedItem?.Text ?? "";

                // Get selected hobbies
                string hobbies = "";

                foreach (ListItem item in chkHobbies.Items)
                {
                    if (item.Selected)
                        hobbies += item.Text + " ";
                }

                if (string.IsNullOrEmpty(hobbies))
                    hobbies = "None";

                lblResult.Text =
                    $"<b>Registration Successful!</b><br/>" +
                    $"Name: {name} <br/>" +
                    $"Email: {email} <br/>" +
                    $"Age: {age} <br/>" +
                    $"Gender: {gender} <br/>" +
                    $"Country: {country} <br/>" +
                    $"Hobbies: {hobbies}";
            }
        }
    }
}
