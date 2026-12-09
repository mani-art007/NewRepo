<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="OnlineExamApp._Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Examination</title>
</head>
<body>
    <form id="form1" runat="server"
        style="width:500px; margin:auto">

        <div>

            <asp:Label ID="lblQuestion" runat="server"
                Font-Bold="true" Font-Size="Large" />

            <br /><br />

            <asp:RadioButtonList ID="rblOptions"
                runat="server" RepeatDirection="Vertical" />

            <br /><br />

            <asp:Button ID="btnNext" runat="server"
                Text="Next" OnClick="btnNext_Click" />

            <br /><br />

            <asp:Label ID="lblResult" runat="server"
                Visible="false" Font-Bold="true" />

        </div>

    </form>
</body>
</html>
