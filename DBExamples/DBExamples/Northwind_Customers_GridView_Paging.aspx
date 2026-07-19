<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Northwind_Customers_GridView_Paging.aspx.cs" Inherits="DBExamples.Northwind_Customers_GridView_Paging" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
      <asp:GridView ID="gvCustomers" runat="server" AllowPaging="True" OnPageIndexChanging="gvCustomers_PageIndexChanging" />
    </form>
</body>
</html>
