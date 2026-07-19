<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestConnection.aspx.cs" Inherits="DBExamples.TestConnection" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Button ID="Button1" runat="server" Text="Connect with Sql Server by using Odbc Driver" Width="500px" OnClick="Button1_Click"/><br />
        <asp:Button ID="Button2" runat="server" Text="Connect with Sql Server by using Oledb Provider" Width="500px" OnClick="Button2_Click" /><br />
        <asp:Button ID="Button3" runat="server" Text="Connect with Sql Server by using SqlClient Provider" Width="500px" OnClick="Button3_Click" /><br />
        <asp:Button ID="Button4" runat="server" Text="Connect with Microsoft Excel by using Oledb Provider" Width="500px" OnClick="Button4_Click" />
    </form>
</body>
</html>
