<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab02._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Enter Your Details</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #7c3aed">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 02</span>
            <h1>Enter Your Details</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="form-section">
                <span class="field-label">Name:</span>
                <asp:Label ID="lblName" runat="server" Text="" />
                <asp:TextBox ID="txtName" runat="server" />
            </div>
            <div class="form-section">
                <span class="field-label">Gmail:</span>
                <asp:Label ID="lblGmail" runat="server" Text="" />
                <asp:TextBox ID="txtGmail" runat="server" />
            </div>
            <asp:Button ID="btnSubmit" runat="server" Text="Submit"
                OnClick="btnSubmit_Click" />
            <asp:Label ID="lblResult" runat="server" CssClass="result" ForeColor="Green" />
        </form>
    </main>
</body>
</html>
