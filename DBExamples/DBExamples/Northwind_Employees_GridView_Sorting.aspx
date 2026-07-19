<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Northwind_Employees_GridView_Sorting.aspx.cs" Inherits="DBExamples.Northwind_Employees_GridView_Sorting" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
     <asp:GridView  ID="gvEmployees" runat="server" AllowSorting="True" OnSorting="gvEmployees_Sorting"/>
    </form>
</body>
</html>
