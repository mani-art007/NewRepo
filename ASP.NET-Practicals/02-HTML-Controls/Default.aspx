<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Show Name and Gmail</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <h2>Enter Your Details</h2>

            <asp:Label ID="lblName" runat="server" Text="Name:" />

            <asp:TextBox ID="txtName" runat="server" />

            <br /><br />

            <asp:Label ID="lblGmail" runat="server" Text="Gmail:" />

            <asp:TextBox ID="txtGmail" runat="server" />

            <br /><br />

            <asp:Button ID="btnSubmit" runat="server"
                Text="Submit" OnClick="btnSubmit_Click" />

            <br /><br />

            <asp:Label ID="lblResult" runat="server"
                ForeColor="Green" />

        </div>
    </form>
</body>
</html>
