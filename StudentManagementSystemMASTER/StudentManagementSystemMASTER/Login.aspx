<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="StudentManagementSystemMASTER.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <table align="center">
           <caption>Login</caption>
            <tr>
                <td>
                    <asp:Label ID="lblUsername" runat="server" Text="UserName" />
                </td>
                <td>
                    <asp:TextBox ID="txtUsername" runat="server" />

                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lblPwd" runat="server" Text="Password" />

                </td>
                <td>
                    <asp:TextBox ID="txtPwd" runat="server" />
                </td>
            </tr>
            <tr>
                <td align="center" colspan="2"> 
                    <asp:Button ID="btnLogin" runat="server" Text="Login" />

                </td>
            </tr>






        </table>
    </form>
</body>
</html>
