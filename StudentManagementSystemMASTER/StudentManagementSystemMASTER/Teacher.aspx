<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Teacher.aspx.cs" Inherits="StudentManagementSystemMASTER.Teacher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h4 style="text-align: center">Teacher Registration</h4>
    <div style="display: flex; justify-content: space-between">
        <div>
            <table>
                <tr>
                    <td>
                        <asp:Label ID="lblTId" runat="server" Text="Teacher ID " /></td>
                    <td>
                        <asp:TextBox ID="txtTId" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblTName" runat="server" Text="Teacher Name " /></td>
                    <td>
                        <asp:TextBox ID="txtTName" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblTEmail" runat="server" Text="Email " /></td>
                    <td>
                        <asp:TextBox ID="txtTEmail" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblTPhone" runat="server" Text="Phone Number" /></td>
                    <td>
                        <asp:TextBox ID="txtTPhone" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblDept" runat="server" Text="Department" /></td>
                    <td>
                        <asp:DropDownList ID="ddlDept" runat="server">
                            <asp:ListItem Text="-- Select Department --" Value="" />
                            <asp:ListItem Text="Arts" Value="Arts" />
                            <asp:ListItem Text="Commerce" Value="Commerce" />
                            <asp:ListItem Text="Science" Value="Science" />
                            <asp:ListItem Text="BVoc" Value="BVoc" />

                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblTExperience" runat="server" Text="Experience " /></td>
                    <td>
                        <asp:TextBox ID="txtTExperience" runat="server" /></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Button ID="btnSave" runat="server" Text="Save" />
                        <asp:Button ID="btnSearch" runat="server" Text="Search" />
                        <asp:Button ID="btnUpdate" runat="server" Text="Update" />
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" />
                    </td>
                </tr>
            </table>
        </div>
        <div style="margin-right: 20px">
            <h4>Teacher List</h4>
            <asp:GridView ID="gvStudent" runat="server" />
        </div>
    </div>

</asp:Content>


