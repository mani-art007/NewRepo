using System;
using System.Collections.Generic;
using System.Web.UI;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string name = TextBox1.Text;
        string email = TextBox2.Text;
        string course = TextBox3.Text;

        string gender = "";

        if (RadioButton1.Checked)
            gender = RadioButton1.Text;

        else if (RadioButton2.Checked)
            gender = RadioButton2.Text;

        Label1.Text = "Name: " + name;
        Label2.Text = "Gender: " + gender;
        Label3.Text = "Email Id: " + email;
        Label4.Text = "Course: " + course;

        List<string> SelectedSports = new List<string>();

        if (CheckBox1.Checked)
            SelectedSports.Add(CheckBox1.Text);

        if (CheckBox2.Checked)
            SelectedSports.Add(CheckBox2.Text);

        if (CheckBox3.Checked)
            SelectedSports.Add(CheckBox3.Text);

        if (SelectedSports.Count > 0)
            Label5.Text = "Selected Sports: " +
                string.Join(", ", SelectedSports);

        else
            Label5.Text = "No Sports Selected.";
    }
}
