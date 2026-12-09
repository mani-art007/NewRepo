<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="WebApp_Rich._Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration Form</title>
</head>
<body>
    <form id="form1" runat="server">

        <h3>Registration</h3>

        Name:
        <asp:TextBox ID="txtName" runat="server" />

        <asp:RequiredFieldValidator ID="rfvName"
            runat="server" ControlToValidate="txtName"
            ErrorMessage="Required" ForeColor="Red" />

        <br /><br />

        Email:
        <asp:TextBox ID="txtEmail" runat="server" />

        <asp:RequiredFieldValidator ID="rfvEmail"
            runat="server" ControlToValidate="txtEmail"
            ErrorMessage="Required" ForeColor="Red" />

        <asp:RegularExpressionValidator ID="revEmail"
            runat="server" ControlToValidate="txtEmail"
            ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
            ErrorMessage="Invalid" ForeColor="Red" />

        <br /><br />

        Gender:
        <asp:RadioButtonList ID="rblGender" runat="server">

            <asp:ListItem Text="Male" />
            <asp:ListItem Text="Female" />

        </asp:RadioButtonList>

        <asp:RequiredFieldValidator ID="rfvGender"
            runat="server" ControlToValidate="rblGender"
            InitialValue="" ErrorMessage="Select"
            ForeColor="Red" />

        <br /><br />

        <asp:Button ID="btnSubmit" runat="server"
            Text="Submit" OnClick="btnSubmit_Click" />

        <br /><br />

        <asp:Label ID="lblResult" runat="server"
            ForeColor="Green" />

    </form>
</body>
</html>
