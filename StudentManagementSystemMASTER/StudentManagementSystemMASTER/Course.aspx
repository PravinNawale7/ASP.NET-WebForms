<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Course.aspx.cs" Inherits="StudentManagementSystemMASTER.Course" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h4 style="text-align: center">Course Registration</h4>
    <div style="display: flex; justify-content: space-between">
        <div>
            <table>
                <tr>
                    <td>
                        <asp:Label ID="lblCId" runat="server" Text="Course ID " /></td>
                    <td>
                        <asp:TextBox ID="txtCId" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblCName" runat="server" Text="Course Name " /></td>
                    <td>
                        <asp:TextBox ID="txtTName" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblDuration" runat="server" Text="Duration" /></td>
                    <td>
                        <asp:DropDownList ID="ddlDuration" runat="server">
                            <asp:ListItem Text="-- Select Duration --" Value="" />
                            <asp:ListItem Text="1 Year" Value="1" />
                            <asp:ListItem Text="2 Year" Value="2" />
                            <asp:ListItem Text="3 Year" Value="3" />
                            <asp:ListItem Text="4 Year" Value="4" />

                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblCFees" runat="server" Text="Course Fees " /></td>
                    <td>
                        <asp:TextBox ID="txtCFees" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblTrainer" runat="server" Text="Tainer Name" /></td>
                    <td>
                        <asp:TextBox ID="txtTrainer" runat="server" /></td>
                </tr>


                <tr>
                    <td colspan="2" align="center">
                        <asp:Button ID="btnSave" runat="server" Text="Save" />
                        <asp:Button ID="btnSearch" runat="server" Text="Search" />
                        <asp:Button ID="btnUpdate" runat="server" Text="Update" />
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" />
                    </td>
                </tr>
            </table>
        </div>
        <div style="margin-right: 20px">
            <h4>Course List</h4>
            <asp:GridView ID="gvStudent" runat="server" />
        </div>
    </div>

</asp:Content>



