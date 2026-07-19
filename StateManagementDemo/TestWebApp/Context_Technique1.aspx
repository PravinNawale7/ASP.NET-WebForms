<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Context_Technique1.aspx.cs" Inherits="TestWebApp.Sample" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
       <asp:Label ID="lblLogin" runat="server" Text="Login" />
        <asp:TextBox ID="txtLogin" runat="server" />
        <br />
        <asp:Label ID="lblPwd" runat="server" Text="Password" />
        <asp:TextBox ID="txtPwd" runat="server" />
        <br />
        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click"/>
        <br />
        <asp:Label ID="lblStatus" runat="server" ForeColor="Red" />
    </form>
</body>
</html>
