<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Register Form</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <h1>Student Registration</h1>

            Name:
            <asp:TextBox ID="TextBox1" runat="server"
                Width="181px" />
            <br /><br />

            Email Id:
            <asp:TextBox ID="TextBox2" runat="server" />
            <br /><br />

            Course:
            <asp:TextBox ID="TextBox3" runat="server"
                Width="210px" />
            <br /><br />

            Gender:
            <asp:RadioButton ID="RadioButton1" runat="server"
                Text="Male" GroupName="gender" AutoPostBack="True" />

            <asp:RadioButton ID="RadioButton2" runat="server"
                Text="Female" GroupName="gender" AutoPostBack="True" />
            <br /><br />

            Sports:
            <asp:CheckBox ID="CheckBox1" runat="server"
                Text="Chess" />

            <asp:CheckBox ID="CheckBox2" runat="server"
                Text="Cricket" />

            <asp:CheckBox ID="CheckBox3" runat="server"
                Text="Tennis" />
            <br /><br />

            <asp:Button ID="Button1" runat="server"
                OnClick="Button1_Click" Style="height:26px"
                Text="Submit" />
            <br /><br />

            <asp:Label ID="Label1" runat="server" Text="" /><br />
            <asp:Label ID="Label2" runat="server" Text="" /><br />
            <asp:Label ID="Label3" runat="server" Text="" /><br />
            <asp:Label ID="Label4" runat="server" Text="" /><br />
            <asp:Label ID="Label5" runat="server" Text="" /><br />

        </div>
    </form>
</body>
</html>
