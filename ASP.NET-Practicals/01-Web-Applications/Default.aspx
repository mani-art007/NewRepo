<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab01._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Simple ASP.NET Web Application</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #2563eb">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 01</span>
            <h1>Simple ASP.NET Web Application</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="form-section">
                <span class="field-label">Enter Your Name:</span>
                <asp:Label ID="lblPrompt" runat="server" Text="" />
                <asp:TextBox ID="txtName" runat="server" Width="200px" />
            </div>
            <asp:Button ID="btnSubmit" runat="server" Text="Submit"
                OnClick="btnSubmit_Click" />
            <asp:Label ID="lblResult" runat="server" CssClass="result" ForeColor="Blue" Font-Bold="true" />
        </form>
    </main>
</body>
</html>
