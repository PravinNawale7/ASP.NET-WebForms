<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentForm.aspx.cs" Inherits="TestWebApp.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="lblId" runat="server" Text="Stundent ID" />
        &nbsp;&nbsp;
        <asp:TextBox ID="txtID" runat="server" />
        <br />
        <asp:Label ID="lblName" runat="server" Text="Student Name" />&nbsp;&nbsp;
        <asp:TextBox ID="txtName" runat="server" />
        <br />
        <asp:Label ID="lblDept" runat="server" Text="Department" />&nbsp;&nbsp;
       
        <asp:DropDownList ID="ddlDept" runat="server">
            <asp:ListItem Text="--Select Department--" Value="" />
            <asp:ListItem Text="Arts" Value="Arts" />
            <asp:ListItem Text="Commerce" Value="Commerce" />
            <asp:ListItem Text="Science" Value="Science" />
            <asp:ListItem Text="BVoc" Value="BVoc" />
        </asp:DropDownList>
        <br />
        <asp:Label ID="lblEmail" runat="server" Text="Email" />&nbsp;&nbsp;
        <asp:TextBox ID="txtEmail" runat="server" />
        <br />
        <asp:Label ID="lblMobileNo" runat="server" Text="Mobile Number" />&nbsp;&nbsp;
        <asp:TextBox ID="txtMobileNo" runat="server" />
        <br />
        <br />
        <asp:Button ID="btnAdd" runat="server" Text="Add" OnClick="btnAdd_Click"/>&nbsp;
        <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click"/>&nbsp;
        <asp:Button ID="btnUpdate" runat="server" Text="Update"/>&nbsp;
        <asp:Button ID="btnDelete" runat="server" Text="Delete"/>&nbsp;
        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click"/>&nbsp;
        <br /> <br />
        <asp:GridView ID="gvStudent"  runat="server"/>
          
    </form>

</body>
</html>
