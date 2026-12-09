using System;
using System.Web.UI.WebControls;

namespace WebApplication_ListControls
{
    public partial class _Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnShowCountry_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlCountries.SelectedValue))
                lblCountryResult.Text = "You selected: " +
                    ddlCountries.SelectedValue;
            else
                lblCountryResult.Text = "Please select a country.";
        }

        protected void btnShowFruits_Click(object sender, EventArgs e)
        {
            string selectedFruits = "";

            foreach (ListItem item in lstFruits.Items)
            {
                if (item.Selected)
                    selectedFruits += item.Text + " ";
            }

            lblFruitsResult.Text =
                string.IsNullOrEmpty(selectedFruits) ?
                "Please select fruits." :
                "You selected: " + selectedFruits;
        }

        protected void btnShowHobbies_Click(object sender, EventArgs e)
        {
            string selectedHobbies = "";

            foreach (ListItem item in chkHobbies.Items)
            {
                if (item.Selected)
                    selectedHobbies += item.Text + " ";
            }

            lblHobbiesResult.Text =
                string.IsNullOrEmpty(selectedHobbies) ?
                "Please select hobbies." :
                "You selected: " + selectedHobbies;
        }

        protected void btnShowGender_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(rblGender.SelectedValue))
                lblGenderResult.Text = "You selected: " +
                    rblGender.SelectedValue;
            else
                lblGenderResult.Text = "Please select your gender.";
        }
    }
}
