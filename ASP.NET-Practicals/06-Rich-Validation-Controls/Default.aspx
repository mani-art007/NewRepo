<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab06._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Registration</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #ea580c">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 06</span>
            <h1>Registration</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="form-section">
                <span class="field-label">Name:</span>
                <asp:TextBox ID="txtName" runat="server" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                    ControlToValidate="txtName" ErrorMessage="Required"
                    CssClass="error" />
            </div>
            <div class="form-section">
                <span class="field-label">Email:</span>
                <asp:TextBox ID="txtEmail" runat="server" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail" ErrorMessage="Required"
                    CssClass="error" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail" ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                    ErrorMessage="Invalid Email format" CssClass="error" />
            </div>
            <div class="form-section">
                <span class="field-label">Gender:</span>
                <asp:RadioButtonList ID="rblGender" runat="server">
                    <asp:ListItem Text="Male" />
                    <asp:ListItem Text="Female" />
                </asp:RadioButtonList>
                <asp:RequiredFieldValidator ID="rfvGender" runat="server"
                    ControlToValidate="rblGender" ErrorMessage="Select"
                    CssClass="error" InitialValue="" />
            </div>
            <asp:Button ID="btnSubmit" runat="server" Text="Submit"
                OnClick="btnSubmit_Click" />
            <asp:Label ID="lblResult" runat="server" CssClass="result" ForeColor="Green" />
        </form>
    </main>
</body>
</html>
