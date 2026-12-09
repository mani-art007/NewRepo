<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="Web_application_using_web_controls._Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Web Application Using Web Controls</title>

    <style>
        body { font-family: Arial; margin: 20px; }
        .form-section { margin-bottom: 15px; }
        .error { color: red; }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <h2>Registration Form</h2>

        <!-- Name -->
        <div class="form-section">

            <asp:Label ID="lblName" runat="server"
                Text="Name:" />

            <asp:TextBox ID="txtName" runat="server"
                Width="200px" />

            <asp:RequiredFieldValidator ID="rfvName"
                runat="server" ControlToValidate="txtName"
                ErrorMessage="Name is required"
                CssClass="error" />

        </div>

        <!-- Email -->
        <div class="form-section">

            <asp:Label ID="lblEmail" runat="server"
                Text="Email:" />

            <asp:TextBox ID="txtEmail" runat="server"
                Width="200px" />

            <asp:RequiredFieldValidator ID="rfvEmail"
                runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Email is required"
                CssClass="error" />

            <asp:RegularExpressionValidator ID="revEmail"
                runat="server" ControlToValidate="txtEmail"
                ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                ErrorMessage="Invalid Email format"
                CssClass="error" />

        </div>

        <!-- Age -->
        <div class="form-section">

            <asp:Label ID="lblAge" runat="server"
                Text="Age:" />

            <asp:TextBox ID="txtAge" runat="server"
                Width="50px" />

            <asp:RequiredFieldValidator ID="rfvAge"
                runat="server" ControlToValidate="txtAge"
                ErrorMessage="Age is required"
                CssClass="error" />

            <asp:RangeValidator ID="rvAge" runat="server"
                ControlToValidate="txtAge"
                MinimumValue="18" MaximumValue="60"
                Type="Integer"
                ErrorMessage="Age must be between 18 and 60"
                CssClass="error" />

        </div>

        <!-- Gender -->
        <div class="form-section">

            <asp:Label ID="lblGender" runat="server"
                Text="Gender:" />

            <asp:RadioButtonList ID="rblGender" runat="server">

                <asp:ListItem Text="Male" Value="Male" />
                <asp:ListItem Text="Female" Value="Female" />
                <asp:ListItem Text="Other" Value="Other" />

            </asp:RadioButtonList>

            <asp:RequiredFieldValidator ID="rfvGender"
                runat="server" ControlToValidate="rblGender"
                InitialValue="" ErrorMessage="Select gender"
                CssClass="error" />

        </div>

        <!-- Country -->
        <div class="form-section">

            <asp:Label ID="lblCountry" runat="server"
                Text="Country:" />

            <asp:DropDownList ID="ddlCountry" runat="server">

                <asp:ListItem Text="--Select--" Value="" />
                <asp:ListItem Text="India" Value="India" />
                <asp:ListItem Text="USA" Value="USA" />
                <asp:ListItem Text="UK" Value="UK" />

            </asp:DropDownList>

            <asp:RequiredFieldValidator ID="rfvCountry"
                runat="server" ControlToValidate="ddlCountry"
                InitialValue="" ErrorMessage="Select country"
                CssClass="error" />

        </div>

        <!-- Hobbies -->
        <div class="form-section">

            <asp:Label ID="lblHobbies" runat="server"
                Text="Hobbies:" />

            <asp:CheckBoxList ID="chkHobbies" runat="server">

                <asp:ListItem Text="Reading" Value="Reading" />
                <asp:ListItem Text="Traveling" Value="Traveling" />
                <asp:ListItem Text="Music" Value="Music" />
                <asp:ListItem Text="Sports" Value="Sports" />

            </asp:CheckBoxList>

        </div>

        <!-- Submit -->
        <div class="form-section">

            <asp:Button ID="btnSubmit" runat="server"
                Text="Submit" OnClick="btnSubmit_Click" />

        </div>

        <!-- Result -->
        <div class="form-section">

            <asp:Label ID="lblResult" runat="server"
                ForeColor="Green"></asp:Label>

        </div>

    </form>
</body>
</html>
