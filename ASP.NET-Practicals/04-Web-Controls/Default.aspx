<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab04._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Registration Form</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #db2777">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 04</span>
            <h1>Registration Form</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="form-section">
                <span class="field-label">Name:</span>
                <asp:Label ID="lblName" runat="server" Text="" />
                <asp:TextBox ID="txtName" runat="server" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                    ControlToValidate="txtName" ErrorMessage="Name is required"
                    CssClass="error" />
            </div>
            <div class="form-section">
                <span class="field-label">Email:</span>
                <asp:Label ID="lblEmail" runat="server" Text="" />
                <asp:TextBox ID="txtEmail" runat="server" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail" ErrorMessage="Email is required"
                    CssClass="error" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail" ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                    ErrorMessage="Invalid Email format" CssClass="error" />
            </div>
            <div class="form-section">
                <span class="field-label">Age:</span>
                <asp:Label ID="lblAge" runat="server" Text="" />
                <asp:TextBox ID="txtAge" runat="server" Width="80px" />
                <asp:RequiredFieldValidator ID="rfvAge" runat="server"
                    ControlToValidate="txtAge" ErrorMessage="Age is required"
                    CssClass="error" />
                <asp:RangeValidator ID="rvAge" runat="server"
                    ControlToValidate="txtAge" MinimumValue="18" MaximumValue="60"
                    Type="Integer" ErrorMessage="Age must be between 18 and 60"
                    CssClass="error" />
            </div>
            <div class="form-section">
                <span class="field-label">Gender:</span>
                <asp:Label ID="lblGender" runat="server" Text="" />
                <asp:RadioButtonList ID="rblGender" runat="server">
                    <asp:ListItem Text="Male" />
                    <asp:ListItem Text="Female" />
                    <asp:ListItem Text="Other" />
                </asp:RadioButtonList>
                <asp:RequiredFieldValidator ID="rfvGender" runat="server"
                    ControlToValidate="rblGender" ErrorMessage="Select gender"
                    CssClass="error" InitialValue="" />
            </div>
            <div class="form-section">
                <span class="field-label">Country:</span>
                <asp:Label ID="lblCountry" runat="server" Text="" />
                <asp:DropDownList ID="ddlCountry" runat="server">
                    <asp:ListItem Text="--Select--" Value="" />
                    <asp:ListItem Text="India" />
                    <asp:ListItem Text="USA" />
                    <asp:ListItem Text="UK" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCountry" runat="server"
                    ControlToValidate="ddlCountry" ErrorMessage="Select country"
                    CssClass="error" InitialValue="" />
            </div>
            <div class="form-section">
                <span class="field-label">Hobbies:</span>
                <asp:Label ID="lblHobbies" runat="server" Text="" />
                <asp:CheckBoxList ID="chkHobbies" runat="server">
                    <asp:ListItem Text="Reading" />
                    <asp:ListItem Text="Traveling" />
                    <asp:ListItem Text="Music" />
                    <asp:ListItem Text="Sports" />
                </asp:CheckBoxList>
            </div>
            <asp:Button ID="btnSubmit" runat="server" Text="Submit"
                OnClick="btnSubmit_Click" />
            <asp:Label ID="lblResult" runat="server" CssClass="result" ForeColor="Green" />
        </form>
    </main>
</body>
</html>
