<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="Lab07._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Student Data Management</title>
    <link rel="stylesheet" href="../styles.css" />
</head>
<body style="--accent: #15803d">
    <main class="shell wide">
        <a class="back" href="../index.html">← All practicals</a>
        <header class="hero">
            <span class="eyebrow">ASP.NET LAB · PROGRAM 07</span>
            <h1>Student Data Management</h1>
        </header>
        <form id="form1" runat="server" class="panel">
            <div class="data-section">
                <asp:Label ID="lblGridView" runat="server" Text="Student List:" Font-Bold="true" />
                <div class="table-wrap">
                    <asp:GridView ID="gvStudents" runat="server"
                        AutoGenerateColumns="False" DataKeyNames="ID"
                        CssClass="data-grid">
                        <Columns>
                            <asp:BoundField DataField="ID" HeaderText="ID" ReadOnly="True" />
                            <asp:BoundField DataField="Name" HeaderText="Name" />
                            <asp:BoundField DataField="Age" HeaderText="Age" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

            <div class="data-section">
                <asp:Label ID="lblDetails" runat="server" Text="Student Details:" Font-Bold="true" />
                <div class="table-wrap">
                    <asp:DetailsView ID="dvStudent" runat="server"
                        AutoGenerateRows="False" GridLines="Both" CssClass="data-grid">
                        <Fields>
                            <asp:BoundField DataField="ID" HeaderText="ID" ReadOnly="True" />
                            <asp:BoundField DataField="Name" HeaderText="Name" />
                            <asp:BoundField DataField="Age" HeaderText="Age" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                        </Fields>
                    </asp:DetailsView>
                </div>
            </div>
        </form>
    </main>
</body>
</html>
