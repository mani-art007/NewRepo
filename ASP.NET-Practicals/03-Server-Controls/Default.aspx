<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab03._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Student Registration</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #0891b2">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 03</span>
            <h1>Student Registration</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="form-section">
                <span class="field-label">Name:</span>
                <asp:TextBox ID="TextBox1" runat="server" Width="181px" />
            </div>
            <div class="form-section">
                <span class="field-label">Email Id:</span>
                <asp:TextBox ID="TextBox2" runat="server" />
            </div>
            <div class="form-section">
                <span class="field-label">Course:</span>
                <asp:TextBox ID="TextBox3" runat="server" Width="210px" />
            </div>
            <div class="form-section">
                <span class="field-label">Gender:</span>
                <asp:RadioButton ID="RadioButton1" runat="server"
                    Text="Male" GroupName="gender" AutoPostBack="True" />
                <asp:RadioButton ID="RadioButton2" runat="server"
                    Text="Female" GroupName="gender" AutoPostBack="True" />
            </div>
            <div class="form-section">
                <span class="field-label">Sports:</span>
                <asp:CheckBox ID="CheckBox1" runat="server" Text="Chess" />
                <asp:CheckBox ID="CheckBox2" runat="server" Text="Cricket" />
                <asp:CheckBox ID="CheckBox3" runat="server" Text="Tennis" />
            </div>
            <asp:Button ID="Button1" runat="server" Text="Submit"
                OnClick="Button1_Click" />
            <div class="result">
                <asp:Label ID="Label1" runat="server" Text="" /><br />
                <asp:Label ID="Label2" runat="server" Text="" /><br />
                <asp:Label ID="Label3" runat="server" Text="" /><br />
                <asp:Label ID="Label4" runat="server" Text="" /><br />
                <asp:Label ID="Label5" runat="server" Text="" /><br />
            </div>
        </form>
    </main>
</body>
</html>
