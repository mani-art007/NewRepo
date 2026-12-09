<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="StudentXMLApp._Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student XML Example</title>
</head>
<body>
    <form id="form1" runat="server">

        <h2>Add Student</h2>

        <asp:Label ID="Label1" runat="server"
            ForeColor="Green" />

        <br /><br />

        Name:
        <asp:TextBox ID="TextBox1" runat="server" />

        <br /><br />

        Age:
        <asp:TextBox ID="TextBox2" runat="server" />

        <br /><br />

        <asp:Button ID="Button1" runat="server"
            Text="Add Student" OnClick="btnAdd_Click" />

        <br /><br />

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="true" />

    </form>
</body>
</html>
