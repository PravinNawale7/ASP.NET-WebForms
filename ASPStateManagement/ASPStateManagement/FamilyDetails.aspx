<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FamilyDetails.aspx.cs" Inherits="ASPStateManagement.FamilyDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
      <table align="center">
          <caption>Family Details</caption>
          <tr>
              <td>Spouse Name: </td>
              <td><asp:TextBox ID="txtSpouseName" runat="server"/></td>
          </tr>
          <tr>
              <td>Father Name: </td>
              <td><asp:TextBox ID="txtFatherName" runat="server"/></td>
          </tr>
          <tr>
              <td>Mother Name: </td>
              <td><asp:TextBox ID="txtMotherName" runat="server"/></td>
          </tr>
          <tr>
              <td>Children (if any): </td>
              <td><asp:TextBox ID="txtChildren" runat="server"/></td>
          </tr>
          <tr>
              <td colspan="2" align="center"><asp:Button ID="btnNext" runat="server" Text="Next Page" OnClick="btnNext_Click"/></td>
          </tr>
      </table>
    </form>
</body>
</html>
