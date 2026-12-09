<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="WebApplication_ListControls._Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Web Application Using List Controls</title>

    <style>
        body { font-family: Arial; margin: 20px; }
        .form-section { margin-bottom: 15px; }
        .error { color: red; }
    </style>

</head>
<body>
    <form id="form1" runat="server">

        <h2>List Controls Example</h2>

        <!-- DropDownList -->
        <div class="form-section">

            <asp:Label ID="lblCountry" runat="server"
                Text="Select Country:" />

            <asp:DropDownList ID="ddlCountries" runat="server">
                <asp:ListItem Text="--Select--" Value="" />
                <asp:ListItem Text="India" />
                <asp:ListItem Text="USA" />
                <asp:ListItem Text="UK" />
            </asp:DropDownList>

            <asp:RequiredFieldValidator ID="rfvCountry"
                runat="server" ControlToValidate="ddlCountries"
                InitialValue="" ErrorMessage="Select a country"
                CssClass="error" />

            <asp:Button ID="btnShowCountry" runat="server"
                Text="Show Country"
                OnClick="btnShowCountry_Click" />

            <br />

            <asp:Label ID="lblCountryResult" runat="server"
                ForeColor="Green" />

        </div>

        <!-- ListBox -->
        <div class="form-section">

            <asp:Label ID="lblFruits" runat="server"
                Text="Select Fruits:" />

            <asp:ListBox ID="lstFruits" runat="server"
                SelectionMode="Multiple">

                <asp:ListItem Text="Apple" />
                <asp:ListItem Text="Banana" />
                <asp:ListItem Text="Mango" />
                <asp:ListItem Text="Orange" />

            </asp:ListBox>

            <asp:Button ID="btnShowFruits" runat="server"
                Text="Show Fruits"
                OnClick="btnShowFruits_Click" />

            <br />

            <asp:Label ID="lblFruitsResult" runat="server"
                ForeColor="Green" />

        </div>

        <!-- CheckBoxList -->
        <div class="form-section">

            <asp:Label ID="lblHobbies" runat="server"
                Text="Select Hobbies:" />

            <asp:CheckBoxList ID="chkHobbies" runat="server">

                <asp:ListItem Text="Reading" />
                <asp:ListItem Text="Traveling" />
                <asp:ListItem Text="Music" />
                <asp:ListItem Text="Sports" />

            </asp:CheckBoxList>

            <asp:Button ID="btnShowHobbies" runat="server"
                Text="Show Hobbies"
                OnClick="btnShowHobbies_Click" />

            <br />

            <asp:Label ID="lblHobbiesResult" runat="server"
                ForeColor="Green" />

        </div>

        <!-- RadioButtonList -->
        <div class="form-section">

            <asp:Label ID="lblGender" runat="server"
                Text="Select Gender:" />

            <asp:RadioButtonList ID="rblGender" runat="server">

                <asp:ListItem Text="Male" />
                <asp:ListItem Text="Female" />
                <asp:ListItem Text="Other" />

            </asp:RadioButtonList>

            <asp:Button ID="btnShowGender" runat="server"
                Text="Show Gender"
                OnClick="btnShowGender_Click" />

            <br />

            <asp:Label ID="lblGenderResult" runat="server"
                ForeColor="Green" />

        </div>

    </form>
</body>
</html>
