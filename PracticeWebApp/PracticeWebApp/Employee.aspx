<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="PracticeWebApp.Test" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="lblId" runat="server" Text="EMP ID: " />
        <asp:TextBox ID="txtEmpId" runat="server" />
        <br />
        <asp:Label ID="lblName" runat="server" Text="EMP Name: " />
        <asp:TextBox ID="txtName" runat="server" />
        <br />
        <asp:Label ID="lblDepartment" runat="server" Text="Department: " />
        <asp:DropDownList ID="ddlDept" runat="server">
            <asp:ListItem Text="--Select Department--" />
            <asp:ListItem Text="HR" Value="d1" />
            <asp:ListItem Text="Finance " Value="d2" />
            <asp:ListItem Text="Sales" Value="d3"/>
            <asp:ListItem Text="Operations" Value="d4" />
            <asp:ListItem Text="Support" Value="d5" />
        </asp:DropDownList>
        <br />

        <asp:Label ID="lblSalary" runat="server" Text="Salary: " />
         <asp:TextBox ID="txtSalary" runat="server"/>

        <br />
        <asp:Button ID="btnAdd" runat="server" Text="Add" OnClick="btnAdd_Click" />
         <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click"/>
         <asp:Button ID="Update" runat="server" Text="Update" OnClick="Update_Click" />
         <asp:Button ID="Delete" runat="server" Text="Delete" OnClick="Delete_Click" />
        <br />
        <asp:GridView ID="gvEmployee" runat="server" />
    </form>
</body>
</html>
