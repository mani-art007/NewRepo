<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab12._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Online Examination</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #4f46e5">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 12</span>
            <h1>Online Examination</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <asp:Label ID="lblQuestion" runat="server" CssClass="question" Font-Bold="true" Font-Size="Large" />
            <asp:RadioButtonList ID="rblOptions" runat="server"
                RepeatDirection="Vertical" CssClass="exam-options" />
            <asp:Button ID="btnNext" runat="server" Text="Next"
                OnClick="btnNext_Click" />
            <asp:Label ID="lblResult" runat="server" CssClass="result" Visible="false" Font-Bold="true" />
        </form>
    </main>
</body>
</html>
