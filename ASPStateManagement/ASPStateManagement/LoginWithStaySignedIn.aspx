<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginWithStaySignedIn.aspx.cs" Inherits="ASPStateManagement.LoginWithStaySignedIn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <form id="form1" runat="server">
    <table align="center">
        <caption>Login Form</caption>
        <tr>
            <td>UserName: </td>
            <td><asp:TextBox ID="txtUser" runat="server" /></td>
        </tr>
        <tr>
            <td>Password: </td>
            <td><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /></td>
        </tr>
        <tr>
            <td colspan="2" align="center">
                <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click"/>
                <asp:Button  ID="btnReset" runat="server" Text="Reset" OnClick="btnReset_Click"/>
            </td>
        </tr>
        <tr>
    <td colspan="2" align="center">
        <asp:CheckBox ID="cbStay" runat="server" Text="Stay Sign In"/>
    </td>
</tr>
        <tr>
            <td colspan="2">
                <asp:Label ID="lblMsg" runat="server" ForeColor="Red"/>
            </td>
        </tr>
    </table>
 </form>
</body>
</html>
