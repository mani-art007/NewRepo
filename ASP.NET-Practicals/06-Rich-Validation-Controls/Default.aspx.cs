using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApp_Rich
{
    public partial class _Default : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string name = txtName.Text;
                string email = txtEmail.Text;
                string gender = rblGender.SelectedItem?.Text ?? "";

                lblResult.Text =
                    $"Registration Successful!<br/>" +
                    $"Name: {name}<br/>Email: {email}<br/>Gender: {gender}";
            }
        }
    }
}
