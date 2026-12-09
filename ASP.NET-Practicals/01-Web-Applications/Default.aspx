<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Simple ASP.NET Web App</title>
</head>
<body>
    <form id="form1" runat="server">

        <div style="padding: 20px; font-family: Arial">

            <h2>Simple ASP.NET Web Application</h2>

            <asp:Label ID="lblPrompt" runat="server"
                Text="Enter Your Name:" />

            <asp:TextBox ID="txtName" runat="server"
                Width="200px" />

            <asp:Button ID="btnSubmit" runat="server"
                Text="Submit" OnClick="btnSubmit_Click" />

            <br /><br />

            <asp:Label ID="lblResult" runat="server"
                ForeColor="Blue" Font-Bold="true" />

        </div>

    </form>
</body>
</html>
