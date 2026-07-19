<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ASPDB_Employee_SelectUpdateDelete.aspx.cs" Inherits="DBExamples.ASPDB_Employee_SelectUpdateDelete" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <table align="center">
            <caption>Employee Details</caption>
            <tr>
                <td>Emp Id:</td>
                <td><asp:DropDownList ID="ddlEmpId" runat="server" Width="172px" AutoPostBack="true" OnSelectedIndexChanged="ddlEmpId_SelectedIndexChanged"></asp:DropDownList></td>

            </tr>
            <tr>
                <td>Emp Name:</td>
                <td><asp:TextBox ID="txtName" runat="server" /></td>
            </tr>
            <tr>
                <td>Emp Job:</td>
                <td><asp:TextBox ID="txtJob" runat="server" /></td>
                   
            </tr>
            <tr>
                <td>Emp Salary:</td>
                <td> <asp:TextBox ID="txtSalary" runat="server" /></td>
                   
            </tr>
            <tr>
                <td>Department Id:</td>
                <td><asp:DropDownList ID="ddlDept" runat="server" Width="172px"></asp:DropDownList></td>

            </tr>
            <tr>
                <td colspan="2" align="center">
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click"  />
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click"/>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
