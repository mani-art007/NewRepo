<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="WebApplication_DataControls._Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Web Application Using Data Controls</title>

    <style>
        body { font-family: Arial; margin: 20px; }
        h2 { color: #2E8B57; }
        .data-section { margin-bottom: 30px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <h2>Student Data Management</h2>

        <!-- GridView to display all students -->
        <div class="data-section">

            <asp:Label ID="lblGridView" runat="server"
                Text="Student List:" Font-Bold="true" />

            <asp:GridView ID="gvStudents" runat="server"
                AutoGenerateColumns="False" DataKeyNames="ID"
                Width="600px" CssClass="grid"
                BorderColor="Black" BorderWidth="1px">

                <Columns>

                    <asp:BoundField DataField="ID"
                        HeaderText="ID" ReadOnly="True" />

                    <asp:BoundField DataField="Name"
                        HeaderText="Name" />

                    <asp:BoundField DataField="Age"
                        HeaderText="Age" />

                    <asp:BoundField DataField="Email"
                        HeaderText="Email" />

                </Columns>

            </asp:GridView>

        </div>

        <!-- DetailsView to show single record -->
        <div class="data-section">

            <asp:Label ID="lblDetails" runat="server"
                Text="Student Details:" Font-Bold="true" />

            <asp:DetailsView ID="dvStudent" runat="server"
                AutoGenerateRows="False" Width="400px"
                GridLines="Both">

                <Fields>

                    <asp:BoundField DataField="ID"
                        HeaderText="ID" ReadOnly="True" />

                    <asp:BoundField DataField="Name"
                        HeaderText="Name" />

                    <asp:BoundField DataField="Age"
                        HeaderText="Age" />

                    <asp:BoundField DataField="Email"
                        HeaderText="Email" />

                </Fields>

            </asp:DetailsView>

        </div>

    </form>
</body>
</html>
