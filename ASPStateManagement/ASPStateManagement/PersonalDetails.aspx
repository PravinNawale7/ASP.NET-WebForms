<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PersonalDetails.aspx.cs" Inherits="ASPStateManagement.PersonalDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
       <table align="center">
           <caption>Personal Details</caption>
           <tr>
               <td>First Name: </td>
               <td><asp:TextBox ID="txtFirstName" runat="server"/></td>
           </tr>
           <tr>
               <td>Last Name: </td>
               <td><asp:TextBox ID="txtLastName" runat="server"/></td>
           </tr>
           <tr>
               <td>Email ID: </td>
               <td><asp:TextBox ID="txtEmail" runat="server" TextMode="Email"/></td>
           </tr>
           <tr>
               <td>Phone No: </td>
               <td><asp:TextBox ID="txtPhone" runat="server" TextMode="Phone"/></td>
           </tr>
           <tr>
               <td colspan="2" align="center"><asp:Button ID="btnNext" runat="server" Text="Next Page" OnClick="btnNext_Click"/></td>
           </tr>
       </table>
    </form>
</body>
</html>
