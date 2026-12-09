<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab05._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>List Controls Example</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #0f766e">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 05</span>
            <h1>List Controls Example</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="form-section">
                <span class="field-label">Select Country:</span>
                <asp:Label ID="lblCountry" runat="server" Text="" />
                <asp:DropDownList ID="ddlCountries" runat="server">
                    <asp:ListItem Text="--Select--" Value="" />
                    <asp:ListItem Text="India" />
                    <asp:ListItem Text="USA" />
                    <asp:ListItem Text="UK" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCountry" runat="server"
                    ControlToValidate="ddlCountries" ErrorMessage="Select a country"
                    CssClass="error" InitialValue="" ValidationGroup="Country" />
                <asp:Button ID="btnShowCountry" runat="server" Text="Show Country"
                    OnClick="btnShowCountry_Click" ValidationGroup="Country" />
                <asp:Label ID="lblCountryResult" runat="server" CssClass="result" ForeColor="Green" />
            </div>

            <div class="form-section">
                <span class="field-label">Select Fruits:</span>
                <asp:Label ID="lblFruits" runat="server" Text="" />
                <asp:ListBox ID="lstFruits" runat="server" SelectionMode="Multiple">
                    <asp:ListItem Text="Apple" />
                    <asp:ListItem Text="Banana" />
                    <asp:ListItem Text="Mango" />
                    <asp:ListItem Text="Orange" />
                </asp:ListBox>
                <asp:Button ID="btnShowFruits" runat="server" Text="Show Fruits"
                    OnClick="btnShowFruits_Click" CausesValidation="false" />
                <asp:Label ID="lblFruitsResult" runat="server" CssClass="result" ForeColor="Green" />
            </div>

            <div class="form-section">
                <span class="field-label">Select Hobbies:</span>
                <asp:Label ID="lblHobbies" runat="server" Text="" />
                <asp:CheckBoxList ID="chkHobbies" runat="server">
                    <asp:ListItem Text="Reading" />
                    <asp:ListItem Text="Traveling" />
                    <asp:ListItem Text="Music" />
                    <asp:ListItem Text="Sports" />
                </asp:CheckBoxList>
                <asp:Button ID="btnShowHobbies" runat="server" Text="Show Hobbies"
                    OnClick="btnShowHobbies_Click" CausesValidation="false" />
                <asp:Label ID="lblHobbiesResult" runat="server" CssClass="result" ForeColor="Green" />
            </div>

            <div class="form-section">
                <span class="field-label">Select Gender:</span>
                <asp:Label ID="lblGender" runat="server" Text="" />
                <asp:RadioButtonList ID="rblGender" runat="server">
                    <asp:ListItem Text="Male" />
                    <asp:ListItem Text="Female" />
                    <asp:ListItem Text="Other" />
                </asp:RadioButtonList>
                <asp:Button ID="btnShowGender" runat="server" Text="Show Gender"
                    OnClick="btnShowGender_Click" CausesValidation="false" />
                <asp:Label ID="lblGenderResult" runat="server" CssClass="result" ForeColor="Green" />
            </div>
        </form>
    </main>
</body>
</html>
