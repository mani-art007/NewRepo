<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab11._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Add Student</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #9333ea">
    <main class="shell">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 11</span>
            <h1>Add Student</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <asp:Label ID="Label1" runat="server" CssClass="result" ForeColor="Green" />
            <div class="form-section">
                <span class="field-label">Name:</span>
                <asp:TextBox ID="TextBox1" runat="server" />
            </div>
            <div class="form-section">
                <span class="field-label">Age:</span>
                <asp:TextBox ID="TextBox2" runat="server" />
            </div>
            <asp:Button ID="Button1" runat="server" Text="Add Student"
                OnClick="btnAdd_Click" />
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="true" CssClass="data-grid" />
            </div>
        </form>
    </main>
</body>
</html>
